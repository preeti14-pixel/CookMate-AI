package com.cookmate.controller;

import java.io.*;
import java.net.HttpURLConnection;
import java.net.URL;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/chefBot")
public class ChefBotServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private static final String API_KEY = "****";

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String question = request.getParameter("question");

        response.setContentType("text/plain");
        response.setCharacterEncoding("UTF-8");

        if(question == null || question.trim().isEmpty()){
            response.getWriter().write("Please ask a cooking question.");
            return;
        }

        try{
            String answer = askGroq(question);
            response.getWriter().write(answer);
        }catch(Exception e){
            e.printStackTrace();
            response.getWriter().write("Chef AI error: " + e.getMessage());
        }
    }

    private String askGroq(String question) throws Exception {

        URL url = new URL("https://api.groq.com/openai/v1/chat/completions");

        HttpURLConnection con = (HttpURLConnection) url.openConnection();

        con.setRequestMethod("POST");
        con.setRequestProperty("Authorization", "Bearer " + API_KEY);
        con.setRequestProperty("Content-Type", "application/json");
        con.setDoOutput(true);

        String prompt =
                "You are Chef AI assistant for CookMate AI. " +
                "Answer only cooking, recipes, ingredients, nutrition, taste fixing, and kitchen questions. " +
                "Give simple and useful answers in 4 to 6 points. " +
                "Question: " + question;

        String json =
                "{"
                + "\"model\":\"llama-3.1-8b-instant\","
                + "\"messages\":["
                + "{\"role\":\"user\",\"content\":\"" + escapeJson(prompt) + "\"}"
                + "],"
                + "\"temperature\":0.7,"
                + "\"max_tokens\":500"
                + "}";

        OutputStream os = con.getOutputStream();
        os.write(json.getBytes("UTF-8"));
        os.close();

        int status = con.getResponseCode();

        BufferedReader br;

        if(status >= 200 && status < 300){
            br = new BufferedReader(new InputStreamReader(con.getInputStream(), "UTF-8"));
        }else{
            br = new BufferedReader(new InputStreamReader(con.getErrorStream(), "UTF-8"));
        }

        StringBuilder result = new StringBuilder();
        String line;

        while((line = br.readLine()) != null){
            result.append(line);
        }

        br.close();

        String response = result.toString();

        if(status < 200 || status >= 300){
            return "Groq API Error: " + response;
        }

        String answer = extractContent(response);

        if(answer == null || answer.trim().isEmpty()){
            return "Chef AI could not read the answer properly.";
        }

        return answer.replace("\\n", "<br>")
                     .replace("\\\"", "\"")
                     .replace("\\/", "/");
    }

    private String extractContent(String json){

        String key = "\"content\":\"";
        int start = json.indexOf(key);

        if(start == -1){
            return "";
        }

        start = start + key.length();

        StringBuilder sb = new StringBuilder();
        boolean escape = false;

        for(int i = start; i < json.length(); i++){

            char c = json.charAt(i);

            if(escape){
                sb.append("\\").append(c);
                escape = false;
            }else if(c == '\\'){
                escape = true;
            }else if(c == '"'){
                break;
            }else{
                sb.append(c);
            }
        }

        return sb.toString();
    }

    private String escapeJson(String text){

        return text
                .replace("\\", "\\\\")
                .replace("\"", "\\\"")
                .replace("\n", " ")
                .replace("\r", " ");
    }
}