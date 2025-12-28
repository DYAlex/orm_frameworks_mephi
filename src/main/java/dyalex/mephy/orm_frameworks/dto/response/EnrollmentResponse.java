package dyalex.mephy.orm_frameworks.dto.response;

import lombok.Data;
import dyalex.mephy.orm_frameworks.dto.nested.CourseInfo;
import dyalex.mephy.orm_frameworks.dto.nested.UserInfo;
import java.time.LocalDateTime;

@Data
public class EnrollmentResponse {
    private Long id;
    private UserInfo user;
    private CourseInfo course;
    private LocalDateTime enrollDate;
    private String status;
}
