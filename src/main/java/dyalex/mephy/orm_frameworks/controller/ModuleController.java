package dyalex.mephy.orm_frameworks.controller;

import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import dyalex.mephy.orm_frameworks.dto.request.ModuleRequest;
import dyalex.mephy.orm_frameworks.dto.response.ModuleResponse;
import dyalex.mephy.orm_frameworks.entity.Module;
import dyalex.mephy.orm_frameworks.mapper.ModuleMapper;
import dyalex.mephy.orm_frameworks.service.ModuleService;

import java.util.List;
import java.util.stream.Collectors;

@RestController
@RequestMapping("/api/v1/modules")
@RequiredArgsConstructor
public class ModuleController {
    private final ModuleService moduleService;
    private final ModuleMapper moduleMapper;

    @GetMapping
    public List<ModuleResponse> getAllModules() {
        return moduleService.getAllModules().stream()
                .map(moduleMapper::toResponse)
                .collect(Collectors.toList());
    }

    @GetMapping("/{id}")
    public ModuleResponse getModuleById(@PathVariable Long id) {
        Module module = moduleService.getModuleById(id);
        return moduleMapper.toResponse(module);
    }

    @PostMapping
    public ModuleResponse createModule(@RequestBody ModuleRequest moduleRequest) {
        Module module = moduleMapper.toEntity(moduleRequest);
        Module createdModule = moduleService.createModule(module);
        return moduleMapper.toResponse(createdModule);
    }

    @PutMapping("/{id}")
    public ModuleResponse updateModule(@PathVariable Long id, @RequestBody ModuleRequest moduleRequest) {
        Module updatedModule = moduleService.updateModule(id, moduleRequest);
        return moduleMapper.toResponse(updatedModule);
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteModule(@PathVariable Long id) {
        moduleService.deleteModule(id);
        return ResponseEntity.noContent().build();
    }
}
