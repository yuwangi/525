
package com.dhz.exam.mapper;

import com.dhz.exam.entity.Candidate;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import java.util.List;

@Mapper
public interface CandidateMapper {
    Candidate findByTicketNumber(@Param("ticketNumber") String ticketNumber);
    int insert(Candidate candidate);
    int updateScore(@Param("id") Integer id, @Param("score") Integer score);
    List<Candidate> findAll();
    Candidate findById(@Param("id") Integer id);
}
