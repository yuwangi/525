
package com.dhz.exam.entity;

import lombok.Data;
import java.time.LocalDateTime;

@Data
public class Candidate {
    private Integer id;
    private String name;
    private String ticketNumber;
    private Integer score;
    private LocalDateTime examTime;
    private Integer status;
}
