package dyalex.mephy.orm_frameworks.dto.response;

import lombok.Data;
import dyalex.mephy.orm_frameworks.dto.nested.CategoryInfo;
import dyalex.mephy.orm_frameworks.dto.nested.UserInfo;
import java.time.LocalDate;

@Data
public class CourseResponse {
    private Long id;
    private String title;
    private String description;
    private UserInfo teacher;
    private CategoryInfo category;
    private LocalDate startDate;
    private Integer duration;
}
