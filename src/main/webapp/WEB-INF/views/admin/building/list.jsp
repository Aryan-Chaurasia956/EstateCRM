<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@include file="/common/taglib.jsp" %>
<html>
<head>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/css/bootstrap.min.css">
    <title>Building List</title>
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
                        Search &amp; Look For Building
                    </small>
                </h1>
            </div><!-- /.page-header -->

            <!-- SearchField -->
            <div class="row">
                <div class="col-xs-12">
                    <div class="widget-box">
                        <div class="widget-header">
                            <h4 class="widget-title">Search Building</h4>

                            <div class="widget-toolbar">
                                <a href="#" data-action="collapse">
                                    <i class="ace-icon fa fa-chevron-up"></i>
                                </a>
                            </div>
                        </div>

                        <div class="widget-body">
                            <div class="widget-main">
                                <form:form id="formList" modelAttribute="modelSearch" action="/admin/building-list"
                                           method="GET">
                                    <div class="row form-group">
                                        <div class="col-xs-6">
                                            <label for="name">Name Of Building</label>
                                            <form:input path="name" placeholder="Name" cssClass="form-control"/>
                                        </div>
                                        <div class="col-xs-6">
                                            <label for="floorArea">Floor Area</label>
                                            <form:input type="number" path="floorArea" placeholder="Floor Area"
                                                        cssClass="form-control"/>
                                        </div>
                                    </div>
                                    <div class="row form-group">
                                        <div class="col-xs-2">
                                            <label for="district">City / District</label>
                                            <form:select path="district" cssClass="form-control">
                                                <form:option value="">--Select City / District--</form:option>
                                                <form:options items="${districts}"/>
                                            </form:select>
                                        </div>
                                        <div class="col-xs-5">
                                            <label for="ward">Locality / Area</label>
                                            <form:input path="ward" placeholder="Locality / Area" cssClass="form-control"/>
                                        </div>
                                        <div class="col-xs-5">
                                            <label for="street">Street</label>
                                            <form:input path="street" placeholder="Street" cssClass="form-control"/>
                                        </div>
                                    </div>
                                    <div class="row form-group">
                                        <div class="col-xs-4">
                                            <label for="numberOfBasement">Number Of Basement</label>
                                            <form:input type="number" path="numberOfBasement"
                                                        placeholder="Number Of Basement" cssClass="form-control"/>
                                        </div>
                                        <div class="col-xs-4">
                                            <label for="direction">Direction</label>
                                            <form:input path="direction" placeholder="Direction"
                                                        cssClass="form-control"/>
                                        </div>
                                        <div class="col-xs-4">
                                            <label for="level">Level</label>
                                            <form:input type="number" path="level" placeholder="Level"
                                                        cssClass="form-control"/>
                                        </div>
                                    </div>
                                    <div class="row form-group">
                                        <div class="col-xs-3">
                                            <label for="areaFrom">Area From</label>
                                            <form:input type="number" path="areaFrom" placeholder="Area From"
                                                        cssClass="form-control"/>
                                        </div>
                                        <div class="col-xs-3">
                                            <label for="areaTo">Area To</label>
                                            <form:input type="number" path="areaTo" placeholder="Area To"
                                                        cssClass="form-control"/>
                                        </div>
                                        <div class="col-xs-3">
                                            <label for="rentPriceFrom">Price From</label>
                                            <form:input type="number" path="rentPriceFrom" placeholder="Price From"
                                                        cssClass="form-control"/>
                                        </div>
                                        <div class="col-xs-3">
                                            <label for="rentPriceFrom">Price To</label>
                                            <form:input type="number" path="rentPriceTo" placeholder="Price to"
                                                        cssClass="form-control"/>
                                        </div>
                                    </div>
                                    <div class="row form-group">
                                        <div class="col-xs-4">
                                            <label for="managerName">Manager Name</label>
                                            <form:input path="managerName" placeholder="Manager Name"
                                                        cssClass="form-control"/>
                                        </div>
                                        <div class="col-xs-4">
                                            <label for="managerPhone">Manager Phone</label>
                                            <form:input path="managerPhone" placeholder="Manager Phone"
                                                        cssClass="form-control"/>
                                        </div>
                                        <security:authorize access="hasAnyRole('ADMIN','MANAGER')">
                                            <div class="col-xs-4">
                                                <label for="staffId">Name Of Staff</label>
                                                <form:select path="staffId" cssClass="form-control">
                                                    <form:option value="">--Select Staff--</form:option>
                                                    <form:options items="${staffs}"/>
                                                </form:select>
                                            </div>
                                        </security:authorize>
                                    </div>
                                    <div class="row form-group">
                                        <form:checkboxes items="${types}" path="typeCode"
                                                         element="div class='col-xs-2'"/>
                                    </div>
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
                                <a href="/admin/building-edit">
                                    <button class="btn btn-white btn-info btn-bold" title="Add Building">
                                        Add <i class="ace-icon fa fa-plus bigger-120 blue"></i>
                                    </button>
                                </a>
                            </div>
                        </security:authorize>
                        <security:authorize access="hasRole('ADMIN')">
                            <div class="pull-right">
                                <button id="btnDeleteBuildings" class="btn btn-white btn-danger btn-bold"
                                        title="Delete Building">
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
                                    <th>Full Address</th>
                                    <th>Number Of Basement</th>
                                    <th>Manager Name</th>
                                    <th>Manager Phone Number</th>
                                    <th>Floor Area</th>
                                    <th>Rent Price</th>
                                    <th>Empty Area</th>
                                    <th>Areas</th>
                                    <th>Service Fee</th>
                                    <th>Brokerage Fee</th>
                                    <th style="width: 100px;">Action</th>
                                </tr>
                                </thead>

                                <tbody>
                                <c:forEach var="building" items="${modelResponse}" varStatus="status">
                                    <tr role="row" class="${status.count % 2 == 0 ? 'even' : 'odd'}">
                                        <td class="center">
                                            <label class="pos-rel">
                                                <input type="checkbox" class="ace" value="${building.id}">
                                                <span class="lbl"></span>
                                            </label>
                                        </td>
                                        <td>${building.name}</td>
                                        <td>${building.address}</td>
                                        <td>${building.numberOfBasement}</td>
                                        <td>${building.managerName}</td>
                                        <td>${building.managerPhone}</td>
                                        <td>${building.floorArea}</td>
                                        <td>${building.rentArea}</td>
                                        <td>${building.emptyArea}</td>
                                        <td>${building.rentPrice}</td>
                                        <td>${building.serviceFee}</td>
                                        <td>${building.brokerageFee}</td>
                                        <td>
                                            <div class="hidden-sm hidden-xs btn-group">
                                                <security:authorize access="hasRole('ADMIN')">
                                                    <button onclick="assignBuilding(${building.id})"
                                                            class="btn btn-xs btn-success" title="Assign Building">
                                                        <i class="ace-icon fa fa-check bigger-120"></i>
                                                    </button>
                                                </security:authorize>

                                                <a href="/admin/building-edit-${building.id}"
                                                   class="btn btn-xs btn-info"
                                                   title="Edit Building">
                                                    <i class="ace-icon fa fa-pencil bigger-120"></i>
                                                </a>
                                                <security:authorize access="hasRole('ADMIN')">
                                                    <button onclick="deleteBuilding(${building.id})"
                                                            class="btn btn-xs btn-danger" title="Delete Building">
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

