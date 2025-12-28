package dyalex.mephy.orm_frameworks.mapper;

import org.mapstruct.*;
import dyalex.mephy.orm_frameworks.dto.nested.QuizInfo;
import dyalex.mephy.orm_frameworks.dto.request.QuizSubmissionRequest;
import dyalex.mephy.orm_frameworks.dto.response.QuizSubmissionResponse;
import dyalex.mephy.orm_frameworks.entity.Quiz;
import dyalex.mephy.orm_frameworks.entity.QuizSubmission;

@Mapper(componentModel = "spring", unmappedTargetPolicy = ReportingPolicy.IGNORE, uses = {QuizMapper.class, UserMapper.class})
public interface QuizSubmissionMapper {

    @Mapping(target = "quiz", source = "quizId", qualifiedByName = "quizIdToQuiz")
    @Mapping(target = "student", source = "studentId", qualifiedByName = "studentIdToUser")
    QuizSubmission toEntity(QuizSubmissionRequest request);

    @Mapping(target = "quiz", source = "quiz", qualifiedByName = "quizToQuizInfo")
    @Mapping(target = "student", source = "student", qualifiedByName = "userToUserInfo")
    QuizSubmissionResponse toResponse(QuizSubmission quizSubmission);

    @Named("quizToQuizInfo")
    default QuizInfo quizToQuizInfo(Quiz quiz) {
        if (quiz == null) {
            return null;
        }
        QuizInfo quizInfo = new QuizInfo();
        quizInfo.setId(quiz.getId());
        quizInfo.setTitle(quiz.getTitle());
        return quizInfo;
    }

    @Named("quizIdToQuiz")
    default Quiz quizIdToQuiz(Long quizId) {
        if (quizId == null) {
            return null;
        }
        Quiz quiz = new Quiz();
        quiz.setId(quizId);
        return quiz;
    }
}
