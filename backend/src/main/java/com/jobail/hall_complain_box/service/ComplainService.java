package com.jobail.hall_complain_box.service;

import com.jobail.hall_complain_box.model.Complain;
import com.jobail.hall_complain_box.model.ComplainStatus;
import com.jobail.hall_complain_box.model.User;
import com.jobail.hall_complain_box.repo.ComplainRepository;
import com.jobail.hall_complain_box.repo.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.util.List;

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


    public List<Complain> allComplains() {

        return complainRepository.findAll(Sort.by(Sort.Direction.DESC, "createdAt"));

    }

    public List<Complain> getAllComplainsByUserId(Long userId) {
        return complainRepository.findByUser_UserIdOrderByCreatedAtDesc(userId);//here after underscore that is field and before underscore that is object type ,
        // ,why it is ,because in complain entity there is no direct field ,
        // there is a private User user ,,that is object so then in user variable we can get userId thats why underscore,,
    }

    public Complain toggleStatus(Long complainId) {
       Complain complain= complainRepository.findById(complainId).orElseThrow(()
               -> new RuntimeException("Complain with id " + complainId + " not found"));
       if(complain.getStatus().equals(ComplainStatus.PENDING)) {//here complainStatus is a enum class
           complain.setStatus(ComplainStatus.RESOLVED);
       }
       else {
           complain.setStatus(ComplainStatus.PENDING);
       }
       return  complainRepository.save(complain);// it return object from save method in repository class
    }
}
