package dyalex.mephy.orm_frameworks.mapper;

import org.mapstruct.*;
import dyalex.mephy.orm_frameworks.dto.nested.ModuleInfo;
import dyalex.mephy.orm_frameworks.dto.request.QuizRequest;
import dyalex.mephy.orm_frameworks.dto.response.QuizResponse;
import dyalex.mephy.orm_frameworks.entity.Module;
import dyalex.mephy.orm_frameworks.entity.Quiz;

@Mapper(componentModel = "spring", unmappedTargetPolicy = ReportingPolicy.IGNORE, uses = {ModuleMapper.class})
public interface QuizMapper {

    @Mapping(target = "module", source = "moduleId", qualifiedByName = "moduleIdToModule")
    Quiz toEntity(QuizRequest request);

    @Mapping(target = "module", source = "module", qualifiedByName = "moduleToModuleInfo")
    QuizResponse toResponse(Quiz quiz);

    @Named("moduleToModuleInfo")
    default ModuleInfo moduleToModuleInfo(Module module) {
        if (module == null) {
            return null;
        }
        ModuleInfo moduleInfo = new ModuleInfo();
        moduleInfo.setId(module.getId());
        moduleInfo.setTitle(module.getTitle());
        return moduleInfo;
    }

    @Named("moduleIdToModule")
    default Module moduleIdToModule(Long moduleId) {
        if (moduleId == null) {
            return null;
        }
        Module module = new Module();
        module.setId(moduleId);
        return module;
    }
}
