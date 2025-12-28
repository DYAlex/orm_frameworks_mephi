package dyalex.mephy.orm_frameworks.dto.response;

import lombok.Data;
import dyalex.mephy.orm_frameworks.dto.nested.AssignmentInfo;
import dyalex.mephy.orm_frameworks.dto.nested.UserInfo;
import java.time.LocalDateTime;

@Data
public class SubmissionResponse {
    private Long id;
    private String content;
    private LocalDateTime submittedAt;
    private Integer score;
    private String feedback;
    private AssignmentInfo assignment;
    private UserInfo student;
}
