package org.example.chatbot.controller;

import lombok.AllArgsConstructor;
import lombok.NoArgsConstructor;
import lombok.RequiredArgsConstructor;
import org.example.chatbot.dto.ChatRoomFormDTO;
import org.example.chatbot.entity.chat.ChatRoom;
import org.example.chatbot.service.ChatRoomService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
@RequestMapping
@RequiredArgsConstructor
public class MainController {
    private final ChatRoomService chatRoomService;

    @GetMapping
    public String index(Model model) {
        model.addAttribute("chatRooms", chatRoomService.findAllChatRoom());
        return "index";
    }
    @PostMapping
    public String post(@ModelAttribute ChatRoomFormDTO dto) {
        chatRoomService.createChatRoom(dto.toEntity());
        return "redirect:/";
    }
}
