package dyalex.mephy.orm_frameworks.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import dyalex.mephy.orm_frameworks.entity.CourseReview;

public interface CourseReviewRepository extends JpaRepository<CourseReview, Long> {
}
