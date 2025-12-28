package dyalex.mephy.orm_frameworks.dto.response;

import lombok.Data;
import dyalex.mephy.orm_frameworks.dto.nested.QuizInfo;
import dyalex.mephy.orm_frameworks.dto.nested.UserInfo;
import java.time.LocalDateTime;

@Data
public class QuizSubmissionResponse {
    private Long id;
    private Integer score;
    private LocalDateTime takenAt;
    private QuizInfo quiz;
    private UserInfo student;
}
