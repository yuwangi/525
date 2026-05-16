
package com.dhz.exam.service;

import com.dhz.exam.entity.Candidate;
import com.dhz.exam.entity.Question;
import com.dhz.exam.entity.Admin;
import com.dhz.exam.mapper.AdminMapper;
import com.dhz.exam.entity.ExamRecord;
import com.dhz.exam.mapper.CandidateMapper;
import com.dhz.exam.mapper.QuestionMapper;
import com.dhz.exam.mapper.ExamRecordMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Map;

@Service
public class ExamService {

    @Autowired
    private CandidateMapper candidateMapper;

    @Autowired
    private QuestionMapper questionMapper;

    @Autowired
    private ExamRecordMapper examRecordMapper;

    @Autowired
    private AdminMapper adminMapper;

    public Candidate login(String name, String ticketNumber) {
        if (ticketNumber == null || ticketNumber.length() != 10 || !ticketNumber.matches("\\d{10}")) {
            throw new IllegalArgumentException("准考证号格式不正确");
        }
        Candidate candidate = candidateMapper.findByTicketNumber(ticketNumber);
        if (candidate == null) {
            candidate = new Candidate();
            candidate.setName(name);
            candidate.setTicketNumber(ticketNumber);
            candidate.setScore(0);
            candidate.setStatus(0);
            candidateMapper.insert(candidate);
        } else if (!candidate.getName().equals(name)) {
             throw new IllegalArgumentException("姓名不匹配");
        }
        return candidate;
    }

    public List<Question> getAllQuestions() {
        return questionMapper.findAll();
    }

    @Transactional
    public int submitExam(Integer candidateId, Map<Integer, String> answers) {
        int totalScore = 0;
        for (Map.Entry<Integer, String> entry : answers.entrySet()) {
            Integer questionId = entry.getKey();
            String submittedAnswer = entry.getValue();
            Question question = questionMapper.findById(questionId);

            boolean isCorrect = false;
            if (question != null && question.getAnswer().equals(submittedAnswer)) {
                isCorrect = true;
                totalScore += question.getScore();
            }

            ExamRecord record = new ExamRecord();
            record.setCandidateId(candidateId);
            record.setQuestionId(questionId);
            record.setSelectedAnswer(submittedAnswer);
            record.setIsCorrect(isCorrect);
            examRecordMapper.insert(record);
        }

        candidateMapper.updateScore(candidateId, totalScore);
        return totalScore;
    }

    public List<Candidate> getAllCandidates() {
        return candidateMapper.findAll();
    }

    public Admin adminLogin(String username, String password) {
        Admin admin = adminMapper.findByUsername(username);
        if (admin != null && admin.getPassword().equals(password)) {
            return admin;
        }
        return null;
    }

    public List<ExamRecord> getExamRecords(Integer candidateId) {
        return examRecordMapper.findByCandidateId(candidateId);
    }
    
    public Candidate getCandidateById(Integer id) {
        return candidateMapper.findById(id);
    }

    public Question getQuestionById(Integer id) {
        return questionMapper.findById(id);
    }
}
