
package com.dhz.exam.entity;

import lombok.Data;

@Data
public class ExamRecord {
    private Integer id;
    private Integer candidateId;
    private Integer questionId;
    private String selectedAnswer;
    private Boolean isCorrect;
}
