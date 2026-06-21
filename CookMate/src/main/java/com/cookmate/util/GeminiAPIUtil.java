package com.cookmate.util;

import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;

import com.google.gson.JsonObject;
import com.google.gson.JsonParser;

public class GeminiAPIUtil {

    private static final String API_KEY = "YOUR_API_KEY";

    public static String generateRecipe(String recipeName, String people, String foodType, String category) {

        try {
            String prompt =
                    "Generate a " + foodType + " " + category +
                    " recipe for " + recipeName + " for " + people + " people. " +
                    "Use EXACTLY this format only:\n\n" +

                    "Recipe Details:\n" +
                    "Recipe name and short description.\n\n" +

                    "Ingredients:\n" +
                    "List ingredients with exact quantities.\n\n" +

                    "Instructions:\n" +
                    "Step-by-step cooking method.\n\n" +

                    "Cooking Time:\n" +
                    "Total preparation and cooking time.\n\n" +

                    "Nutrition Details:\n" +
                    "Approximate calories, protein, carbohydrates, fats and serving information.";

            URL url = new URL("https://api.groq.com/openai/v1/chat/completions");

            HttpURLConnection conn = (HttpURLConnection) url.openConnection();

            conn.setRequestMethod("POST");
            conn.setRequestProperty("Authorization", "Bearer " + API_KEY);
            conn.setRequestProperty("Content-Type", "application/json");
            conn.setDoOutput(true);

            String jsonInput =
                    "{"
                    + "\"model\":\"llama-3.1-8b-instant\","
                    + "\"messages\":[{\"role\":\"user\",\"content\":\""
                    + prompt.replace("\"", "\\\"").replace("\n", "\\n")
                    + "\"}]"
                    + "}";

            OutputStream os = conn.getOutputStream();
            os.write(jsonInput.getBytes("UTF-8"));
            os.close();

            BufferedReader br = new BufferedReader(new InputStreamReader(conn.getInputStream()));

            StringBuilder response = new StringBuilder();
            String line;

            while ((line = br.readLine()) != null) {
                response.append(line);
            }

            br.close();

            JsonObject json = JsonParser.parseString(response.toString()).getAsJsonObject();

            return json.getAsJsonArray("choices")
                    .get(0).getAsJsonObject()
                    .getAsJsonObject("message")
                    .get("content")
                    .getAsString();

        } catch (Exception e) {
            e.printStackTrace();
            return "Error generating recipe. Please check API key or internet connection.";
        }
    }
}