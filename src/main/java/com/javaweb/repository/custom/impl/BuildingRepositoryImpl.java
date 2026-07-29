package com.javaweb.repository.custom.impl;

import com.javaweb.entity.BuildingEntity;
import com.javaweb.model.request.BuildingSearchRequest;
import com.javaweb.repository.custom.BuildingRepositoryCustom;
import com.javaweb.utils.NumberUtils;
import com.javaweb.utils.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;
import javax.persistence.Query;
import java.util.Collections;
import java.util.List;


@Repository
public class BuildingRepositoryImpl implements BuildingRepositoryCustom {
    @PersistenceContext
    private EntityManager em;

    @Override
    public List<BuildingEntity> findByKeys(BuildingSearchRequest rq) {

        StringBuilder sql = new StringBuilder("SELECT DISTINCT b.* FROM building b ");
        StringBuilder join = new StringBuilder();
        StringBuilder where = new StringBuilder(" WHERE 1 = 1 AND ");

        // join rentarea khi tìm theo diện tích
        if (rq.getAreaFrom() != null || rq.getAreaTo() != null) {
            join.append(" JOIN rentarea ra ON b.id = ra.buildingid ");
        }

        // join assignmentbuilding + user khi tìm theo staff
        if (rq.getStaffId() != null) {
            join.append(" JOIN assignmentbuilding ab ON b.id = ab.buildingid ");
            join.append(" JOIN user u ON ab.staffid = u.id ");
        }

        if (StringUtils.check(rq.getName())) {
            where.append(" AND b.name LIKE '%").append(rq.getName()).append("%' ");
        }

        if (StringUtils.check(rq.getStreet())) {
            where.append(" AND b.street LIKE '%").append(rq.getStreet()).append("%' ");
        }

        if (StringUtils.check(rq.getWard())) {
            where.append(" AND b.ward LIKE '%").append(rq.getWard()).append("%' ");
        }

        if (StringUtils.check(rq.getDistrict())) {
            where.append(" AND b.district LIKE '%").append(rq.getDistrict()).append("%' ");
        }

        if (StringUtils.check(rq.getDirection())) {
            where.append(" AND b.direction LIKE '%").append(rq.getDirection()).append("%' ");
        }

        if (StringUtils.check(rq.getManagerName())) {
            where.append(" AND b.managername LIKE '%").append(rq.getManagerName()).append("%' ");
        }

        if (StringUtils.check(rq.getManagerPhone())) {
            where.append(" AND b.managerphone LIKE '%").append(rq.getManagerPhone()).append("%' ");
        }

        if (rq.getFloorArea() != null) {
            where.append(" AND b.floorarea = ").append(rq.getFloorArea());
        }

        if (rq.getNumberOfBasement() != null) {
            where.append(" AND b.numberofbasement = ").append(rq.getNumberOfBasement());
        }

        if (rq.getLevel() != null) {
            where.append(" AND b.level = ").append(rq.getLevel());
        }

        if (rq.getAreaFrom() != null) {
            where.append(" AND ra.value >= ").append(rq.getAreaFrom());
        }

        if (rq.getAreaTo() != null) {
            where.append(" AND ra.value <= ").append(rq.getAreaTo());
        }

        if (rq.getRentPriceFrom() != null) {
            where.append(" AND b.rentprice >= ").append(rq.getRentPriceFrom());
        }

        if (rq.getRentPriceTo() != null) {
            where.append(" AND b.rentprice <= ").append(rq.getRentPriceTo());
        }

        if (rq.getStaffId() != null) {
            where.append(" AND u.id = ").append(rq.getStaffId());
        }

        if (rq.getTypeCode() != null && !rq.getTypeCode().isEmpty()) {
            where.append(" AND (");

            for (int i = 0; i < rq.getTypeCode().size(); i++) {
                if (i > 0) {
                    where.append(" OR ");
                }
                where.append(" b.type LIKE '%")
                        .append(rq.getTypeCode().get(i))
                        .append("%'");
            }

            where.append(")");
        }

        sql.append(join).append(where);

        Query query = em.createNativeQuery(sql.toString(), BuildingEntity.class);
        return query.getResultList();
    }
}
