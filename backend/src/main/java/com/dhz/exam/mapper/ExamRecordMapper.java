
package com.dhz.exam.mapper;

import com.dhz.exam.entity.ExamRecord;
import org.apache.ibatis.annotations.Mapper;
import java.util.List;

@Mapper
public interface ExamRecordMapper {
    int insert(ExamRecord record);
    List<ExamRecord> findByCandidateId(Integer candidateId);
}
