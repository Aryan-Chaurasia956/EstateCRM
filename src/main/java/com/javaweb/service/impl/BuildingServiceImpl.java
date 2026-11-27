package com.javaweb.service.impl;

import com.javaweb.entity.BuildingEntity;
import com.javaweb.entity.RentAreaEntity;
import com.javaweb.enums.District;
import com.javaweb.model.dto.BuildingDTO;
import com.javaweb.model.request.BuildingSearchRequest;
import com.javaweb.model.response.BuildingSearchResponse;
import com.javaweb.repository.BuildingRepository;
import com.javaweb.repository.RentAreaRepository;
import com.javaweb.service.BuildingService;
import org.modelmapper.ModelMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;
import java.util.stream.Collectors;

@Service
public class BuildingServiceImpl implements BuildingService {
    @Autowired
    private BuildingRepository buildingRepository;
    @Autowired
    private RentAreaRepository rentAreaRepository;
    @Autowired
    private ModelMapper modelMapper;
    @Override
    public List<BuildingSearchResponse> getBuildings(BuildingSearchRequest rq) {
        List<BuildingEntity> buildingEntities = buildingRepository.findByKeys(rq);
        List<BuildingSearchResponse> result = new ArrayList<>();
        for (BuildingEntity buildingEntity : buildingEntities) {
            BuildingSearchResponse buildingSearchResponse = modelMapper.map(buildingEntity, BuildingSearchResponse.class);
            buildingSearchResponse.setAddress(createAddress(buildingEntity.getStreet(), buildingEntity.getWard(), buildingEntity.getDistrict()));
            buildingSearchResponse.setRentArea(createRentArea(buildingEntity.getRentAreas()));
            result.add(buildingSearchResponse);
        }
        return result;
    }

    private String createAddress(String street, String ward, String district) {
        StringBuilder result = new StringBuilder();
        if (district != null && !district.isEmpty()) result.append(street).append(", ").append(ward).append(", ").append(District.valueOf(district)
                .getDistrictName());
        return result.toString();
    }

    private String createRentArea(List<RentAreaEntity> rentAreaEntities) {
        StringBuilder result = new StringBuilder();
        for (RentAreaEntity rentAreaEntity : rentAreaEntities) {
            result.append(rentAreaEntity.getValue()).append(", ");
        }
        if (result.length() >= 2 ) result.setLength(result.length() - 2);
        return result.toString();
    }

    @Override
    public BuildingDTO getBuildingById(long id) {
        BuildingEntity building = buildingRepository.findById(id).get();
        BuildingDTO buildingDTO = modelMapper.map(building, BuildingDTO.class);
        buildingDTO.setRentArea(createRentArea(building.getRentAreas()));
        List<String> list = (building.getType() == null || building.getType().length() <= 2)
                ? new ArrayList<>()
                : Arrays.stream(building.getType().substring(1, building.getType().length() - 1).split(","))
                .map(String::trim)
                .filter(s -> !s.isEmpty())
                .collect(Collectors.toList());
        buildingDTO.setTypeCode(list);
        return buildingDTO;
    }

    @Override
    @Transactional
    public void deleteBuilding(List<Long> ids) {
//        for (Long id : ids) {
//            buildingRepository.deleteById(id);
//        }
        buildingRepository.deleteAllByIdIn(ids);
    }

    @Override
    public void addOrUpdateBuilding(BuildingDTO buildingDTO) {
        BuildingEntity building;

        // UPDATE
        if (buildingDTO.getId() != null) {
            building = buildingRepository.findById(buildingDTO.getId())
                    .orElseThrow(() -> new RuntimeException("Building not found"));
        }
        // INSERT
        else {
            building = new BuildingEntity();
        }

        // map các field từ DTO sang entity
        modelMapper.map(buildingDTO, building);

        // xóa rent area cũ
        building.getRentAreas().clear();

        // thêm rent area mới
        if (buildingDTO.getRentArea() != null
                && !buildingDTO.getRentArea().trim().isEmpty()) {

            String[] areas = buildingDTO.getRentArea().split(",");

            for (String area : areas) {
                RentAreaEntity rentArea = new RentAreaEntity();

                rentArea.setValue(Integer.parseInt(area.trim()));
                rentArea.setBuilding(building);

                building.getRentAreas().add(rentArea);
            }
        }

        buildingRepository.save(building);
    }
}
