
package com.dhz.exam.controller;

import com.dhz.exam.entity.Candidate;
import com.dhz.exam.entity.Question;
import com.dhz.exam.service.ExamService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api")
public class ApiController {

    @Autowired
    private ExamService examService;

    @PostMapping("/candidate/login")
    public ResponseEntity<?> login(@RequestBody Map<String, String> body) {
        try {
            String name = body.get("name");
            String ticketNumber = body.get("ticketNumber");
            Candidate candidate = examService.login(name, ticketNumber);
            return ResponseEntity.ok(candidate);
        } catch (IllegalArgumentException e) {
            return ResponseEntity.badRequest().body(Map.of("message", e.getMessage()));
        }
    }

    @GetMapping("/exam/questions")
    public List<Question> getQuestions() {
        return examService.getAllQuestions();
    }

    @PostMapping("/exam/submit")
    public ResponseEntity<?> submit(@RequestBody Map<String, Object> body) {
        Integer candidateId = (Integer) body.get("candidateId");
        Map<String, String> rawAnswers = (Map<String, String>) body.get("answers");
        
        // Convert Map<String, String> to Map<Integer, String>
        Map<Integer, String> answers = new java.util.HashMap<>();
        if (rawAnswers != null) {
            for (Map.Entry<String, String> entry : rawAnswers.entrySet()) {
                try {
                    answers.put(Integer.parseInt(entry.getKey()), entry.getValue());
                } catch (NumberFormatException e) {
                    // Ignore invalid keys
                }
            }
        }
        
        int score = examService.submitExam(candidateId, answers);
        return ResponseEntity.ok(Map.of("score", score));
    }
}
