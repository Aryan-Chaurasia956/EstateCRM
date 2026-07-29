package com.javaweb.api.web;

import com.javaweb.model.dto.CustomerDTO;
import com.javaweb.service.CustomerService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/contact")
public class ContactAPI {
    @Autowired
    private CustomerService customerService;

    @PostMapping
    public void addContact(@RequestBody CustomerDTO customerDTO) {
        customerService.addCustomer(customerDTO);
    }
}
