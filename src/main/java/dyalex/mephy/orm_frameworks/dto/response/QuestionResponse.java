package dyalex.mephy.orm_frameworks.dto.response;

import lombok.Data;
import dyalex.mephy.orm_frameworks.dto.nested.QuizInfo;
import java.util.List;

@Data
public class QuestionResponse {
    private Long id;
    private String text;
    private String type;
    private QuizInfo quiz;
    private List<AnswerOptionResponse> options;
}
