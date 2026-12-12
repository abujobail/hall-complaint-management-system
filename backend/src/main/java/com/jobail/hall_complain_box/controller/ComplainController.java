package com.jobail.hall_complain_box.controller;


import com.jobail.hall_complain_box.model.Complain;
import com.jobail.hall_complain_box.service.ComplainService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.util.List;

@RestController
@RequestMapping("api/complains")
@RequiredArgsConstructor
public class ComplainController {

    private final ComplainService complainService;

    @PostMapping("complain")
    //hence we are take request parm so it does not json to object automatically ,we have to create object in service class to store data in complain class,,here it is a map
    public ResponseEntity<?> createComplain(@RequestParam("userId") Long userId,//inter bracket this become same to url name
                                            @RequestParam("title") String title,
                                            @RequestParam(value = "description", required = false) String description,
                                            @RequestParam(value = "image", required = false) MultipartFile image) {
        try {

            Complain complain = complainService.
                    createComplain(userId, title, description, image);//requestparam not create object from json ,
            // then we can not pass object thats why we pass all parameter so that it can create object in service class
            return ResponseEntity.ok().body(complain);
        } catch (Exception e) {
            return ResponseEntity.badRequest().body(e.getMessage());
        }


    }

    @GetMapping
    public ResponseEntity<?> allComplains() {
        try {

            List<Complain> complains = complainService.allComplains();
            return ResponseEntity.ok().body(complains);
        } catch (Exception e) {
            return ResponseEntity.badRequest().body(e.getMessage());
        }

    }

    @GetMapping("user/{userId}")//it returns user all complains by id  
    public ResponseEntity<?> getAllComplainsByUserId(@PathVariable Long userId) {//<?> this is widcard ,it means anything return that can be string ,list ,Integer etc
        List<Complain> complains = complainService.getAllComplainsByUserId(userId);
        return ResponseEntity.ok().body(complains);
    }

    @PutMapping("/{complainId}/status")
    public ResponseEntity<?> toggleStatus(@PathVariable Long complainId) {
        try {
            Complain complain =complainService.toggleStatus(complainId);
            return  ResponseEntity.ok().body(complain);
        } catch (Exception e) {
            return  ResponseEntity.badRequest().body(e.getMessage());
        }


    }
@DeleteMapping("/{complainId}")
    public  ResponseEntity<?> deleteComplain(@PathVariable Long complainId) {
        try {
            complainService.deleteComplain(complainId);
            return   ResponseEntity.ok().body("Complaint deleted successfully");
        }catch (Exception e) {
            return   ResponseEntity.badRequest().body(e.getMessage());
        }
    }
}
