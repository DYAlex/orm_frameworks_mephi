package dyalex.mephy.orm_frameworks.mapper;

import org.mapstruct.*;
import dyalex.mephy.orm_frameworks.dto.nested.UserInfo;
import dyalex.mephy.orm_frameworks.dto.request.UserRequest;
import dyalex.mephy.orm_frameworks.dto.response.UserResponse;
import dyalex.mephy.orm_frameworks.entity.User;

@Mapper(componentModel = "spring", unmappedTargetPolicy = ReportingPolicy.IGNORE)
public interface UserMapper {
    User toEntity(UserRequest request);
    UserResponse toResponse(User user);

    @Named("userToUserInfo")
    default UserInfo userToUserInfo(User user) {
        if (user == null) {
            return null;
        }
        UserInfo userInfo = new UserInfo();
        userInfo.setId(user.getId());
        userInfo.setName(user.getName());
        return userInfo;
    }

    @Named("studentIdToUser")
    default User studentIdToUser(Long studentId) {
        if (studentId == null) {
            return null;
        }
        User user = new User();
        user.setId(studentId);
        return user;
    }
}
