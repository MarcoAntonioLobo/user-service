package com.example.user_service.controller;

import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class EmailController {

    private final JavaMailSender mailSender;

    public EmailController(JavaMailSender mailSender) {
        this.mailSender = mailSender;
    }

    @PostMapping("/test-email")
    public String sendTestEmail() {
        SimpleMailMessage message = new SimpleMailMessage();
        message.setTo("teste@example.com");
        message.setSubject("Teste MailHog");
        message.setText("Olá! Este é um teste de email enviado pelo Spring Boot.");
        mailSender.send(message);
        return "Email enviado!";
    }
}
