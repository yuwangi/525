
package com.dhz.exam.controller;

import com.dhz.exam.service.ExamService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import com.dhz.exam.entity.Admin;
import com.dhz.exam.entity.Candidate;
import com.dhz.exam.entity.Question;
import com.dhz.exam.entity.ExamRecord;
import jakarta.servlet.http.HttpSession;
import org.springframework.web.bind.annotation.*;
import java.util.List;
import java.util.Map;
import java.util.HashMap;
import java.util.stream.Collectors;

@Controller
@RequestMapping("/admin")
public class AdminController {

    private static final Logger logger = LoggerFactory.getLogger(AdminController.class);

    @Autowired
    private ExamService examService;

    @GetMapping("/login")
    public String loginPage() {
        return "admin_login";
    }

    @PostMapping("/login")
    public String login(@RequestParam String username, @RequestParam String password, HttpSession session, Model model) {
        logger.info("Login attempt for user: {}", username);
        try {
            Admin admin = examService.adminLogin(username, password);
            if (admin != null) {
                logger.info("Login successful for user: {}", username);
                session.setAttribute("admin", admin);
                return "redirect:/admin/candidates";
            } else {
                logger.warn("Login failed for user: {}", username);
                model.addAttribute("error", "Invalid credentials");
                return "admin_login";
            }
        } catch (Exception e) {
            logger.error("Error during login", e);
            model.addAttribute("error", "System error: " + e.getMessage());
            return "admin_login";
        }
    }

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/admin/login";
    }

    @GetMapping("/candidates")
    public String listCandidates(HttpSession session, Model model) {
        if (session.getAttribute("admin") == null) {
            return "redirect:/admin/login";
        }
        logger.info("Admin listCandidates called");
        model.addAttribute("candidates", examService.getAllCandidates());
        return "candidate_list";
    }

    @GetMapping("/candidate/{id}")
    public String candidateDetail(@PathVariable Integer id, HttpSession session, Model model) {
         if (session.getAttribute("admin") == null) {
            return "redirect:/admin/login";
        }
        Candidate candidate = examService.getCandidateById(id);
        List<ExamRecord> records = examService.getExamRecords(id);
        List<Question> questions = examService.getAllQuestions();
        
        // Create a map for easy lookup in view
        Map<Integer, Question> questionMap = questions.stream()
                .collect(Collectors.toMap(Question::getId, q -> q));

        model.addAttribute("candidate", candidate);
        model.addAttribute("records", records);
        model.addAttribute("questionMap", questionMap);
        
        return "candidate_detail";

    }
}
