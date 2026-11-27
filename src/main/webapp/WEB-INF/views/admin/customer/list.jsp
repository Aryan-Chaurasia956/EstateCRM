<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@include file="/common/taglib.jsp" %>
<html>
<head>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/css/bootstrap.min.css">
    <title>Customer List</title>
</head>
<body class="no-skin" style="font-family: 'Times New Roman', Times, sans-serif;">
<div class="main-content">
    <div class="main-content-inner">
        <div class="breadcrumbs" id="breadcrumbs">
            <script type="text/javascript">
                try {
                    ace.settings.check('breadcrumbs', 'fixed')
                } catch (e) {
                }
            </script>

            <ul class="breadcrumb">
                <li>
                    <i class="ace-icon fa fa-home home-icon"></i>
                    <a href="#">Home</a>
                </li>
                <li class="active">Overview</li>
            </ul><!-- /.breadcrumb -->


        </div>

        <div class="page-content">
            <div class="page-header">
                <h1>
                    Overview
                    <small>
                        <i class="ace-icon fa fa-angle-double-right"></i>
                        Search &amp; Look For Customer
                    </small>
                </h1>
            </div><!-- /.page-header -->

            <!-- SearchField -->
            <div class="row">
                <div class="col-xs-12">
                    <div class="widget-box">
                        <div class="widget-header">
                            <h4 class="widget-title">Search Customer</h4>

                            <div class="widget-toolbar">
                                <a href="#" data-action="collapse">
                                    <i class="ace-icon fa fa-chevron-up"></i>
                                </a>
                            </div>
                        </div>

                        <div class="widget-body">
                            <div class="widget-main">
                                <form:form id="formListCus" modelAttribute="modelSearchCus"
                                           action="/admin/customer-list"
                                           method="GET">
                                    <div class="row form-group">
                                        <div class="col-xs-4">
                                            <label for="fullName">Name Of Customer</label>
                                            <form:input path="fullName" placeholder="Name" cssClass="form-control"/>
                                        </div>
                                        <div class="col-xs-4">
                                            <label for="phone">Phone</label>
                                            <form:input path="phone" placeholder="Phone Number"
                                                        cssClass="form-control"/>
                                        </div>
                                        <div class="col-xs-4">
                                            <label for="email">Email</label>
                                            <form:input path="email" placeholder="Email"
                                                        cssClass="form-control"/>
                                        </div>
                                    </div>
                                    <security:authorize access="hasRole('ADMIN')">
                                        <div class="row form-group">
                                            <div class="col-xs-4">
                                                <label for="managementStaff">Staff</label>
                                                <form:select path="managementStaff" cssClass="form-control">
                                                    <form:option value="">--Select Staff--</form:option>
                                                    <form:options items="${staffs}"/>
                                                </form:select>
                                            </div>
                                        </div>
                                    </security:authorize>
                                    <div class="row">
                                        <div class="col-xs-12">
                                            <button class="btn btn-lg btn-success btn-block"
                                                    id="btnSearchBuilding">
                                                <i class="ace-icon fa fa-check"></i>
                                                Find
                                            </button>
                                        </div>
                                    </div>
                                </form:form>
                            </div>
                        </div>
                        <security:authorize access="hasRole('ADMIN')">
                            <div class="pull-right">
                                <a href="/admin/customer-add">
                                    <button class="btn btn-white btn-info btn-bold" title="Add Customer">
                                        Add <i class="ace-icon fa fa-plus bigger-120 blue"></i>
                                    </button>
                                </a>
                            </div>
                        </security:authorize>

                        <security:authorize access="hasRole('ADMIN')">
                            <div class="pull-right">
                                <button id="btnDeleteCustomers" class="btn btn-white btn-danger btn-bold"
                                        title="Delete Customers">
                                    Delete <i class="ace-icon fa fa-trash bigger-120 red"></i>
                                </button>
                            </div>
                        </security:authorize>

                    </div>
                </div><!-- /.col -->
            </div><!-- SearchFieldEnd -->


            <div class="row" style="margin-top: 20px;">
                <div class="col-xs-12">
                    <div class="table-header">
                        Results
                    </div>
                    <div>
                        <div id="dynamic-table_wrapper" class="dataTables_wrapper form-inline no-footer">
                            <table id="dynamic-table"
                                   class="table table-striped table-bordered table-hover dataTable no-footer DTTT_selectable"
                                   role="grid" aria-describedby="dynamic-table_info">
                                <thead>
                                <tr role="row">
                                    <th class="center">

                                    </th>
                                    <th>Name</th>
                                    <th>Phone Number</th>
                                    <th>Email</th>
                                    <th>Demand</th>
                                    <th>Add By</th>
                                    <th>Date Add</th>
                                    <th>Status</th>
                                    <th>Assigned Staff</th>
                                    <th style="width: 115px;">Action</th>
                                </tr>
                                </thead>

                                <tbody>
                                <c:forEach var="customer" items="${modelResponseCus}" varStatus="status">
                                    <tr role="row" class="${status.count % 2 == 0 ? 'even' : 'odd'}">
                                        <td class="center">
                                            <label class="pos-rel">
                                                <input type="checkbox" class="ace" value="${customer.id}">
                                                <span class="lbl"></span>
                                            </label>
                                        </td>
                                        <td>${customer.fullName}</td>
                                        <td>${customer.phone}</td>
                                        <td>${customer.email}</td>
                                        <td>${customer.demand}</td>
                                        <td>${customer.createdBy}</td>
                                        <td>${customer.createdDate}</td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty customer.status}">
                                                    <span class="label label-info">${customer.status}</span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="label label-default">New</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty customer.managementStaff}">
                                                    <span class="label label-success arrowed-in" title="Assigned to: ${customer.managementStaff}">
                                                        <i class="ace-icon fa fa-user"></i> ${customer.managementStaff}
                                                    </span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="label label-default">Unassigned</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td>
                                            <div class="hidden-sm hidden-xs btn-group">
                                                <security:authorize access="hasRole('ADMIN')">
                                                    <button onclick="assignCustomer(${customer.id})"
                                                            class="btn btn-xs ${not empty customer.managementStaff ? 'btn-warning' : 'btn-success'}"
                                                            title="${not empty customer.managementStaff ? 'Reassign Staff' : 'Assign Customer'}">
                                                        <i class="ace-icon fa ${not empty customer.managementStaff ? 'fa-users' : 'fa-check'} bigger-120"></i>
                                                    </button>
                                                </security:authorize>

                                                <a href="/admin/customer-edit-${customer.id}"
                                                   class="btn btn-xs btn-info"
                                                   title="Edit Customer">
                                                    <i class="ace-icon fa fa-pencil bigger-120"></i>
                                                </a>

                                                <security:authorize access="hasRole('ADMIN')">
                                                    <button onclick="deleteCustomer(${customer.id})"
                                                            class="btn btn-xs btn-danger" title="Delete Customer">
                                                        <i class="ace-icon fa fa-trash-o bigger-120"></i>
                                                    </button>
                                                </security:authorize>
                                            </div>
                                        </td>
                                    </tr>
                                </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
        </div><!-- /.page-content -->
    </div>
