package org.example.chatbot.controller;

import jakarta.servlet.http.HttpSession;
import lombok.AllArgsConstructor;
import lombok.NoArgsConstructor;
import lombok.RequiredArgsConstructor;
import org.example.chatbot.dto.ChatMessageFormDTO;
import org.example.chatbot.dto.ChatRoomFormDTO;
import org.example.chatbot.dto.StartChatFormDTO;
import org.example.chatbot.entity.chat.ChatRoom;
import org.example.chatbot.service.ChatMessageService;
import org.example.chatbot.service.ChatRoomService;
import org.example.chatbot.service.ChatService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping
@RequiredArgsConstructor
public class MainController {
    private final ChatRoomService chatRoomService;
    private final ChatMessageService chatMessageService;
    private final ChatService chatService;

    @GetMapping
    public String index(Model model) {
        model.addAttribute("chatRooms", chatRoomService.findAllChatRoom());
        return "index";
    }
    @PostMapping("/chat")
    public String startChat(@ModelAttribute StartChatFormDTO dto) {
        ChatRoom room = chatService.startChat(dto.content());
        return "redirect:/chat/"+room.getId();
    }
    @GetMapping("/chat/{roomId}")
    public String chatRoom(@PathVariable Long roomId, Model model) {
        model.addAttribute("chatRooms", chatRoomService.findAllChatRoom());
        model.addAttribute("currentRoom", chatRoomService.findByRoomId(roomId));
        model.addAttribute("messages", chatMessageService.findMessage(roomId));
        return "index";
    }
    @PostMapping("/chat/{roomId}/messages")
    public String sendMessage(@PathVariable Long roomId, @ModelAttribute ChatMessageFormDTO dto) {
        chatService.sendMessage(roomId,dto.content());
        return "redirect:/chat/"+roomId;
    }
}
