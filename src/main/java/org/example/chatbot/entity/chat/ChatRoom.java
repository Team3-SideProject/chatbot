package org.example.chatbot.entity.chat;

import jakarta.persistence.*;
import org.example.chatbot.entity.member.Member;

@Entity
public class ChatRoom {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String title;

    @ManyToOne(fetch = FetchType.LAZY)
    private Member member;
}
