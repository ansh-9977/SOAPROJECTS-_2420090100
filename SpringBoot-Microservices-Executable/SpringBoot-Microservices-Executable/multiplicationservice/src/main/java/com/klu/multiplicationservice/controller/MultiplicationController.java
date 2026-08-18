package com.klu.multiplicationservice.controller;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class MultiplicationController {

    @GetMapping("/multiplication/mul")
    public int multiply(@RequestParam int a,
                        @RequestParam int b) {
        return a * b;
    }
}