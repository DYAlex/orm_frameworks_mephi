package dyalex.mephy.orm_frameworks.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import dyalex.mephy.orm_frameworks.entity.Course;

public interface CourseRepository extends JpaRepository<Course, Long> {
}
