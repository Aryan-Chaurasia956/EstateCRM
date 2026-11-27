package com.javaweb.controller.admin;

import com.javaweb.constant.SystemConstant;
import com.javaweb.model.dto.CustomerDTO;
import com.javaweb.security.utils.SecurityUtils;
import com.javaweb.service.CustomerService;
import com.javaweb.service.IUserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.servlet.ModelAndView;

@Controller(value="customerControllerOfAdmin")
public class CustomerController {
    @Autowired
    private CustomerService customerService;
    @Autowired
    private IUserService userService;
    @GetMapping(value="/admin/customer-list")
    public ModelAndView customerList(@ModelAttribute("modelSearchCus") CustomerDTO customerDTO) {
        ModelAndView mav = new ModelAndView("/admin/customer/list");
        if (SecurityUtils.getAuthorities().contains(SystemConstant.STAFF_ROLE)) {
            customerDTO.setManagementStaff(String.valueOf(SecurityUtils.getPrincipal().getId()));
        }
        mav.addObject("modelSearchCus", customerDTO);
        mav.addObject("staffs",  userService.getAllStaff());
        mav.addObject("modelResponseCus", customerService.getCustomerList(customerDTO));
        return mav;
    }

    @GetMapping(value="/admin/customer-add")
    public ModelAndView customerEdit(@ModelAttribute("modelEditCus") CustomerDTO customerDTO) {
        ModelAndView mav = new ModelAndView("/admin/customer/add");
        mav.addObject("modelEditCus", customerDTO);
        return mav;
    }

    @GetMapping(value="/admin/customer-edit-{id}")
    public ModelAndView customerEdit(@PathVariable("id") Long id) {
        ModelAndView mav = new ModelAndView("/admin/customer/edit");
        CustomerDTO customerDTO = new CustomerDTO();
        customerDTO.setId(id);
        mav.addObject("modelResponseDemand", customerService.getCustomerList(customerDTO));
        mav.addObject("modelEditCus", customerService.getCustomerById(id));
        return mav;
    }
}
