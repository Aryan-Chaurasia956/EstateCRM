package com.javaweb.enums;

import java.util.Map;
import java.util.TreeMap;

public enum BuildingType {
    TANG_TRET("Ground Floor"),
    NGUYEN_CAN("Whole Building"),
    NOI_THAT("Furnished");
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
