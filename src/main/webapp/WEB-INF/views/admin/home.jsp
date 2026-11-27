<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/common/taglib.jsp"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<!-- <title>Home</title> -->
</head>
<body>
<div class="main-content">
    <div class="main-content-inner">
        <div class="breadcrumbs ace-save-state" id="breadcrumbs">
            <ul class="breadcrumb">
                <li>
                    <i class="ace-icon fa fa-home home-icon"></i>
                    <a href="#">Home</a>
                </li>
            </ul><!-- /.breadcrumb -->
        </div>
        <div class="page-content">
            <div class="page-header">
                <h1>
                    EstateCRM Dashboard
                    <small>
                        <i class="ace-icon fa fa-angle-double-right"></i>
                        Property, Customer &amp; Account Management
                    </small>
                </h1>
            </div>
            <div class="row">
                <div class="col-xs-12 col-sm-4">
                    <div class="widget-box">
                        <div class="widget-header">
                            <h4 class="widget-title">Building Management</h4>
                        </div>
                        <div class="widget-body">
                            <div class="widget-main">
                                <p>Search, add, update, delete, and assign properties to staff.</p>
                                <a href="/admin/building-list" class="btn btn-success btn-sm">Open Building List</a>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-xs-12 col-sm-4">
                    <div class="widget-box">
                        <div class="widget-header">
                            <h4 class="widget-title">Customer Management</h4>
                        </div>
                        <div class="widget-body">
                            <div class="widget-main">
                                <p>Track customer leads, update demands, and assign staff.</p>
                                <a href="/admin/customer-list" class="btn btn-info btn-sm">Open Customer List</a>
                            </div>
                        </div>
                    </div>
                </div>
                <security:authorize access="hasAnyRole('ADMIN','MANAGER')">
                    <div class="col-xs-12 col-sm-4">
                        <div class="widget-box">
                            <div class="widget-header">
                                <h4 class="widget-title">Account Management</h4>
                            </div>
                            <div class="widget-body">
                                <div class="widget-main">
                                    <p>Manage staff and user accounts, roles, and password resets.</p>
                                    <a href="/admin/user-list" class="btn btn-warning btn-sm">Open Account List</a>
                                </div>
                            </div>
                        </div>
                    </div>
                </security:authorize>
            </div>
        </div>
    </div>
</div><!-- /.main-content -->
</body>
</html>