package dyalex.mephy.orm_frameworks.dto.request;

import lombok.Data;

@Data
public class AnswerOptionRequest {
    private String text;
    private Boolean isCorrect;
    private Long questionId;
}
