package dyalex.mephy.orm_frameworks.dto.response;

import lombok.Data;
import dyalex.mephy.orm_frameworks.dto.nested.ModuleInfo;
import java.util.List;

@Data
public class QuizResponse {
    private Long id;
    private String title;
    private Integer timeLimit;
    private ModuleInfo module;
    private List<QuestionResponse> questions;
}
