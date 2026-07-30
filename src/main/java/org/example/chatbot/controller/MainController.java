package org.example.chatbot.controller;

import jakarta.servlet.http.HttpSession;
import lombok.RequiredArgsConstructor;
import org.example.chatbot.dto.ChatMessageFormDTO;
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

    @GetMapping("/")
    public String index() {
        return "index";
    }

    @PostMapping("/chat/room")
    public String startChat(@ModelAttribute ChatMessageFormDTO dto, HttpSession session) {
        Long memberId = getLoginMemberId(session);
        if (memberId == null) {
            return "redirect:/";
        }

        ChatRoom room = chatService.startChat(memberId, dto.content());
        return "redirect:/chat/room?roomId=" + room.getId();
    }

    @GetMapping({"/chat", "/chat/room"})
    public String chatRoom(
            @RequestParam(required = false) String roomId,
            HttpSession session,
            Model model
    ) {
        Long memberId = getLoginMemberId(session);
        if (memberId == null) {
            return "redirect:/";
        }

        model.addAttribute("chatRooms", chatRoomService.findChatRoomsByMemberId(memberId));

        if (roomId == null) {
            return "chat-room";
        }

        Long numericRoomId;
        try {
            numericRoomId = Long.parseLong(roomId);
        } catch (NumberFormatException e) {
            throw new IllegalArgumentException("잘못된 채팅방 ID입니다: " + roomId, e);
        }

        ChatRoom currentRoom = chatRoomService.findByRoomIdAndMemberId(numericRoomId, memberId);
        model.addAttribute("currentRoom", currentRoom);
        model.addAttribute("currentRoomId", currentRoom.getId());
        model.addAttribute("roomTitle", currentRoom.getTitle());
        model.addAttribute("messages", chatMessageService.findMessage(numericRoomId));
        return "chat-room";
    }

    @PostMapping("/chat/room/messages")
    public String sendMessage(
            @RequestParam Long roomId,
            @ModelAttribute ChatMessageFormDTO dto,
            HttpSession session
    ) {
        Long memberId = getLoginMemberId(session);
        if (memberId == null) {
            return "redirect:/";
        }

        chatService.sendMessage(memberId, roomId, dto.content());
        return "redirect:/chat/room?roomId=" + roomId + "#bottom";
    }

    private Long getLoginMemberId(HttpSession session) {
        return (Long) session.getAttribute("memberId");
    }
}
