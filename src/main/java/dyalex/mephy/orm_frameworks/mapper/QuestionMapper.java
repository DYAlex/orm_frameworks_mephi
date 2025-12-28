package dyalex.mephy.orm_frameworks.mapper;

import org.mapstruct.*;
import dyalex.mephy.orm_frameworks.dto.nested.QuizInfo;
import dyalex.mephy.orm_frameworks.dto.request.QuestionRequest;
import dyalex.mephy.orm_frameworks.dto.response.QuestionResponse;
import dyalex.mephy.orm_frameworks.entity.Question;
import dyalex.mephy.orm_frameworks.entity.Quiz;

@Mapper(componentModel = "spring", unmappedTargetPolicy = ReportingPolicy.IGNORE, uses = {QuizMapper.class})
public interface QuestionMapper {

    @Mapping(target = "quiz", source = "quizId", qualifiedByName = "quizIdToQuiz")
    @Mapping(target = "type", expression = "java(dyalex.mephy.orm_frameworks.entity.Question.QuestionType.valueOf(request.getType()))")
    Question toEntity(QuestionRequest request);

    @Mapping(target = "quiz", source = "quiz", qualifiedByName = "quizToQuizInfo")
    @Mapping(target = "type", expression = "java(question.getType().name())")
    QuestionResponse toResponse(Question question);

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
