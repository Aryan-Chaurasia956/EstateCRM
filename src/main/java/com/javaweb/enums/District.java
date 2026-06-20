package com.javaweb.enums;

import java.util.Map;
import java.util.TreeMap;

public enum District {
    QUAN_2("Quận 2"),
    QUAN_1("Quận 1"),
    QUAN_4("Quận 4");

    private String districtName;
    District(String districtName) {
        this.districtName = districtName;
    }

    public String getDistrictName() {
        return districtName;
    }

    public static Map<String, String> getAllDistricts() {
        Map<String, String> districts = new TreeMap<>();
        for (District item :  District.values()) {
            districts.put(item.toString(), item.getDistrictName());
        }
        return districts;
    }
}
