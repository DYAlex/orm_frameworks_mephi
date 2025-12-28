package dyalex.mephy.orm_frameworks.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import dyalex.mephy.orm_frameworks.entity.Assignment;

public interface AssignmentRepository extends JpaRepository<Assignment, Long> {
}
