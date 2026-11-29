package com.jobail.hall_complain_box.controller;


import com.jobail.hall_complain_box.model.Complain;
import com.jobail.hall_complain_box.service.ComplainService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;

@RestController
@RequestMapping("api/complains")
@RequiredArgsConstructor
public class ComplainController {

    private final ComplainService complainService;

    @PostMapping("complain")
    //hence we are take request parm so it does not json to object automatically ,we have to create object in service class to store data in complain class
    public ResponseEntity<?> createComplain(@RequestParam("userId") Long userId,//inter bracket this become same to url name
                                            @RequestParam("title") String title,
                                            @RequestParam(value = "description", required = false) String description,
                                            @RequestParam(value = "image", required = false) MultipartFile image) {
        try {

            Complain complain = complainService.
                    createComplain(userId, title, description, image);
            return ResponseEntity.ok().body(complain);
        } catch (Exception e) {
            return ResponseEntity.badRequest().body(e.getMessage());
        }


    }

}
