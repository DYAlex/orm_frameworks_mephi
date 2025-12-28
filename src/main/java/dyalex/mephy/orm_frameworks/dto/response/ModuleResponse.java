package dyalex.mephy.orm_frameworks.dto.response;

import lombok.Data;
import dyalex.mephy.orm_frameworks.dto.nested.CourseInfo;

@Data
public class ModuleResponse {
    private Long id;
    private String title;
    private Integer orderIndex;
    private CourseInfo course;
}
