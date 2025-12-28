package dyalex.mephy.orm_frameworks.controller;

import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import dyalex.mephy.orm_frameworks.dto.request.CourseReviewRequest;
import dyalex.mephy.orm_frameworks.dto.response.CourseReviewResponse;
import dyalex.mephy.orm_frameworks.entity.CourseReview;
import dyalex.mephy.orm_frameworks.mapper.CourseReviewMapper;
import dyalex.mephy.orm_frameworks.service.CourseReviewService;

import java.util.List;
import java.util.stream.Collectors;

@RestController
@RequestMapping("/api/v1/course-reviews")
@RequiredArgsConstructor
public class CourseReviewController {
    private final CourseReviewService courseReviewService;
    private final CourseReviewMapper courseReviewMapper;

    @GetMapping
    public List<CourseReviewResponse> getAllCourseReviews() {
        return courseReviewService.getAllCourseReviews().stream()
                .map(courseReviewMapper::toResponse)
                .collect(Collectors.toList());
    }

    @GetMapping("/{id}")
    public CourseReviewResponse getCourseReviewById(@PathVariable Long id) {
        CourseReview courseReview = courseReviewService.getCourseReviewById(id);
        return courseReviewMapper.toResponse(courseReview);
    }

    @PostMapping
    public CourseReviewResponse createCourseReview(@RequestBody CourseReviewRequest courseReviewRequest) {
        CourseReview courseReview = courseReviewMapper.toEntity(courseReviewRequest);
        CourseReview createdCourseReview = courseReviewService.createCourseReview(courseReview);
        return courseReviewMapper.toResponse(createdCourseReview);
    }

    @PostMapping("/{courseId}/{studentId}")
    public CourseReviewResponse createCourseReview(
            @PathVariable Long courseId,
            @PathVariable Long studentId,
            @RequestBody CourseReviewRequest courseReviewRequest) {
        CourseReview courseReview = courseReviewMapper.toEntity(courseReviewRequest);
        CourseReview createdCourseReview = courseReviewService.createCourseReview(courseId, studentId, courseReview);
        return courseReviewMapper.toResponse(createdCourseReview);
    }

    @PutMapping("/{id}")
    public CourseReviewResponse updateCourseReview(@PathVariable Long id, @RequestBody CourseReviewRequest courseReviewRequest) {
        CourseReview updatedReview = courseReviewService.updateCourseReview(id, courseReviewRequest);
        return courseReviewMapper.toResponse(updatedReview);
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteCourseReview(@PathVariable Long id) {
        courseReviewService.deleteCourseReview(id);
        return ResponseEntity.noContent().build();
    }
}
