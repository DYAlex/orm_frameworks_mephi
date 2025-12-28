package dyalex.mephy.orm_frameworks.mapper;

import org.mapstruct.Mapper;
import org.mapstruct.ReportingPolicy;
import dyalex.mephy.orm_frameworks.dto.request.TagRequest;
import dyalex.mephy.orm_frameworks.dto.response.TagResponse;
import dyalex.mephy.orm_frameworks.entity.Tag;

@Mapper(componentModel = "spring", unmappedTargetPolicy = ReportingPolicy.IGNORE)
public interface TagMapper {
    Tag toEntity(TagRequest request);
    TagResponse toResponse(Tag tag);
}
