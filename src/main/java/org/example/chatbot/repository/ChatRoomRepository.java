package org.example.chatbot.repository;

import org.example.chatbot.entity.chat.ChatRoom;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface ChatRoomRepository extends JpaRepository<ChatRoom,Long> {
    List<ChatRoom> findByMemberIdOrderByIdDesc(Long memberId);

    Optional<ChatRoom> findByIdAndMemberId(Long roomId, Long memberId);
}
