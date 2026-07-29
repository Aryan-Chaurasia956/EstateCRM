package com.javaweb.model.dto;

import com.javaweb.model.response.StaffResponseDTO;

import java.util.List;

public class AssignmentCustomerDTO {
    private Long customerId;
    private List<StaffResponseDTO> staffs;

    public Long getCustomerId() {
        return customerId;
    }

    public void setCustomerId(Long customerId) {
        this.customerId = customerId;
    }

    public List<StaffResponseDTO> getStaffs() {
        return staffs;
    }

    public void setStaffs(List<StaffResponseDTO> staffs) {
        this.staffs = staffs;
    }
}
