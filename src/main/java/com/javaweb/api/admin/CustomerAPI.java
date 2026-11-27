package com.javaweb.api.admin;

import com.javaweb.model.dto.AssignmentCustomerDTO;
import com.javaweb.model.dto.CustomerDTO;
import com.javaweb.model.request.AssignmentBuildingRequest;
import com.javaweb.model.request.AssignmentCustomerRequest;
import com.javaweb.service.CustomerService;
import com.javaweb.service.IUserService;
import com.javaweb.service.impl.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/customer")
public class CustomerAPI {
    @Autowired
    private CustomerService customerService;
    @Autowired
    private IUserService userService;
    @PostMapping
    public void addOrUpdateCustomer(@RequestBody CustomerDTO customerDTO) {
        customerService.addOrUpdateCustomer(customerDTO);
    }
    @GetMapping("/{id}")
    public AssignmentCustomerDTO getAssignmentCustomer(@PathVariable Long id) {
        return userService.getStaffsOfCustomer(id);
    }

    @PostMapping("/assignment")
    public void addAssignmentCustomer(@RequestBody AssignmentCustomerRequest assignmentCustomerRequest) {
        userService.updateStaffsOfCustomer(assignmentCustomerRequest);
    }

    @DeleteMapping("/{ids}")
    public void deleteCustomer(@PathVariable List<Long> ids) {
        customerService.deleteCustomers(ids);
    }

    @PostMapping("/service")
    public void addOrUpdateServiceDemand(@RequestBody CustomerDTO customerDTO) {
        CustomerDTO existingCustomer = customerService.getCustomerById(customerDTO.getId());
        if (customerDTO.getDemand() != null && !customerDTO.getDemand().trim().isEmpty()) {
            existingCustomer.setDemand(customerDTO.getDemand());
        }
        if (customerDTO.getStatus() != null && !customerDTO.getStatus().trim().isEmpty()) {
            existingCustomer.setStatus(customerDTO.getStatus());
        }
        customerService.addOrUpdateCustomer(existingCustomer);
    }
}
