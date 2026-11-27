package com.javaweb.controller.admin;



import com.javaweb.constant.SystemConstant;
import com.javaweb.enums.BuildingType;
import com.javaweb.enums.District;
import com.javaweb.model.dto.BuildingDTO;
import com.javaweb.model.request.BuildingSearchRequest;
import com.javaweb.model.response.BuildingSearchResponse;
import com.javaweb.security.utils.SecurityUtils;
import com.javaweb.service.BuildingService;
import com.javaweb.service.IUserService;
import org.modelmapper.ModelMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.util.MultiValueMap;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

import javax.servlet.http.HttpServletRequest;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

@Controller(value="buildingControllerOfAdmin")
public class BuildingController {
    @Autowired
    IUserService iUserService;
    @Autowired
    BuildingService buildingService;
    @GetMapping(value="/admin/building-list")
    public ModelAndView buildingList(@ModelAttribute("modelSearch") BuildingSearchRequest rq, HttpServletRequest request) {
        ModelAndView modelAndView = new ModelAndView("/admin/building/list");
        if (SecurityUtils.getAuthorities().contains(SystemConstant.STAFF_ROLE)) {
            rq.setStaffId(SecurityUtils.getPrincipal().getId());
        }
        modelAndView.addObject("modelSearch", rq);
        // Xu ly db lay du lieu can thiet cua field tim kiem
        List<BuildingSearchResponse> buildings = buildingService.getBuildings(rq);
        //end
        modelAndView.addObject("modelResponse", buildings);
        modelAndView.addObject("staffs", iUserService.getAllStaff());
        modelAndView.addObject("districts", District.getAllDistricts());
        modelAndView.addObject("types", BuildingType.type());
        return modelAndView;
    }

    @GetMapping(value="/admin/building-edit")
    public ModelAndView buildingEdit(@ModelAttribute("buildingEdit")BuildingDTO buildingDTO, HttpServletRequest request) {
        ModelAndView modelAndView = new ModelAndView("/admin/building/edit");
        modelAndView.addObject("buildingEdit",buildingDTO);
        modelAndView.addObject("districts", District.getAllDistricts());
        modelAndView.addObject("types", BuildingType.type());
        return modelAndView;
    }

    @GetMapping(value="/admin/building-edit-{id}")
    public ModelAndView buildingEdit(@PathVariable("id") Long id, HttpServletRequest request) {
        ModelAndView modelAndView = new ModelAndView("/admin/building/edit");
        //Xuong db do du lieu vao buildingDTO
        BuildingDTO dto = buildingService.getBuildingById(id);
        //end
        modelAndView.addObject("buildingEdit", dto);
        modelAndView.addObject("districts", District.getAllDistricts());
        modelAndView.addObject("types", BuildingType.type());
        return modelAndView;
    }
}
