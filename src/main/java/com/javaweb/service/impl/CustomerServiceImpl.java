package com.javaweb.service.impl;

import com.javaweb.entity.CustomerEntity;
import com.javaweb.entity.UserEntity;
import com.javaweb.exception.MyException;
import com.javaweb.model.dto.AssignmentCustomerDTO;
import com.javaweb.model.dto.CustomerDTO;
import com.javaweb.repository.CustomerRepository;
import com.javaweb.repository.UserRepository;
import com.javaweb.security.utils.SecurityUtils;
import com.javaweb.service.CustomerService;
import com.javaweb.utils.NumberUtils;
import com.javaweb.utils.StringUtils;
import org.modelmapper.ModelMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.ArrayList;
import java.util.Collections;
import java.util.Date;
import java.util.List;

@Service
public class CustomerServiceImpl implements CustomerService {
    @Autowired
    private CustomerRepository customerRepository;
    @Autowired
    private ModelMapper modelMapper;
    @Autowired
    private UserRepository userRepository;
    @Override
    public void addCustomer(CustomerDTO customerDTO) {
        if (!NumberUtils.isLong(customerDTO.getPhone())) {
            throw new MyException("Phone number is not long");
        }
        if (!StringUtils.check(customerDTO.getEmail()) || !StringUtils.check(customerDTO.getFullName())) {
            throw new MyException("Email or full name is invalid");
        }
        CustomerEntity customerEntity = modelMapper.map(customerDTO, CustomerEntity.class);
        if (customerEntity.getStatus() == null || customerEntity.getStatus().trim().isEmpty()) {
            customerEntity.setStatus("New");
        }
        customerRepository.save(customerEntity);
    }

    @Override
    @Transactional(readOnly = true)
    public List<CustomerDTO> getCustomerList(CustomerDTO rq) {
        List<CustomerEntity> found = customerRepository.findByFields(rq);
        List<CustomerDTO> result = new ArrayList<>();
        for (CustomerEntity customerEntity : found) {
            CustomerDTO dto = modelMapper.map(customerEntity, CustomerDTO.class);
            if (customerEntity.getStaffs() != null && !customerEntity.getStaffs().isEmpty()) {
                String staffNames = customerEntity.getStaffs().stream()
                        .map(UserEntity::getFullName)
                        .collect(java.util.stream.Collectors.joining(", "));
                dto.setManagementStaff(staffNames);
            }
            result.add(dto);
        }
        return result;
    }

    @Override
    public CustomerDTO getCustomerById(Long id) {
        CustomerEntity cusEntity = customerRepository.findById(id).get();
        return modelMapper.map(cusEntity, CustomerDTO.class);
    }

    @Override
    @Transactional
    public void addOrUpdateCustomer(CustomerDTO customerDTO) {
        CustomerEntity entity = modelMapper.map(customerDTO, CustomerEntity.class);
        if (customerDTO.getId() != null) {
            CustomerEntity existing = customerRepository.findById(customerDTO.getId()).orElse(null);
            if (existing != null) {
                entity.setStaffs(existing.getStaffs());
                entity.setIsActive(existing.getIsActive());
                entity.setCreatedDate(existing.getCreatedDate());
                entity.setCreatedBy(existing.getCreatedBy());
            }
        } else if (entity.getStatus() == null || entity.getStatus().trim().isEmpty()) {
            entity.setStatus("New");
        }
        customerRepository.save(entity);
    }

    @Override
    @Transactional
    public void deleteCustomers(List<Long> ids) {
        List<CustomerEntity> mod = new ArrayList<>();
        for (Long id : ids) {
            CustomerEntity res = customerRepository.findById(id).get();
            res.setIsActive(0);
            mod.add(res);
        }
        customerRepository.saveAll(mod);
    }
}

//CustomerEntity cus = modelMapper.map(customerDTO, CustomerEntity.class);
//        cus.setIsActive(1);
//        if (cus.getId() != null) {
//CustomerEntity exist = customerRepository.findById(cus.getId()).get();
//List<UserEntity> curStaffs = exist.getStaffs();
//Long loggedInStaffId = SecurityUtils.getPrincipal().getId();
//            if (loggedInStaffId != null) {
//UserEntity currentStaff = userRepository.findById(loggedInStaffId).get();
//
//                if (!curStaffs.contains(currentStaff)) {
//        curStaffs.add(currentStaff);
//                }
//                        }
//                        cus.setStaffs(curStaffs);
//        }
//                else {
//Long loggedInStaffId = SecurityUtils.getPrincipal().getId();
//            if (loggedInStaffId != null) {
//UserEntity currentStaff = userRepository.findById(loggedInStaffId).get();
//List<UserEntity> curStaffs = new ArrayList<>();
//                curStaffs.add(currentStaff);
//                cus.setStaffs(curStaffs);
//            }
//                    }
//                    customerRepository.save(cus);
