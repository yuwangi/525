
package com.dhz.exam.mapper;

import com.dhz.exam.entity.Question;
import org.apache.ibatis.annotations.Mapper;
import java.util.List;

@Mapper
public interface QuestionMapper {
    List<Question> findAll();
    Question findById(Integer id);
}
