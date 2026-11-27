<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@include file="/common/taglib.jsp" %>
<html>
<head>
    <title>Add Building</title>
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
                        Create &amp; Update Building
                    </small>
                </h1>
            </div><!-- /.page-header -->

            <!-- CRUD -->
            <div class="row">
                <div class="col-xs-12">
                    <form:form id="buildingForm" modelAttribute="buildingEdit" action="/admin/building-edit"
                               method="GET">
                        <div class="form-group">
                            <label class="col-xs-3" for="name">Name Of Builidng</label>
                            <form:input cssClass="col-xs-5 form-control" placeholder="Name" path="name"/>
                        </div>

                        <div class="form-group">
                            <label class="col-xs-3" for="district">City / District</label>
                            <form:select path="district" cssClass="col-xs-5 form-control">
                                <form:option value="">--Select City / District--</form:option>
                                <form:options items="${districts}"/>
                            </form:select>
                        </div>

                        <div class="form-group">
                            <label class="col-xs-3" for="ward">Locality / Area</label>
                            <form:input cssClass="col-xs-5 form-control"
                                        type="text"
                                        path="ward"
                                        placeholder="Locality / Area"/>
                        </div>

                        <div class="form-group">
                            <label class="col-xs-3" for="street">Street</label>
                            <form:input cssClass="col-xs-5 form-control"
                                        type="text"
                                        path="street"
                                        placeholder="Street"/>
                        </div>

                        <div class="form-group">
                            <label class="col-xs-3" for="structure">Structure</label>
                            <form:input cssClass="col-xs-5 form-control"
                                        type="text"
                                        path="structure"
                                        placeholder="Structure"/>
                        </div>

                        <div class="form-group">
                            <label class="col-xs-3" for="numberOfBasement">Number Of Basement</label>
                            <form:input cssClass="col-xs-5 form-control"
                                        type="number"
                                        path="numberOfBasement"
                                        placeholder="Number Of Basement"/>
                        </div>

                        <div class="form-group">
                            <label class="col-xs-3" for="floorArea">Floor Area</label>
                            <form:input cssClass="col-xs-5 form-control"
                                        type="number"
                                        path="floorArea"
                                        placeholder="Floor Area"/>
                        </div>

                        <div class="form-group">
                            <label class="col-xs-3" for="direction">Direction</label>
                            <form:input cssClass="col-xs-5 form-control"
                                        type="text"
                                        path="direction"
                                        placeholder="Direction"/>
                        </div>

                        <div class="form-group">
                            <label class="col-xs-3" for="level">Level</label>
                            <form:input cssClass="col-xs-5 form-control"
                                        type="text"
                                        path="level"
                                        placeholder="Level"/>
                        </div>

                        <div class="form-group">
                            <label class="col-xs-3" for="rentArea">Rent Area</label>
                            <form:input cssClass="col-xs-5 form-control"
                                        type="text"
                                        path="rentArea"
                                        placeholder="Rent Area"/>
                        </div>

                        <div class="form-group">
                            <label class="col-xs-3" for="rentPrice">Rent Price</label>
                            <form:input cssClass="col-xs-5 form-control"
                                        type="number"
                                        path="rentPrice"
                                        placeholder="Rent Price"/>
                        </div>

                        <div class="form-group">
                            <label class="col-xs-3" for="rentPriceDescription">Rent Description</label>
                            <form:input cssClass="col-xs-5 form-control"
                                        type="text"
                                        path="rentPriceDescription"
                                        placeholder="Rent Description"/>
                        </div>

                        <div class="form-group">
                            <label class="col-xs-3" for="serviceFee">Service Fee</label>
                            <form:input cssClass="col-xs-5 form-control"
                                        type="text"
                                        path="serviceFee"
                                        placeholder="Service Fee"/>
                        </div>

                        <div class="form-group">
                            <label class="col-xs-3" for="carFee">Car Fee</label>
                            <form:input cssClass="col-xs-5 form-control"
                                        type="text"
                                        path="carFee"
                                        placeholder="Car Fee"/>
                        </div>

                        <div class="form-group">
                            <label class="col-xs-3" for="motoFee">Motorbike Fee</label>
                            <form:input cssClass="col-xs-5 form-control"
                                        type="text"
                                        path="motoFee"
                                        placeholder="Motorbike Fee"/>
                        </div>

                        <div class="form-group">
                            <label class="col-xs-3" for="overtimeFee">Overtime Fee</label>
                            <form:input cssClass="col-xs-5 form-control"
                                        type="text"
                                        path="overtimeFee"
                                        placeholder="Overtime Fee"/>
                        </div>

                        <div class="form-group">
                            <label class="col-xs-3" for="deposit">Deposit</label>
                            <form:input cssClass="col-xs-5 form-control"
                                        type="text"
                                        path="deposit"
                                        placeholder="Deposit"/>
                        </div>

                        <div class="form-group">
                            <label class="col-xs-3" for="payment">Payment</label>
                            <form:input cssClass="col-xs-5 form-control"
                                        type="text"
                                        path="payment"
                                        placeholder="Payment"/>
                        </div>

                        <div class="form-group">
                            <label class="col-xs-3" for="rentTime">Lease Term</label>
                            <form:input cssClass="col-xs-5 form-control"
                                        type="text"
                                        path="rentTime"
                                        placeholder="Lease Term"/>
                        </div>

                        <div class="form-group">
                            <label class="col-xs-3" for="decorationTime">Decoration Time</label>
                            <form:input cssClass="col-xs-5 form-control"
                                        type="text"
                                        path="decorationTime"
                                        placeholder="Decoration Time"/>
                        </div>

                        <div class="form-group">
                            <label class="col-xs-3" for="managerName">Manager Name</label>
                            <form:input cssClass="col-xs-5 form-control"
                                        type="text"
                                        path="managerName"
                                        placeholder="Manager Name"/>
                        </div>

                        <div class="form-group">
                            <label class="col-xs-3" for="managerPhone">Manager Phone</label>
                            <form:input cssClass="col-xs-5 form-control"
                                        type="text"
                                        path="managerPhone"
                                        placeholder="Manager Phone"/>
                        </div>

                        <div>
                            <label class="col-xs-3" for="typeCode">Type</label>
                            <div class="row form-group" id="typeCode">
                                <form:checkboxes items="${types}"  path="typeCode" element="div class='col-xs-2'"/>
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="col-xs-3" for="brokerageFee">Brokerage Fee</label>
                            <form:input cssClass="col-xs-5 form-control"
                                        type="number"
                                        path="brokerageFee"
                                        placeholder="Brokerage Fee"/>
                        </div>

                        <div class="form-group">
                            <label class="col-xs-3" for="note">Note</label>
                            <form:textarea cssClass="col-xs-5 form-control"
                                           path="note"
                                           rows="3"
                                           placeholder="Note"/>
                        </div>
                        <div class="form-group">
                            <div class="col-md-offset-3 col-md-9">
                                <button class="btn btn-info" type="button" id="btnAddBuilding">
                                    <i class="ace-icon fa fa-check bigger-110"></i>
                                    <c:if test="${not empty buildingEdit.id}">
                                        Update
                                    </c:if>
                                    <c:if test="${empty buildingEdit.id}">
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
                        <input type="hidden" name="id" id="id" value="${buildingEdit.id}" />
                    </form:form>
                </div><!-- /.col -->
            </div><!-- /.row -->
        </div><!-- /.page-content -->
    </div>
</div><!-- /.main-content -->

<script>
    function addOrUpdate() {
        let data = {};
        let type = [];
        let formData = $(`#buildingForm`).serializeArray();
        formData.forEach((v) => {
            if (v.name != "typeCode") {
                data[v.name.toString()] = v.value;
            } else {
                type.push(v.value);
            }
        });
        data["typeCode"] = type;
        if (data["name"] == "") {
            alert("Please enter the building name and required information!");
        }
        else {
            $.ajax({
                type: "POST",
                url: "/api/building",
                data: JSON.stringify(data),
                contentType: "application/json",
                success: (response) => {
                    alert("Building saved successfully!");
                    window.location.href = "/admin/building-list";
                },
                error: (response) => {
                    console.log("FAILD")
                }
            })
        }
    }
    $("#btnAddBuilding").click((e) => {
        e.preventDefault();
        addOrUpdate();
    });
    $("#btnDecline").click((e) => {
       e.preventDefault();
       window.location.href = "/admin/building-list";
    });
</script>

</body>
</html>
