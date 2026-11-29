package com.jobail.hall_complain_box.service;

import com.jobail.hall_complain_box.model.Complain;
import com.jobail.hall_complain_box.model.ComplainStatus;
import com.jobail.hall_complain_box.model.User;
import com.jobail.hall_complain_box.repo.ComplainRepository;
import com.jobail.hall_complain_box.repo.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;

@Service

@RequiredArgsConstructor
public class ComplainService {
    private final UserRepository userRepository;

    private final ComplainRepository complainRepository;

    public Complain createComplain
            (Long userId, String title, String description, MultipartFile image) throws IOException {


//first ->user validation if user is stay in database or not
        User user = userRepository.findById(userId).
                orElseThrow(() -> new RuntimeException("User with id " + userId + " not found"));//this msg goes to e.get(msg) and return to ui
        Complain complain = new Complain();//hence we are take request parm so it does not json to object auto and not store in class so we have to create object now and store data in class of complainr
        complain.setUser(user);
        complain.setTitle(title);
        complain.setDescription(description);
        complain.setStatus(ComplainStatus.PENDING);

        if (image != null && !image.isEmpty()) {
            complain.setImageData(image.getBytes());
            complain.setImageType(image.getContentType());
        }
        return complainRepository.save(complain);

    }
}
