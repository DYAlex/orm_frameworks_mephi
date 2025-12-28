package dyalex.mephy.orm_frameworks.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import dyalex.mephy.orm_frameworks.entity.AnswerOption;

public interface AnswerOptionRepository extends JpaRepository<AnswerOption, Long> {
}
