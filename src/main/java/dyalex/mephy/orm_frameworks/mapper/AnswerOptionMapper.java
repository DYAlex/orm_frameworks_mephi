package dyalex.mephy.orm_frameworks.mapper;

import org.mapstruct.*;
import dyalex.mephy.orm_frameworks.dto.request.AnswerOptionRequest;
import dyalex.mephy.orm_frameworks.dto.response.AnswerOptionResponse;
import dyalex.mephy.orm_frameworks.entity.AnswerOption;
import dyalex.mephy.orm_frameworks.entity.Question;

@Mapper(componentModel = "spring", unmappedTargetPolicy = ReportingPolicy.IGNORE)
public interface AnswerOptionMapper {

    @Mapping(target = "question", source = "questionId", qualifiedByName = "questionIdToQuestion")
    AnswerOption toEntity(AnswerOptionRequest request);

    AnswerOptionResponse toResponse(AnswerOption answerOption);

    @Named("questionIdToQuestion")
    default Question questionIdToQuestion(Long questionId) {
        if (questionId == null) {
            return null;
        }
        Question question = new Question();
        question.setId(questionId);
        return question;
    }
}
