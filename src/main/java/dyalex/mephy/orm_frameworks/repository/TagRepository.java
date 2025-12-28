package dyalex.mephy.orm_frameworks.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import dyalex.mephy.orm_frameworks.entity.Tag;

public interface TagRepository extends JpaRepository<Tag, Long> {
}
