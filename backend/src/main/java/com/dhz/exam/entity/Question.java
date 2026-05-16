
package com.dhz.exam.entity;

import lombok.Data;

@Data
public class Question {
    private Integer id;
    private String content;
    private String type; // SINGLE, MULTIPLE
    private String options; // JSON string
    private String answer;
    private Integer score;
}
