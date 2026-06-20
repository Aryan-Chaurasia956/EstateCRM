package com.javaweb.model.dto;

import com.javaweb.model.response.StaffResponseDTO;

import java.util.List;

public class AssignmentBuildingDTO {
    private Long buildingId;
    private List<StaffResponseDTO> staffs;

    public Long getBuildingId() {
        return buildingId;
    }

    public void setBuildingId(Long buildingId) {
        this.buildingId = buildingId;
    }

    public List<StaffResponseDTO> getStaffs() {
        return staffs;
    }

    public void setStaffs(List<StaffResponseDTO> staffs) {
        this.staffs = staffs;
    }
}
