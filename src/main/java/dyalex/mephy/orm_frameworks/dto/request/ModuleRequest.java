package dyalex.mephy.orm_frameworks.dto.request;

import lombok.Data;

@Data
public class ModuleRequest {
    private String title;
    private Integer orderIndex;
    private Long courseId;
}
