package dyalex.mephy.orm_frameworks.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import dyalex.mephy.orm_frameworks.entity.Category;

public interface CategoryRepository extends JpaRepository<Category, Long> {
}
