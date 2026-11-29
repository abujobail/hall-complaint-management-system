package com.jobail.hall_complain_box.repo;

import com.jobail.hall_complain_box.model.User;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Optional;

public interface UserRepository extends JpaRepository<User, Long> {

    // রেজিস্ট্রেশনের সময় চেক করবে এই ইমেইল আগে থেকেই ডাটাবেসে আছে কি না


    boolean existsByEmail(String email);// it gives true or false

    // লগইনের সময় ইমেইল দিয়ে ইউজারের পুরো তথ্য খুঁজে বের করবে
    Optional<User> findByEmail(String email);//it return object if it finds object using email if not then it gives empty container but not null

}
