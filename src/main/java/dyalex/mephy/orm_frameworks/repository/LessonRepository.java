package dyalex.mephy.orm_frameworks.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import dyalex.mephy.orm_frameworks.entity.Lesson;

public interface LessonRepository extends JpaRepository<Lesson, Long> {
}
