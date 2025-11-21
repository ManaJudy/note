package com.mana.note.service;

import com.mana.note.dto.GradeDto;

import java.util.List;

public interface GradeService {
    List<GradeDto> getGradesBySemesterNameAndStudentEtu(String semesterName, String studentEtu);
    List<GradeDto> getGradesByLevelNameAndStudentEtu(String levelName, String studentEtu);

}
