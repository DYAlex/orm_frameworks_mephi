package dyalex.mephy.orm_frameworks.dto.request;

import lombok.Data;

@Data
public class QuizRequest {
    private String title;
    private Integer timeLimit;
    private Long moduleId;
}
