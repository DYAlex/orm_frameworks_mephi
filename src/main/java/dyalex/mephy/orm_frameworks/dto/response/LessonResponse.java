package dyalex.mephy.orm_frameworks.dto.response;

import lombok.Data;
import dyalex.mephy.orm_frameworks.dto.nested.ModuleInfo;

@Data
public class LessonResponse {
    private Long id;
    private String title;
    private String content;
    private ModuleInfo module;
}
