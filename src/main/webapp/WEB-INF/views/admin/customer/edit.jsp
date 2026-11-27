<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@include file="/common/taglib.jsp" %>
<html>
<head>
    <title>Modify Customer</title>
</head>
<body>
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
                <li class="active">Manage</li>
            </ul><!-- /.breadcrumb -->
        </div>

        <div class="page-content">
            <div class="ace-settings-container" id="ace-settings-container">
                <div class="btn btn-app btn-xs btn-warning ace-settings-btn" id="ace-settings-btn">
                    <i class="ace-icon fa fa-cog bigger-130"></i>
                </div>

                <div class="ace-settings-box clearfix" id="ace-settings-box">
                    <div class="pull-left width-50">
                        <div class="ace-settings-item">
                            <div class="pull-left">
                                <select id="skin-colorpicker" class="hide">
                                    <option data-skin="no-skin" value="#438EB9">#438EB9</option>
                                    <option data-skin="skin-1" value="#222A2D">#222A2D</option>
                                    <option data-skin="skin-2" value="#C6487E">#C6487E</option>
                                    <option data-skin="skin-3" value="#D0D0D0">#D0D0D0</option>
                                </select>
                            </div>
                            <span>&nbsp; Choose Skin</span>
                        </div>

                        <div class="ace-settings-item">
                            <input type="checkbox" class="ace ace-checkbox-2" id="ace-settings-navbar"/>
                            <label class="lbl" for="ace-settings-navbar"> Fixed Navbar</label>
                        </div>

                        <div class="ace-settings-item">
                            <input type="checkbox" class="ace ace-checkbox-2" id="ace-settings-sidebar"/>
                            <label class="lbl" for="ace-settings-sidebar"> Fixed Sidebar</label>
                        </div>

                        <div class="ace-settings-item">
                            <input type="checkbox" class="ace ace-checkbox-2" id="ace-settings-breadcrumbs"/>
                            <label class="lbl" for="ace-settings-breadcrumbs"> Fixed Breadcrumbs</label>
                        </div>

                        <div class="ace-settings-item">
                            <input type="checkbox" class="ace ace-checkbox-2" id="ace-settings-rtl"/>
                            <label class="lbl" for="ace-settings-rtl"> Right To Left (rtl)</label>
                        </div>

                        <div class="ace-settings-item">
                            <input type="checkbox" class="ace ace-checkbox-2" id="ace-settings-add-container"/>
                            <label class="lbl" for="ace-settings-add-container">
                                Inside
                                <b>.container</b>
                            </label>
                        </div>
                    </div><!-- /.pull-left -->

                    <div class="pull-left width-50">
                        <div class="ace-settings-item">
                            <input type="checkbox" class="ace ace-checkbox-2" id="ace-settings-hover"/>
                            <label class="lbl" for="ace-settings-hover"> Submenu on Hover</label>
                        </div>

                        <div class="ace-settings-item">
                            <input type="checkbox" class="ace ace-checkbox-2" id="ace-settings-compact"/>
                            <label class="lbl" for="ace-settings-compact"> Compact Sidebar</label>
                        </div>

                        <div class="ace-settings-item">
                            <input type="checkbox" class="ace ace-checkbox-2" id="ace-settings-highlight"/>
                            <label class="lbl" for="ace-settings-highlight"> Alt. Active Item</label>
                        </div>
                    </div><!-- /.pull-left -->
                </div><!-- /.ace-settings-box -->
            </div><!-- /.ace-settings-container -->

            <div class="page-header">
                <h1>
                    Manage
                    <small>
                        <i class="ace-icon fa fa-angle-double-right"></i>
                        Update Customer
                    </small>
                </h1>
            </div><!-- /.page-header -->

            <!-- CRUD CUSTOMER -->
            <div class="row">
                <div class="col-xs-12">
                    <form:form id="customerForm" modelAttribute="modelEditCus" action="/admin/customer-edit"
                               method="GET">
                        <div class="form-group">
                            <label class="col-xs-4" for="fullName">Name Of Customer</label>
                            <form:input cssClass="col-xs-8 form-control" placeholder="Name" path="fullName"/>
                        </div>

                        <div class="form-group">
                            <label class="col-xs-4" for="phone">Phone Number</label>
                            <form:input cssClass="col-xs-8 form-control" placeholder="Phone Number" path="phone"/>
                        </div>

                        <div class="form-group">
                            <label class="col-xs-4" for="email">Email</label>
                            <form:input cssClass="col-xs-8 form-control" placeholder="Email" path="email"/>
                        </div>

                        <div class="form-group">
                            <label class="col-xs-4" for="companyName">Company Name</label>
                            <form:input cssClass="col-xs-8 form-control" placeholder="Company Name" path="companyName"/>
                        </div>

                        <div class="form-group">
                            <label class="col-xs-4" for="demand">Demand</label>
                            <form:input cssClass="col-xs-8 form-control" placeholder="Demand" path="demand"/>
                        </div>

                        <div class="form-group">
                            <label class="col-xs-4" for="status">Status</label>
                            <form:input cssClass="col-xs-8 form-control" placeholder="e.g. New, In Progress, Site Visit Scheduled, Closed" path="status" list="statusOptions"/>
                            <datalist id="statusOptions">
                                <option value="New"/>
                                <option value="In Progress"/>
                                <option value="Site Visit Scheduled"/>
                                <option value="Converted / Closed"/>
                                <option value="Not Interested"/>
                            </datalist>
                        </div>

                        <div class="form-group">
                            <div class="col-md-offset-3 col-md-9">
                                <button class="btn btn-info" type="button" id="btnAddCustomer">
                                    <i class="ace-icon fa fa-check bigger-110"></i>
                                    <c:if test="${not empty modelEditCus.id}">
                                        Update
                                    </c:if>
                                    <c:if test="${empty modelEditCus.id}">
                                        Add
                                    </c:if>
                                </button>
                                &nbsp; &nbsp; &nbsp;
                                <button class="btn" type="reset" id="btnDecline">
                                    <i class="ace-icon fa fa-undo bigger-110"></i>
                                    Decline
                                </button>
                            </div>
                        </div>
                        <input type="hidden" name="id" id="id" value="${modelEditCus.id}"/>
                    </form:form>
                </div><!-- /.col -->
            </div><!-- /.row -->

            <!-- CUSTOMER SERVICE TABLE -->
            <div class="row" style="margin-top: 20px;">
                <div class="col-xs-12">
                    <div class="table-header">
                        Customer Service
                    </div>
                    <div>
                        <div id="dynamic-table_wrapper" class="dataTables_wrapper form-inline no-footer">
                            <table id="dynamic-table"
                                   class="table table-striped table-bordered table-hover dataTable no-footer DTTT_selectable"
                                   role="grid" aria-describedby="dynamic-table_info">
                                <thead>
                                <tr role="row">
                                    <th>Created Date</th>
                                    <th>Created By</th>
                                    <th>Modified Date</th>
                                    <th>Modified By</th>
                                    <th>Transactional Detail</th>
                                    <th style="width: 100px;">Action</th>
                                </tr>
                                </thead>

                                <tbody>
                                <c:forEach var="customer" items="${modelResponseDemand}" varStatus="status">
                                    <tr role="row" class="${status.count % 2 == 0 ? 'even' : 'odd'}">
                                        <td>${customer.createdDate}</td>
                                        <td>${customer.createdBy}</td>
                                        <td>${customer.modifiedDate}</td>
                                        <td>${customer.modifiedBy}</td>
                                        <td>${customer.demand}</td>
                                        <td style="text-align: center;">
                                            <button type="button" class="btn btn-white btn-info btn-bold"
                                                    data-toggle="modal" data-target="#addServiceModal"
                                                    title="Add Customer Service">
                                                Modify</i>
                                            </button>
                                        </td>
                                    </tr>
                                </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
            <%-- end row --%>

        </div><!-- /.page-content -->
    </div>
