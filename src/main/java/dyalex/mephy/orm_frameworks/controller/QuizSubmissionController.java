package dyalex.mephy.orm_frameworks.controller;

import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import dyalex.mephy.orm_frameworks.dto.request.QuizSubmissionRequest;
import dyalex.mephy.orm_frameworks.dto.response.QuizSubmissionResponse;
import dyalex.mephy.orm_frameworks.entity.QuizSubmission;
import dyalex.mephy.orm_frameworks.mapper.QuizSubmissionMapper;
import dyalex.mephy.orm_frameworks.service.QuizSubmissionService;

import java.util.List;
import java.util.stream.Collectors;

@RestController
@RequestMapping("/api/v1/quiz-submissions")
@RequiredArgsConstructor
public class QuizSubmissionController {
    private final QuizSubmissionService quizSubmissionService;
    private final QuizSubmissionMapper quizSubmissionMapper;

    @GetMapping
    public List<QuizSubmissionResponse> getAllQuizSubmissions() {
        return quizSubmissionService.getAllQuizSubmissions().stream()
                .map(quizSubmissionMapper::toResponse)
                .collect(Collectors.toList());
    }

    @GetMapping("/{id}")
    public QuizSubmissionResponse getQuizSubmissionById(@PathVariable Long id) {
        QuizSubmission quizSubmission = quizSubmissionService.getQuizSubmissionById(id);
        return quizSubmissionMapper.toResponse(quizSubmission);
    }

    @PostMapping
    public QuizSubmissionResponse createQuizSubmission(@RequestBody QuizSubmissionRequest quizSubmissionRequest) {
        QuizSubmission quizSubmission = quizSubmissionMapper.toEntity(quizSubmissionRequest);
        QuizSubmission createdQuizSubmission = quizSubmissionService.createQuizSubmission(quizSubmission);
        return quizSubmissionMapper.toResponse(createdQuizSubmission);
    }

    @PostMapping("/submit")
    public QuizSubmissionResponse submitQuiz(
            @RequestParam Long quizId,
            @RequestParam Long studentId,
            @RequestParam Integer score) {
        QuizSubmission quizSubmission = quizSubmissionService.submitQuiz(quizId, studentId, score);
        return quizSubmissionMapper.toResponse(quizSubmission);
    }

    @GetMapping("/student/{studentId}")
    public List<QuizSubmissionResponse> getQuizSubmissionsByStudentId(@PathVariable Long studentId) {
        List<QuizSubmission> quizSubmissions = quizSubmissionService.getQuizSubmissionsByStudentId(studentId);
        return quizSubmissions.stream()
                .map(quizSubmissionMapper::toResponse)
                .collect(Collectors.toList());
    }

    @GetMapping("/course/{courseId}")
    public List<QuizSubmissionResponse> getQuizSubmissionsByCourseId(@PathVariable Long courseId) {
        List<QuizSubmission> quizSubmissions = quizSubmissionService.getQuizSubmissionsByCourseId(courseId);
        return quizSubmissions.stream()
                .map(quizSubmissionMapper::toResponse)
                .collect(Collectors.toList());
    }

    @GetMapping("/module/{moduleId}")
    public List<QuizSubmissionResponse> getQuizSubmissionsByModuleId(@PathVariable Long moduleId) {
        List<QuizSubmission> quizSubmissions = quizSubmissionService.getQuizSubmissionsByModuleId(moduleId);
        return quizSubmissions.stream()
                .map(quizSubmissionMapper::toResponse)
                .collect(Collectors.toList());
    }

    @PutMapping("/{id}")
    public QuizSubmissionResponse updateQuizSubmission(@PathVariable Long id, @RequestBody QuizSubmissionRequest quizSubmissionRequest) {
        QuizSubmission updatedSubmission = quizSubmissionService.updateQuizSubmission(id, quizSubmissionRequest);
        return quizSubmissionMapper.toResponse(updatedSubmission);
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteQuizSubmission(@PathVariable Long id) {
        quizSubmissionService.deleteQuizSubmission(id);
        return ResponseEntity.noContent().build();
    }
}
