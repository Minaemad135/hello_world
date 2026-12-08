package com.mina.learning.controller;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class HelloController {

    @GetMapping("helloWorld")
    public String helloWorld() {
        return "Hello world ya mina!";
    }
}
