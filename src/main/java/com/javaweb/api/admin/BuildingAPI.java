package com.javaweb.api.admin;


import com.javaweb.model.dto.AssignmentBuildingDTO;
import com.javaweb.model.dto.BuildingDTO;
import com.javaweb.model.request.AssignmentBuildingRequest;
import com.javaweb.service.BuildingService;
import com.javaweb.service.IUserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/building")
public class BuildingAPI {
    @Autowired
    private IUserService  userService;
    @Autowired
    private BuildingService buildingService;

    @PostMapping
    public void addOrUpdateBuilding(@RequestBody BuildingDTO buildingDTO) {
        buildingService.addOrUpdateBuilding(buildingDTO);
    }
    @DeleteMapping("/{ids}")
    public void deleteBuilding(@PathVariable List<Long> ids) {
        buildingService.deleteBuilding(ids);
    }

    @GetMapping("/{id}")
    public AssignmentBuildingDTO getAssignmentBuilding(@PathVariable Long id) {
        return userService.getStaffsOfBuilding(id);
    }

    @PostMapping("/assignment")
    public void updateAssigmentBuilding(@RequestBody AssignmentBuildingRequest assignmentBuildingRequest) {
        userService.updateStaffsOfBuilding(assignmentBuildingRequest);
    }
}
