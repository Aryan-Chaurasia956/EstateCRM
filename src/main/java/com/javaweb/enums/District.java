package com.javaweb.enums;

import java.util.Map;
import java.util.TreeMap;

public enum District {
    QUAN_1("Mumbai (Bandra West)"),
    QUAN_2("New Delhi (South Delhi)"),
    QUAN_3("Bengaluru (Koramangala)"),
    QUAN_4("Gurugram (DLF Phase 2)"),
    QUAN_5("Hyderabad (Gachibowli)"),
    QUAN_6("Pune (Koregaon Park)"),
    QUAN_7("Chennai (Adyar)"),
    QUAN_8("Noida (Sector 62)");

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
