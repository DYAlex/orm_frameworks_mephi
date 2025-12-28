package dyalex.mephy.orm_frameworks.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import dyalex.mephy.orm_frameworks.entity.Question;

import java.util.List;

public interface QuestionRepository extends JpaRepository<Question, Long> {
    List<Question> findAllByQuiz_Id(Long quizId);
}