</div><!-- /.main-content -->

<!-- MODAL ADD SERVICE (Mới thêm) -->
<div class="modal fade" id="addServiceModal" role="dialog">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header center">
                <button type="button" class="close" data-dismiss="modal">&times;</button>
                <h4 class="modal-title">Edit Demand</h4>
            </div>
            <div class="modal-body">
                <form id="formAddService">
                    <div class="form-group">
                        <label for="newDemand"><b>Transactional Detail (Demand):</b></label>
                        <textarea class="form-control" id="newDemand" name="demand" rows="4"
                                  placeholder="Enter transactional details...">${modelEditCus.demand}</textarea>
                    </div>
                    <div class="form-group">
                        <label for="newStatus"><b>Lead Status:</b></label>
                        <input type="text" class="form-control" id="newStatus" name="status" value="${modelEditCus.status}"
                               placeholder="e.g. New, In Progress, Site Visit Scheduled, Closed" list="statusOptions"/>
                    </div>
                    <input type="hidden" name="id" value="${modelEditCus.id}"/>
                </form>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-info" id="btnSaveService">
                    <i class="ace-icon fa fa-check bigger-110"></i> Save
                </button>
                <button type="button" class="btn btn-default" data-dismiss="modal">Cancel</button>
            </div>
        </div>
    </div>
</div>

<script>
    // Xử lý Update Customer
    $("#btnAddCustomer").click((e) => {
        e.preventDefault();
        updateCustomer();
    });

    function updateCustomer() {
        let data = {};
        let formData = $(`#customerForm`).serializeArray();
        formData.forEach((v) => {
            data[v.name.toString()] = v.value;
        });
        if (data["fullName"] == "") {
            alert("Please enter the customer name and required information!");
        } else {
            $.ajax({
                type: "POST",
                url: "/api/customer",
                data: JSON.stringify(data),
                contentType: "application/json",
                success: (response) => {
                    alert("Customer updated successfully!");
                    window.location.href = "/admin/customer-list";
                },
                error: (response) => {
                    alert("Fail");
                    console.log("FAIL");
                }
            });
        }
    }

    $("#btnSaveService").click((e) => {
        e.preventDefault();
        let data = {};
        let formData = $("#formAddService").serializeArray();
        formData.forEach((v) => {
            data[v.name.toString()] = v.value;
        });

        if (!data["demand"] || data["demand"].trim() === "") {
            alert("Please enter the transactional detail (Demand)!");
            return;
        }

        $.ajax({
            type: "POST",
            url: "/api/customer/service",
            data: JSON.stringify(data),
            contentType: "application/json",
            success: (response) => {
                alert("Transaction saved successfully!");
                location.reload();
            },
            error: (response) => {
                alert("An error occurred! Please try again.");
                console.log(response);
            }
        });
    });
</script>

</body>
</html>