</div><!-- /.main-content -->

<div class="modal fade" id="assignmentCustomerModal" role="dialog">
    <div class="modal-dialog">

        <!-- Modal content-->
        <div class="modal-content">
            <div class="modal-header center">
                <button type="button" class="close" data-dismiss="modal">&times;</button>
                <h4 class="modal-title">Staff List</h4>
            </div>
            <div class="modal-body">
                <table id="assign-table"
                       class="table table-striped table-bordered table-hover dataTable no-footer DTTT_selectable"
                       role="grid" aria-describedby="dynamic-table_info">
                    <thead>
                    <th class="center">Select</th>
                    <th class="center">Staff Name</th>
                    </thead>
                    <tbody>

                    </tbody>
                </table>
            </div>
            <div class="modal-footer">
                <button id="btnAssign" type="button" class="btn btn-success">Assign Customer
                </button>
                <button type="button" class="btn btn-default" data-dismiss="modal">Close</button>
            </div>
        </div>

    </div>
    <input type="hidden" id="customerId" name="customerId" value="1">
</div>

<script>
    function assignCustomer(id) {
        $('#customerId').val(id);
        $("#assignmentCustomerModal").modal();
        $.ajax({
            type: "GET",
            url: "/api/customer/" + id,
            contentType: "application/json",
            dataType: "JSON",
            success: (response) => {
                let id = response.customerId;
                let staffs = response.staffs;
                let html = ``;
                staffs.forEach((element, index) => {
                    html += `<tr role="row">
                                    <td class="center">
                                        <label class="pos-rel">
                                            <input type="checkbox" \${element.checked} class="ace" name="checkboxStaff" value="\${element.staffId}">
                                            <span class="lbl"></span>
                                        </label>
                                    </td>
                                    <td class="center">
                                        \${element.fullName}
                                    </td>
                                </tr>`;
                })
                $("#assign-table tbody").html(html);
            },
            error: (response) => {
                console.log("FAIL");
            }
        });
    }

    $("#btnAssign").click((e) => {
        e.preventDefault();
        data = {}
        data.customerId = $(`#customerId`).val();
        data.staffIds = $(`#assign-table`).find(" tbody input[type = 'checkbox']:checked").map(function () {
            return $(this).val();
        }).get();
        $.ajax({
            type: "POST",
            url: "/api/customer/assignment",
            data: JSON.stringify(data),
            contentType: "application/json",
            success: (response) => {
                alert("Customer assigned successfully!");
                $('#assignmentCustomerModal').modal('hide');
                location.reload();
            },
            error: (response) => {
                console.log("FAIL")
            }
        })
    })

    function deleteCustomer(id) {
        let ids = [id];
        if (!confirm("Are you sure you want to delete this customer?")) {
            return;
        }
        $.ajax({
            type: "DELETE",
            url: "/api/customer/" + ids,
            data: JSON.stringify(ids),
            contentType: "application/json",
            success: (response) => {
                alert("Customer deleted successfully.");
                window.location.href = "/admin/customer-list";
            },
            error: (response) => {
                console.log("FAIL")
            }
        })
    }

    $("#btnDeleteCustomers").click((e) => {
        e.preventDefault();
        let ids = []
        ids = $(`#dynamic-table`).find(" tbody input[type = 'checkbox']:checked").map(function () {
            return $(this).val();
        }).get();
        if (ids.length === 0) {
            alert("Please select at least one customer to delete!");
            return;
        }
        if (!confirm("Are you sure you want to delete the selected customers?")) {
            return;
        }
        $.ajax({
            type: "DELETE",
            url: "/api/customer/" + ids,
            data: JSON.stringify(ids),
            contentType: "application/json",
            success: (response) => {
                alert("Customers deleted successfully.");
                window.location.href = "/admin/customer-list";
            },
            error: (response) => {
                console.log("FAILD")
            }
        })
    });
</script>

</body>
</html>
