package com.javaweb.service;

import com.javaweb.model.dto.BuildingDTO;
import com.javaweb.model.request.BuildingSearchRequest;
import com.javaweb.model.response.BuildingSearchResponse;

import java.util.List;

public interface BuildingService {
    List<BuildingSearchResponse> getBuildings(BuildingSearchRequest rq);
    BuildingDTO getBuildingById(long id);
    void deleteBuilding(List<Long> ids);
    void addOrUpdateBuilding(BuildingDTO buildingDTO);
}
