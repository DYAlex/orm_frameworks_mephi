package dyalex.mephy.orm_frameworks.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import dyalex.mephy.orm_frameworks.entity.Submission;

import java.util.List;

public interface SubmissionRepository extends JpaRepository<Submission, Long> {
    boolean existsByStudentIdAndAssignmentId(Long studentId, Long assignmentId);
    List<Submission> findByAssignmentId(Long assignmentId);
    List<Submission> findByStudentId(Long studentId);

}