<div class="modal fade" id="assignmentBuildingModal" role="dialog">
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
                <button id="btnAssign" type="button" class="btn btn-success">Assign Building</button>
                <button type="button" class="btn btn-default" data-dismiss="modal">Close</button>
            </div>
        </div>

    </div>
    <input type="hidden" id="buildingId" name="buildingId" value="1">
</div>

<script>
    function assignBuilding(buildingId) {
        $('#buildingId').val(buildingId);
        $(`#assignmentBuildingModal`).modal();
        $.ajax({
            type: "GET",
            url: "/api/building/" + buildingId,
            contentType: "application/json",
            dataType: "JSON",
            success: (response) => {
                let id = response.buildingId;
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
                console.log("FAILD")
            }
        });
    }

    $("#btnDeleteBuildings").click((e) => {
        e.preventDefault();
        let ids = []
        ids = $(`#dynamic-table`).find(" tbody input[type = 'checkbox']:checked").map(function () {
            return $(this).val();
        }).get();
        if (ids.length === 0) {
            alert("Please select at least one building to delete!");
            return;
        }
        if (!confirm("Are you sure you want to delete the selected buildings?")) {
            return;
        }
        $.ajax({
            type: "DELETE",
            url: "/api/building/" + ids,
            data: JSON.stringify(ids),
            contentType: "application/json",
            success: (response) => {
                alert("Buildings deleted successfully.");
                window.location.href = "/admin/building-list";
            },
            error: (response) => {
                console.log("FAILD")
            }
        })
    });

    function deleteBuilding(buildingId) {
        let ids = [buildingId];
        if (!confirm("Are you sure you want to delete this building?")) {
            return;
        }
        $.ajax({
            type: "DELETE",
            url: "/api/building/" + ids,
            data: JSON.stringify(ids),
            contentType: "application/json",
            success: (response) => {
                alert("Building deleted successfully.");
                window.location.href = "/admin/building-list";
            },
            error: (response) => {
                console.log("FAILD")
            }
        })
    }

    $(`#btnSearchBuilding`).click((e) => {
        e.preventDefault();
        $("#formList").submit();
    })

    $(`#btnAssign`).click((e) => {
        e.preventDefault();
        data = {}
        data.buildingId = $(`#buildingId`).val();
        data.staffIds = $(`#assign-table`).find(" tbody input[type = 'checkbox']:checked").map(function () {
            return $(this).val();
        }).get();
        $.ajax({
            type: "POST",
            url: "/api/building/assignment",
            data: JSON.stringify(data),
            contentType: "application/json",
            success: (response) => {
                alert("Building assigned successfully!");
                $('#assignmentBuildingModal').modal('hide');
            },
            error: (response) => {
                console.log("FAILD")
            }
        })
    });
</script>

</body>
</html>
