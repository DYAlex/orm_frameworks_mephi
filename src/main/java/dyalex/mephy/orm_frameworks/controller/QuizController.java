package dyalex.mephy.orm_frameworks.controller;

import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import dyalex.mephy.orm_frameworks.dto.request.QuizRequest;
import dyalex.mephy.orm_frameworks.dto.response.QuizResponse;
import dyalex.mephy.orm_frameworks.dto.response.QuizSubmissionResponse;
import dyalex.mephy.orm_frameworks.entity.Quiz;
import dyalex.mephy.orm_frameworks.entity.QuizSubmission;
import dyalex.mephy.orm_frameworks.mapper.QuizMapper;
import dyalex.mephy.orm_frameworks.mapper.QuizSubmissionMapper;
import dyalex.mephy.orm_frameworks.service.QuizService;

import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@RestController
@RequestMapping("/api/v1/quizzes")
@RequiredArgsConstructor
public class QuizController {
    private final QuizService quizService;
    private final QuizMapper quizMapper;
    private final QuizSubmissionMapper quizSubmissionMapper;

    @GetMapping
    public List<QuizResponse> getAllQuizzes() {
        return quizService.getAllQuizzes().stream()
                .map(quizMapper::toResponse)
                .collect(Collectors.toList());
    }

    @GetMapping("/{id}")
    public QuizResponse getQuizById(@PathVariable Long id) {
        Quiz quiz = quizService.getQuizById(id);
        return quizMapper.toResponse(quiz);
    }

    @PostMapping
    public QuizResponse createQuiz(@RequestBody QuizRequest quizRequest) {
        Quiz quiz = quizMapper.toEntity(quizRequest);
        Quiz createdQuiz = quizService.createQuiz(quiz);
        return quizMapper.toResponse(createdQuiz);
    }

    @PutMapping("/{id}")
    public QuizResponse updateQuiz(@PathVariable Long id, @RequestBody QuizRequest quizRequest) {
        Quiz updatedQuiz = quizService.updateQuiz(id, quizRequest);
        return quizMapper.toResponse(updatedQuiz);
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteQuiz(@PathVariable Long id) {
        quizService.deleteQuiz(id);
        return ResponseEntity.noContent().build();
    }

    @PostMapping("/{quizId}/take")
    public QuizSubmissionResponse takeQuiz(
            @PathVariable Long quizId,
            @RequestParam Long studentId,
            @RequestBody Map<Long, Long> answers) {
        QuizSubmission quizSubmission = quizService.takeQuiz(studentId, quizId, answers);
        return quizSubmissionMapper.toResponse(quizSubmission);
    }
}
