package dyalex.mephy.orm_frameworks.mapper;

import org.mapstruct.Mapper;
import org.mapstruct.ReportingPolicy;
import dyalex.mephy.orm_frameworks.dto.request.CategoryRequest;
import dyalex.mephy.orm_frameworks.dto.response.CategoryResponse;
import dyalex.mephy.orm_frameworks.entity.Category;

@Mapper(componentModel = "spring", unmappedTargetPolicy = ReportingPolicy.IGNORE)
public interface CategoryMapper {
    Category toEntity(CategoryRequest request);
    CategoryResponse toResponse(Category category);
}
