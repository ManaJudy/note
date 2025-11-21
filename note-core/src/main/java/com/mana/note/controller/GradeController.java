package com.mana.note.controller;

import com.mana.note.dto.GradeDto;
import com.mana.note.service.GradeService;
import com.mana.note.util.Response;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/grades")
public class GradeController {
    private final GradeService gradeService;

    public GradeController(GradeService gradeService) {
        this.gradeService = gradeService;
    }

    @GetMapping("/semesters")
    public ResponseEntity<Response> getGradesBySemester(@RequestParam String semesterName,
                                                        @RequestParam String studentEtu) {
        List<GradeDto> grades = gradeService.getGradesBySemesterNameAndStudentEtu(semesterName, studentEtu);
        return ResponseEntity.ok(Response.success(grades));
    }

    @GetMapping("/levels")
    public ResponseEntity<Response> getGradesByLevel(@RequestParam String levelName,
                                                     @RequestParam String studentEtu) {
        List<GradeDto> grades = gradeService.getGradesByLevelNameAndStudentEtu(levelName, studentEtu);
        return ResponseEntity.ok(Response.success(grades));
    }
}
