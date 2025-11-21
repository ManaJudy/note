package com.mana.note.repository;

import com.mana.note.entity.Subscription;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface SubscriptionRepository extends JpaRepository<Subscription, Long> {
    Optional<Subscription> findBySemesterNameAndStudentEtu(String semesterName, String studentEtu);
    List<Subscription> findBySemesterLevelNameAndStudentEtu(String semesterLevelName, String studentEtu);
}

