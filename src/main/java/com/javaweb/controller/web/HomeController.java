package com.javaweb.controller.web;

import com.javaweb.enums.BuildingType;
import com.javaweb.enums.District;
import com.javaweb.model.dto.BuildingDTO;
import com.javaweb.model.dto.UserDTO;
import com.javaweb.model.request.BuildingSearchRequest;
import com.javaweb.service.BuildingService;
import com.javaweb.service.IUserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.web.authentication.logout.SecurityContextLogoutHandler;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.servlet.ModelAndView;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.util.Map;
import java.util.stream.Collectors;

@Controller(value = "homeControllerOfWeb")
public class HomeController {
    @Autowired
    IUserService userService;

    @Autowired
    BuildingService buildingService;

    @RequestMapping(value = {"/", "/trang-chu"}, method = RequestMethod.GET)
    public ModelAndView homePage(@ModelAttribute("modelSearch") BuildingSearchRequest buildingSearchRequest, HttpServletRequest request) {
        ModelAndView mav = new ModelAndView("web/home");
        mav.addObject("modelSearch", buildingSearchRequest);
        mav.addObject("districts", District.getAllDistricts());
        mav.addObject("types", BuildingType.type());
        mav.addObject("buildings", buildingService.getBuildings(new BuildingSearchRequest()));
        return mav;
    }

    @GetMapping(value="/gioi-thieu")
    public ModelAndView introducceBuiding(){
        ModelAndView mav = new ModelAndView("web/introduce");
        return mav;
    }

    @GetMapping(value="/san-pham")
    public ModelAndView buidingList(@ModelAttribute("modelSearch") BuildingSearchRequest buildingSearchRequest){
        ModelAndView mav = new ModelAndView("/web/list");
        mav.addObject("modelSearch", buildingSearchRequest);
        mav.addObject("districts", District.getAllDistricts());
        mav.addObject("types", BuildingType.type());
        mav.addObject("buildings", buildingService.getBuildings(buildingSearchRequest));
        return mav;
    }

    @GetMapping(value="/property-detail-{id}")
    public ModelAndView propertyDetail(@PathVariable("id") Long id) {
        ModelAndView mav = new ModelAndView("web/detail");
        BuildingDTO building = buildingService.getBuildingById(id);
        mav.addObject("building", building);

        String districtName = "";
        if (building.getDistrict() != null && !building.getDistrict().isEmpty()) {
            try {
                districtName = District.valueOf(building.getDistrict()).getDistrictName();
            } catch (IllegalArgumentException ignored) {
                districtName = building.getDistrict();
            }
        }
        mav.addObject("districtName", districtName);

        Map<String, String> typeMap = BuildingType.type();
        String typeLabels = (building.getTypeCode() == null || building.getTypeCode().isEmpty())
                ? "Commercial / Residential"
                : building.getTypeCode().stream()
                    .map(code -> typeMap.getOrDefault(code, code))
                    .collect(Collectors.joining(", "));
        mav.addObject("typeLabels", typeLabels);
        return mav;
    }

    @GetMapping(value="/tin-tuc")
    public ModelAndView news(){
        ModelAndView mav = new ModelAndView("/web/news");
        return mav;
    }

    @GetMapping(value="/lien-he")
    public ModelAndView contact(){
        ModelAndView mav = new ModelAndView("/web/contact");
        return mav;
    }

    @RequestMapping(value = "/login", method = RequestMethod.GET)
    public ModelAndView login() {
        ModelAndView mav = new ModelAndView("login");
        return mav;
    }

    @RequestMapping(value = "/sign-up", method = RequestMethod.GET)
    public ModelAndView signup() {
        ModelAndView mav = new ModelAndView("sign-up");
        return mav;
    }

    @RequestMapping(value = "/sign-up", method = RequestMethod.POST)
    public String registerUser(@ModelAttribute UserDTO userDTO) {
        try {
            userDTO.setRoleCode("USER");
            UserDTO res = userService.insert(userDTO);
            if (res == null) {
                return "redirect:/sign-up?error";
            }
            return "redirect:/login?success=register_success";
        } catch (Exception e) {
            return "redirect:/sign-up?error";
        }
    }

    @RequestMapping(value = "/access-denied", method = RequestMethod.GET)
    public ModelAndView accessDenied() {
        return new ModelAndView("redirect:/login?accessDenied");
    }

    @RequestMapping(value = "/logout", method = RequestMethod.GET)
    public ModelAndView logout(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        Authentication auth = SecurityContextHolder.getContext().getAuthentication();
        if (auth != null) {
            new SecurityContextLogoutHandler().logout(request, response, auth);
        }
        return new ModelAndView("redirect:/trang-chu");
    }
}
