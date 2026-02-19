package com.trailmate.controller;

import com.trailmate.entity.Message;
import com.trailmate.service.MessageService;
import com.trailmate.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/messages")
public class MessageController {

    @Autowired
    private MessageService messageService;

    @Autowired
    private UserService userService;

    @PostMapping
    public Message sendMessage(@RequestBody Map<String, Object> request) {
        Long senderId = Long.valueOf(request.get("senderId").toString());
        Long receiverId = Long.valueOf(request.get("receiverId").toString());
        String content = request.get("content").toString();
        return messageService.sendMessage(senderId, receiverId, content);
    }

    @GetMapping("/conversation")
    public List<Message> getConversation(
            @RequestParam Long userId1,
            @RequestParam Long userId2) {
        return messageService.getConversation(userId1, userId2);
    }

    @GetMapping("/conversations/{userId}")
    public List<Map<String, Object>> getConversations(@PathVariable Long userId) {
        List<Long> partnerIds = messageService.getConversationPartners(userId);
        return partnerIds.stream().map(partnerId -> {
            Map<String, Object> conversation = new HashMap<>();
            conversation.put("partnerId", partnerId);

            userService.getUserById(partnerId).ifPresent(user -> {
                conversation.put("partnerName", user.getName());
                conversation.put("partnerAvatar", user.getAvatar() != null ? user.getAvatar() :
                    String.valueOf(user.getName().charAt(0)).toUpperCase());
            });

            List<Message> messages = messageService.getConversation(userId, partnerId);
            if (!messages.isEmpty()) {
                Message lastMessage = messages.get(messages.size() - 1);
                conversation.put("lastMessage", lastMessage.getContent());
                conversation.put("lastMessageTime", lastMessage.getCreatedAt().toString());
            }

            long unreadCount = messages.stream()
                    .filter(m -> m.getReceiverId().equals(userId) && !m.getIsRead())
                    .count();
            conversation.put("unreadCount", unreadCount);

            return conversation;
        }).toList();
    }

    @GetMapping("/unread/{userId}")
    public Map<String, Long> getUnreadCount(@PathVariable Long userId) {
        return Map.of("count", messageService.getUnreadCount(userId));
    }

    @PutMapping("/{messageId}/read")
    public ResponseEntity<?> markAsRead(@PathVariable Long messageId) {
        messageService.markAsRead(messageId);
        return ResponseEntity.ok().build();
    }

    @PutMapping("/conversation/read")
    public ResponseEntity<?> markConversationAsRead(
            @RequestParam Long userId,
            @RequestParam Long partnerId) {
        messageService.markConversationAsRead(userId, partnerId);
        return ResponseEntity.ok().build();
    }
}
