package com.javaweb.enums;

import java.util.Map;
import java.util.TreeMap;

public enum BuildingType {
    TANG_TRET("Tầng trệt"),
    NGUYEN_CAN("Nguyên căn"),
    NOI_THAT("Nội thất");
    BuildingType(String description) {
        this.description = description;
    }
    private final String description;
    public String getDescription() {
        return description;
    }
    public static Map<String, String> type() {
        Map<String, String> map = new TreeMap<>();
        for (BuildingType buildingType : BuildingType.values()) {
            map.put(buildingType.toString(), buildingType.getDescription());
        }
        return map;

    }
}
