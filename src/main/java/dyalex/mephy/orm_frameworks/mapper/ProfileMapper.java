package dyalex.mephy.orm_frameworks.mapper;

import org.mapstruct.*;
import dyalex.mephy.orm_frameworks.dto.nested.UserInfo;
import dyalex.mephy.orm_frameworks.dto.request.ProfileRequest;
import dyalex.mephy.orm_frameworks.dto.response.ProfileResponse;
import dyalex.mephy.orm_frameworks.entity.Profile;
import dyalex.mephy.orm_frameworks.entity.User;

@Mapper(componentModel = "spring", unmappedTargetPolicy = ReportingPolicy.IGNORE, uses = {UserMapper.class})
public interface ProfileMapper {

    @Mapping(target = "user", source = "userId", qualifiedByName = "userIdToUser")
    Profile toEntity(ProfileRequest request);

    @Mapping(target = "user", source = "user", qualifiedByName = "profileUserToUserInfo")
    ProfileResponse toResponse(Profile profile);

    @Named("profileUserToUserInfo")
    default UserInfo profileUserToUserInfo(User user) {
        if (user == null) {
            return null;
        }
        UserInfo userInfo = new UserInfo();
        userInfo.setId(user.getId());
        userInfo.setName(user.getName());
        return userInfo;
    }

    @Named("userIdToUser")
    default User userIdToUser(Long userId) {
        if (userId == null) {
            return null;
        }
        User user = new User();
        user.setId(userId);
        return user;
    }
}
