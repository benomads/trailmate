package com.trailmate.service;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.*;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;

import java.util.*;

@Service
public class GeminiService {

    @Value("${gemini.api.key}")
    private String apiKey;

    private final RestTemplate restTemplate = new RestTemplate();
    private final ObjectMapper objectMapper = new ObjectMapper();

    private static final String GEMINI_URL = "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent";

    private static final String SYSTEM_PROMPT =
            "You are TrailMate AI — a friendly, knowledgeable hiking assistant. " +
            "You help with trail recommendations, route planning, nature identification, " +
            "safety advice, weather tips, gear suggestions, and eco-friendly hiking practices. " +
            "Keep answers concise and practical. If the user writes in Russian, respond in Russian. " +
            "If in English, respond in English. Match the user's language.";

    public String chat(String userMessage, String context) {
        return chatWithMedia(userMessage, context, null, null);
    }

    public String chatWithMedia(String userMessage, String context, String mediaBase64, String mimeType) {
        if (apiKey == null || apiKey.isBlank() || "YOUR_API_KEY_HERE".equals(apiKey)) {
            return "AI service is not configured. Please set the GEMINI_API_KEY environment variable with a valid Google Gemini API key.";
        }

        try {
            String url = GEMINI_URL + "?key=" + apiKey;

            // Build the system instruction + user message
            Map<String, Object> requestBody = new LinkedHashMap<>();

            // System instruction
            Map<String, Object> systemInstruction = new LinkedHashMap<>();
            Map<String, String> systemPart = new LinkedHashMap<>();
            systemPart.put("text", SYSTEM_PROMPT + (context != null ? "\nCurrent mode: " + context : ""));
            systemInstruction.put("parts", List.of(systemPart));
            requestBody.put("system_instruction", systemInstruction);

            // User content — build parts list
            Map<String, Object> content = new LinkedHashMap<>();
            content.put("role", "user");

            List<Map<String, Object>> parts = new ArrayList<>();

            // Add media part if present
            if (mediaBase64 != null && !mediaBase64.isBlank() && mimeType != null) {
                Map<String, Object> mediaPart = new LinkedHashMap<>();
                Map<String, String> inlineData = new LinkedHashMap<>();
                inlineData.put("mime_type", mimeType);
                inlineData.put("data", mediaBase64);
                mediaPart.put("inline_data", inlineData);
                parts.add(mediaPart);
            }

            // Add text part
            Map<String, Object> textPart = new LinkedHashMap<>();
            textPart.put("text", userMessage != null && !userMessage.isBlank() ? userMessage : "Что на этом изображении? Опиши подробно.");
            parts.add(textPart);

            content.put("parts", parts);
            requestBody.put("contents", List.of(content));

            // Generation config
            Map<String, Object> generationConfig = new LinkedHashMap<>();
            generationConfig.put("temperature", 0.7);
            generationConfig.put("maxOutputTokens", 1024);
            requestBody.put("generationConfig", generationConfig);

            HttpHeaders headers = new HttpHeaders();
            headers.setContentType(MediaType.APPLICATION_JSON);

            String body = objectMapper.writeValueAsString(requestBody);
            HttpEntity<String> entity = new HttpEntity<>(body, headers);

            ResponseEntity<String> response = restTemplate.exchange(url, HttpMethod.POST, entity, String.class);

            if (response.getStatusCode().is2xxSuccessful() && response.getBody() != null) {
                JsonNode root = objectMapper.readTree(response.getBody());
                JsonNode candidates = root.path("candidates");
                if (candidates.isArray() && !candidates.isEmpty()) {
                    JsonNode resParts = candidates.get(0).path("content").path("parts");
                    if (resParts.isArray() && !resParts.isEmpty()) {
                        return resParts.get(0).path("text").asText();
                    }
                }
            }

            return "Sorry, I couldn't generate a response. Please try again.";

        } catch (Exception e) {
            return "Error connecting to AI service: " + e.getMessage();
        }
    }
}
