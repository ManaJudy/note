package com.mana.note.entity;

import jakarta.persistence.*;
import lombok.Data;

@Entity
@Data
public class Subject {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    private String ue;
    private String name;
    private Double credit;
    @ManyToOne
    @JoinColumn(name = "semester_id")
    private Semester semester;
}
