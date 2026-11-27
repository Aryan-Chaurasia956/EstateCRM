package com.javaweb.config;

import com.javaweb.constant.SystemConstant;
import com.javaweb.entity.BuildingEntity;
import com.javaweb.entity.RentAreaEntity;
import com.javaweb.entity.RoleEntity;
import com.javaweb.entity.UserEntity;
import com.javaweb.repository.BuildingRepository;
import com.javaweb.repository.RoleRepository;
import com.javaweb.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.CommandLineRunner;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.util.Collections;

/**
 * Seeds required roles, a default admin account, and sample Indian properties when starting against an empty database.
 */
@Component
public class DataInitializer implements CommandLineRunner {

    @Autowired
    private RoleRepository roleRepository;

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private BuildingRepository buildingRepository;

    @Autowired
    private PasswordEncoder passwordEncoder;

    @Override
    @Transactional
    public void run(String... args) {
        RoleEntity adminRole = ensureRole("ADMIN", "Admin");
        ensureRole("MANAGER", "Manager");
        RoleEntity staffRole = ensureRole("STAFF", "Staff");
        ensureRole("USER", "User");

        if (userRepository.findOneByUserName("admin") == null) {
            UserEntity admin = new UserEntity();
            admin.setUserName("admin");
            admin.setFullName("Admin User");
            admin.setEmail("admin@example.com");
            admin.setStatus(1);
            admin.setPassword(passwordEncoder.encode(SystemConstant.PASSWORD_DEFAULT));
            admin.setRoles(Collections.singletonList(adminRole));
            userRepository.save(admin);
        }

        if (userRepository.findOneByUserName("staff") == null) {
            UserEntity staff = new UserEntity();
            staff.setUserName("staff");
            staff.setFullName("Priya Nair (Staff)");
            staff.setEmail("staff@skylandindia.in");
            staff.setStatus(1);
            staff.setPassword(passwordEncoder.encode(SystemConstant.PASSWORD_DEFAULT));
            staff.setRoles(Collections.singletonList(staffRole));
            userRepository.save(staff);
        }

        if (userRepository.findOneByUserName("staff2") == null) {
            UserEntity staff2 = new UserEntity();
            staff2.setUserName("staff2");
            staff2.setFullName("Rohit Verma (Staff)");
            staff2.setEmail("staff2@skylandindia.in");
            staff2.setStatus(1);
            staff2.setPassword(passwordEncoder.encode(SystemConstant.PASSWORD_DEFAULT));
            staff2.setRoles(Collections.singletonList(staffRole));
            userRepository.save(staff2);
        }

        if (buildingRepository.count() == 0) {
            seedBuildings();
        }
    }

    private RoleEntity ensureRole(String code, String name) {
        RoleEntity role = roleRepository.findOneByCode(code);
        if (role == null) {
            role = new RoleEntity();
            role.setCode(code);
            role.setName(name);
            role = roleRepository.save(role);
        }
        return role;
    }

    private void seedBuildings() {
        createBuilding(
                "Sky Park Residency",
                "12 MG Road",
                "Koramangala",
                "QUAN_3",
                2,
                1450,
                "East",
                "Grade A",
                85,
                "INR 85,000 / month for commercial & luxury units",
                "[TANG_TRET, NOI_THAT]",
                "Rajesh Sharma",
                "+91 98450 11223",
                "Prime commercial & residential space near Cubbon Park with 24/7 power backup.",
                new int[]{850, 1200, 1550}
        );
        createBuilding(
                "Lodha Crest Tower",
                "48 Linking Road",
                "Bandra West",
                "QUAN_1",
                3,
                2200,
                "North-East",
                "Grade A+",
                150,
                "INR 1.50 Lakh / month inclusive of clubhouse access",
                "[NGUYEN_CAN, NOI_THAT]",
                "Priya Deshmukh",
                "+91 98201 44556",
                "Sea-facing luxury commercial and residential suites in Bandra West, Mumbai.",
                new int[]{1100, 1800, 2200}
        );
        createBuilding(
                "Cyber Hub Corporate Park",
                "Plot 46, Cyber City",
                "DLF Phase 2",
                "QUAN_4",
                4,
                3500,
                "North",
                "Grade A+",
                195,
                "INR 1.95 Lakh / month for IT & enterprise offices",
                "[TANG_TRET, NGUYEN_CAN]",
                "Vikram Malhotra",
                "+91 98110 77889",
                "Modern IT park in Gurugram with metro connectivity and multi-level parking.",
                new int[]{1500, 2500, 3500}
        );
        createBuilding(
                "South Point Enclave",
                "22 Aurobindo Marg",
                "Hauz Khas",
                "QUAN_2",
                2,
                1800,
                "South-East",
                "Grade A",
                125,
                "INR 1.25 Lakh / month near Hauz Khas Metro",
                "[NGUYEN_CAN, NOI_THAT]",
                "Ananya Verma",
                "+91 98104 33445",
                "Boutique office and luxury apartment building in South Delhi.",
                new int[]{950, 1400, 1800}
        );
        createBuilding(
                "TechVista Business Center",
                "18 Financial District Road",
                "Gachibowli",
                "QUAN_5",
                3,
                2800,
                "West",
                "Grade A",
                110,
                "INR 1.10 Lakh / month for plug-and-play workspaces",
                "[TANG_TRET, NOI_THAT]",
                "Karthik Reddy",
                "+91 98490 55667",
                "Ready-to-move furnished workspaces in Hyderabad IT corridor.",
                new int[]{1200, 2000, 2800}
        );
        createBuilding(
                "Koregaon Emerald Plaza",
                "7 North Main Road",
                "Koregaon Park",
                "QUAN_6",
                2,
                1600,
                "East",
                "Grade A",
                95,
                "INR 95,000 / month with landscaped courtyard",
                "[TANG_TRET, NGUYEN_CAN, NOI_THAT]",
                "Sneha Kulkarni",
                "+91 98220 99001",
                "Upscale commercial & retail building in Koregaon Park, Pune.",
                new int[]{800, 1250, 1600}
        );
    }

    private void createBuilding(
            String name, String street, String ward, String district,
            int basements, int floorArea, String direction, String level,
            int rentPrice, String rentDesc, String type,
            String managerName, String managerPhone, String note, int[] areas
    ) {
        BuildingEntity b = new BuildingEntity();
        b.setName(name);
        b.setStreet(street);
        b.setWard(ward);
        b.setDistrict(district);
        b.setNumberOfBasement(basements);
        b.setFloorArea(floorArea);
        b.setDirection(direction);
        b.setLevel(level);
        b.setRentPrice(rentPrice);
        b.setRentPriceDescription(rentDesc);
        b.setServiceFee("INR 12 / sq.ft");
        b.setCarFee("INR 3,500 / month");
        b.setMotoFee("INR 1,000 / month");
        b.setOvertimeFee("INR 500 / hour");
        b.setWaterFee("As per municipal meter");
        b.setElectricityfee("INR 8 / unit");
        b.setDeposit("3 months rent");
        b.setPayment("Monthly / Quarterly");
        b.setRentTime("Minimum 1 year");
        b.setDecorationTime("30 days rent-free");
        b.setBrokerageFee(new BigDecimal("1.00"));
        b.setStructure("RCC Framed Structure");
        b.setType(type);
        b.setManagerName(managerName);
        b.setManagerPhone(managerPhone);
        b.setNote(note);

        for (int areaVal : areas) {
            RentAreaEntity ra = new RentAreaEntity();
            ra.setValue(areaVal);
            ra.setBuilding(b);
            b.getRentAreas().add(ra);
        }
        buildingRepository.save(b);
    }
}
