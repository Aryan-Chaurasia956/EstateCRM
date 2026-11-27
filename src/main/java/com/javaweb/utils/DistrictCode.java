package com.javaweb.utils;

import java.util.Map;
import java.util.TreeMap;


public enum DistrictCode {
    QUAN_1 ("Mumbai (Bandra West)"),
    QUAN_2 ("New Delhi (South Delhi)"),
    QUAN_3 ("Bengaluru (Koramangala)"),
    QUAN_4 ("Gurugram (DLF Phase 2)"),
    QUAN_5 ("Hyderabad (Gachibowli)"),
    QUAN_6 ("Pune (Koregaon Park)"),
    QUAN_7 ("Chennai (Adyar)"),
    QUAN_8 ("Noida (Sector 62)"),
    ;


    private final String districtName;
    DistrictCode(String districtName) {
        this.districtName = districtName;
    }

    public String getDistrictName() {
        return districtName;
    }


    public static Map<String,String> type(){
        Map<String,String> listType = new TreeMap<>();
        for(DistrictCode item : DistrictCode.values()){
            listType.put(item.toString() , item.districtName);
        }
        return listType;
    }

}
