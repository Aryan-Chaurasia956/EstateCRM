package com.javaweb.repository.custom.impl;

import com.javaweb.entity.CustomerEntity;
import com.javaweb.model.dto.CustomerDTO;
import com.javaweb.repository.custom.CustomerRepositoryCustom;
import org.springframework.stereotype.Repository;

import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;
import javax.persistence.Query;
import java.util.List;

@Repository
public class CustomerRepositoryCustomImpl implements CustomerRepositoryCustom {

    @PersistenceContext
    private EntityManager entityManager;

    @Override
    public List<CustomerEntity> findByFields(CustomerDTO rq) {
        StringBuilder sql = new StringBuilder("SELECT DISTINCT c FROM CustomerEntity c ");

        boolean hasStaff = rq.getManagementStaff() != null && !rq.getManagementStaff().trim().isEmpty();
        if (hasStaff) {
            sql.append(" JOIN c.staffs s ");
        }

        sql.append(" WHERE 1=1 ");

        sql.append(" AND c.isActive = 1 ");

        if (rq.getFullName() != null && !rq.getFullName().trim().isEmpty()) {
            sql.append(" AND c.fullName LIKE :fullName ");
        }
        if (rq.getId() != null) {
            sql.append(" AND c.id = :id ");
        }
        if (rq.getPhone() != null && !rq.getPhone().trim().isEmpty()) {
            sql.append(" AND c.phone LIKE :phone ");
        }
        if (rq.getEmail() != null && !rq.getEmail().trim().isEmpty()) {
            sql.append(" AND c.email LIKE :email ");
        }
        if (rq.getCompanyName() != null && !rq.getCompanyName().trim().isEmpty()) {
            sql.append(" AND c.companyName LIKE :companyName ");
        }
        if (rq.getDemand() != null && !rq.getDemand().trim().isEmpty()) {
            sql.append(" AND c.demand LIKE :demand ");
        }
        if (rq.getStatus() != null && !rq.getStatus().trim().isEmpty()) {
            sql.append(" AND c.status = :status "); // Trạng thái thường dùng dấu =
        }
        if (hasStaff) {
            sql.append(" AND s.id = :staffId ");
        }

        Query query = entityManager.createQuery(sql.toString(), CustomerEntity.class);

        if (rq.getFullName() != null && !rq.getFullName().trim().isEmpty()) {
            query.setParameter("fullName", "%" + rq.getFullName().trim() + "%");
        }
        if (rq.getId() != null) {
            query.setParameter("id", rq.getId());
        }
        if (rq.getPhone() != null && !rq.getPhone().trim().isEmpty()) {
            query.setParameter("phone", "%" + rq.getPhone().trim() + "%");
        }
        if (rq.getEmail() != null && !rq.getEmail().trim().isEmpty()) {
            query.setParameter("email", "%" + rq.getEmail().trim() + "%");
        }
        if (rq.getCompanyName() != null && !rq.getCompanyName().trim().isEmpty()) {
            query.setParameter("companyName", "%" + rq.getCompanyName().trim() + "%");
        }
        if (rq.getDemand() != null && !rq.getDemand().trim().isEmpty()) {
            query.setParameter("demand", "%" + rq.getDemand().trim() + "%");
        }
        if (rq.getStatus() != null && !rq.getStatus().trim().isEmpty()) {
            query.setParameter("status", rq.getStatus().trim());
        }
        if (hasStaff) {
            try {
                query.setParameter("staffId", Long.parseLong(rq.getManagementStaff().trim()));
            } catch (NumberFormatException e) {
                query.setParameter("staffId", -1L); // Xử lý lỗi nếu ID không hợp lệ
            }
        }

        return query.getResultList();
    }
}