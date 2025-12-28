package dyalex.mephy.orm_frameworks.dto.request;

import lombok.Data;

@Data
public class ProfileRequest {
    private String bio;
    private String avatarUrl;
    private String contactInfo;
    private Long userId;
}
