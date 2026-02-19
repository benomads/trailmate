package com.trailmate.controller;

import com.trailmate.service.GeminiService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@RestController
@RequestMapping("/api/ai")
public class AIController {

    private final GeminiService geminiService;

    public AIController(GeminiService geminiService) {
        this.geminiService = geminiService;
    }

    @PostMapping("/chat")
    public ResponseEntity<Map<String, String>> chat(@RequestBody Map<String, String> request) {
        String message = request.get("message");
        String context = request.get("context"); // e.g. "route-planner", "nature-expert", etc.
        String mediaBase64 = request.get("media"); // base64-encoded image/video
        String mimeType = request.get("mimeType"); // e.g. "image/jpeg", "image/png", "video/mp4"

        if ((message == null || message.trim().isEmpty()) && (mediaBase64 == null || mediaBase64.trim().isEmpty())) {
            return ResponseEntity.badRequest().body(Map.of("error", "Message or media is required"));
        }

        String reply;
        if (mediaBase64 != null && !mediaBase64.trim().isEmpty()) {
            reply = geminiService.chatWithMedia(message, context, mediaBase64, mimeType != null ? mimeType : "image/jpeg");
        } else {
            reply = geminiService.chat(message, context);
        }
        return ResponseEntity.ok(Map.of("reply", reply));
    }
}
