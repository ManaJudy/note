package com.mana.note.dto;

import lombok.AllArgsConstructor;
import lombok.Data;

@Data
@AllArgsConstructor
public class GradeDto {
    private String ue;
    private String subjectName;
    private Double credit;
    private Double grade;
    private String session;
    private String levelName;
    private String semesterName;
    private String studentEtu;
}
