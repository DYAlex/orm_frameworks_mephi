package dyalex.mephy.orm_frameworks.mapper;

import org.mapstruct.*;
import dyalex.mephy.orm_frameworks.dto.nested.CourseInfo;
import dyalex.mephy.orm_frameworks.dto.request.ModuleRequest;
import dyalex.mephy.orm_frameworks.dto.response.ModuleResponse;
import dyalex.mephy.orm_frameworks.entity.Course;
import dyalex.mephy.orm_frameworks.entity.Module;

@Mapper(componentModel = "spring", unmappedTargetPolicy = ReportingPolicy.IGNORE, uses = {CourseMapper.class})
public interface ModuleMapper {

    @Mapping(target = "course", source = "courseId", qualifiedByName = "courseIdToCourse")
    Module toEntity(ModuleRequest request);

    @Mapping(target = "course", source = "course", qualifiedByName = "courseToCourseInfo")
    ModuleResponse toResponse(Module module);

    @Named("courseToCourseInfo")
    default CourseInfo courseToCourseInfo(Course course) {
        if (course == null) {
            return null;
        }
        CourseInfo courseInfo = new CourseInfo();
        courseInfo.setId(course.getId());
        courseInfo.setTitle(course.getTitle());
        return courseInfo;
    }

    @Named("courseIdToCourse")
    default Course courseIdToCourse(Long courseId) {
        if (courseId == null) {
            return null;
        }
        Course course = new Course();
        course.setId(courseId);
        return course;
    }
}
