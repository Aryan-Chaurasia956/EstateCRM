package com.javaweb.service;

import com.javaweb.model.dto.AssignmentCustomerDTO;
import com.javaweb.model.dto.CustomerDTO;

import java.util.List;

public interface CustomerService {
    void addCustomer(CustomerDTO customerDTO) ;
    List<CustomerDTO> getCustomerList(CustomerDTO request);
    CustomerDTO getCustomerById(Long id);
    void addOrUpdateCustomer(CustomerDTO customerDTO);
    void deleteCustomers(List<Long> ids);
}
