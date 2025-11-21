package com.mana.note.service.impl;

import com.mana.note.dto.GradeDto;
import com.mana.note.entity.*;
import com.mana.note.exception.EntityNotFoundException;
import com.mana.note.repository.*;
import com.mana.note.service.GradeService;
import jakarta.transaction.Transactional;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;

@Service
@Transactional
public class GradeServiceImpl implements GradeService {
    private final SemesterRepository semesterRepository;
    private final LevelRepository levelRepository;
    private final StudentRepository studentRepository;
    private final SubscriptionRepository subscriptionRepository;
    private final GradeRepository gradeRepository;

    public GradeServiceImpl(SemesterRepository semesterRepository, LevelRepository levelRepository, StudentRepository studentRepository, SubscriptionRepository subscriptionRepository, GradeRepository gradeRepository) {
        this.semesterRepository = semesterRepository;
        this.levelRepository = levelRepository;
        this.studentRepository = studentRepository;
        this.subscriptionRepository = subscriptionRepository;
        this.gradeRepository = gradeRepository;
    }

    @Override
    public List<GradeDto> getGradesBySemesterNameAndStudentEtu(String semesterName, String studentEtu) {
        if (!semesterRepository.existsByName(semesterName))
            throw new EntityNotFoundException("Semester with name " + semesterName + " not found", Semester.class);
        if (!studentRepository.existsByEtu(studentEtu))
            throw new EntityNotFoundException("Student with ETU " + studentEtu + " not found", Student.class);
        Subscription subscription = subscriptionRepository.findBySemesterNameAndStudentEtu(semesterName, studentEtu).orElse(null);
        if (subscription == null) return List.of();
        List<Grade> grades = gradeRepository.findBySubscriptionId(subscription.getId());
        if (grades == null || grades.isEmpty()) return List.of();
        return grades.stream().map(this::convertGradeToGradeDto).toList();
    }

    @Override
    public List<GradeDto> getGradesByLevelNameAndStudentEtu(String levelName, String studentEtu) {
        if (!studentRepository.existsByEtu(studentEtu))
            throw new EntityNotFoundException("Student with ETU " + studentEtu + " not found", Student.class);
        if (!levelRepository.existsByName(levelName))
            throw new EntityNotFoundException("Level with name " + levelName + " not found", Level.class);
        List<Subscription> subscriptions = subscriptionRepository.findBySemesterLevelNameAndStudentEtu(levelName, studentEtu);
        if (subscriptions == null || subscriptions.isEmpty()) return List.of();
        List<Grade> grades = new ArrayList<>();
        subscriptions.forEach(s -> grades.addAll(gradeRepository.findBySubscriptionId(s.getId())));
        return grades.stream().map(this::convertGradeToGradeDto).toList();
    }

    private GradeDto convertGradeToGradeDto(Grade grade) {
        return new GradeDto(
                grade.getSubject().getUe(),
                grade.getSubject().getName(),
                grade.getSubject().getCredit(),
                grade.getGrade(),
                grade.getSession(),
                grade.getSubscription().getSemester().getLevel().getName(),
                grade.getSubscription().getSemester().getName(),
                grade.getSubscription().getStudent().getEtu()
        );
    }
}
