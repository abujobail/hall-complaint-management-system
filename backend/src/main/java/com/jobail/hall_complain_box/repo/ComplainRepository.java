package com.jobail.hall_complain_box.repo;

import com.jobail.hall_complain_box.model.Complain;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface ComplainRepository extends JpaRepository<Complain, Long> {
    List<Complain> findByUser_userId(Long userUserId);


    List<Complain> findByUser_UserIdOrderByCreatedAtDesc(Long userId);
}
