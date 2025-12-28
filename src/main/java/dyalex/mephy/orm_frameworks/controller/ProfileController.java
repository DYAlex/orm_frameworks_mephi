package dyalex.mephy.orm_frameworks.controller;

import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;
import dyalex.mephy.orm_frameworks.dto.request.ProfileRequest;
import dyalex.mephy.orm_frameworks.dto.response.ProfileResponse;
import dyalex.mephy.orm_frameworks.entity.Profile;
import dyalex.mephy.orm_frameworks.mapper.ProfileMapper;
import dyalex.mephy.orm_frameworks.service.ProfileService;

@RestController
@RequestMapping("/api/v1/profiles")
@RequiredArgsConstructor
public class ProfileController {
    private final ProfileService profileService;
    private final ProfileMapper profileMapper;

    @GetMapping("/{id}")
    public ProfileResponse getProfileById(@PathVariable Long id) {
        Profile profile = profileService.getProfileById(id);
        return profileMapper.toResponse(profile);
    }

    @PostMapping
    public ProfileResponse createProfile(@RequestBody ProfileRequest profileRequest) {
        Profile profile = profileMapper.toEntity(profileRequest);
        Profile createdProfile = profileService.createProfile(profile);
        return profileMapper.toResponse(createdProfile);
    }

    @PutMapping("/{id}")
    public ProfileResponse updateProfile(@PathVariable Long id, @RequestBody ProfileRequest profileRequest) {
        Profile profile = profileMapper.toEntity(profileRequest);
        Profile updatedProfile = profileService.updateProfile(id, profile);
        return profileMapper.toResponse(updatedProfile);
    }
}
