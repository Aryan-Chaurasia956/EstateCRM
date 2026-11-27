<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/common/taglib.jsp"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>${building.name} - Property Details</title>
</head>
<body>
<div class="page-wrapper">
    <div class="intro text-center mb-5">
        <div class="title-page">${building.name}</div>
        <div class="row">
            <div class="col-xs-12 a-left">
                <ul class="desc-intro">
                    <li class="home">
                        <a href="/trang-chu"><span style="color:#fff">Home</span></a>
                        <span class="mx-1" style="color:#fff"> / </span>
                    </li>
                    <li class="home">
                        <a href="/san-pham"><span style="color:#fff">Properties</span></a>
                        <span class="mx-1" style="color:#fff"> / </span>
                    </li>
                    <li class="intro-item"><span>${building.name}</span></li>
                </ul>
            </div>
        </div>
    </div>

    <div class="container mt-5 mb-5">
        <div class="row">
            <div class="col-12 col-md-7 mb-4">
                <div class="card shadow-sm border-0">
                    <div class="product${(building.id % 3) + 1}-image" style="height: 360px; border-radius: 6px 6px 0 0;"></div>
                    <div class="card-body p-4">
                        <div class="d-flex justify-content-between align-items-center mb-3">
                            <h2 style="color: #2c3e50; font-weight: 700;">${building.name}</h2>
                            <span class="badge bg-success p-2" style="font-size: 1rem;">
                                &#8377; ${not empty building.rentPrice ? building.rentPrice : 'On Request'}K / mo
                            </span>
                        </div>
                        <p class="text-muted mb-3">
                            <strong>Location:</strong>
                            ${building.street}, ${building.ward}, ${districtName}
                        </p>
                        <c:if test="${not empty building.note}">
                            <p style="font-size: 1rem; line-height: 1.6;">${building.note}</p>
                        </c:if>
                        <c:if test="${not empty building.rentPriceDescription}">
                            <p class="text-success"><strong>Pricing Note:</strong> ${building.rentPriceDescription}</p>
                        </c:if>

                        <h4 class="mt-4 mb-3" style="font-weight: 600;">Property Specifications</h4>
                        <table class="table table-bordered table-striped">
                            <tbody>
                            <tr>
                                <th style="width: 38%;">Property Type</th>
                                <td>${typeLabels}</td>
                            </tr>
                            <tr>
                                <th>Floor Area</th>
                                <td>${not empty building.floorArea ? building.floorArea : '-'} sq.ft</td>
                            </tr>
                            <tr>
                                <th>Available Rental Units</th>
                                <td>${not empty building.rentArea ? building.rentArea : '-'} sq.ft</td>
                            </tr>
                            <tr>
                                <th>Basements</th>
                                <td>${not empty building.numberOfBasement ? building.numberOfBasement : '-'}</td>
                            </tr>
                            <tr>
                                <th>Direction</th>
                                <td>${not empty building.direction ? building.direction : '-'}</td>
                            </tr>
                            <tr>
                                <th>Grade / Level</th>
                                <td>${not empty building.level ? building.level : '-'}</td>
                            </tr>
                            <tr>
                                <th>Structure</th>
                                <td>${not empty building.structure ? building.structure : '-'}</td>
                            </tr>
                            <tr>
                                <th>Service Fee</th>
                                <td>${not empty building.serviceFee ? building.serviceFee : '-'}</td>
                            </tr>
                            <tr>
                                <th>Car / Two-Wheeler Parking</th>
                                <td>Car: ${not empty building.carFee ? building.carFee : '-'} | Bike: ${not empty building.motoFee ? building.motoFee : '-'}</td>
                            </tr>
                            <tr>
                                <th>Electricity &amp; Overtime Fee</th>
                                <td>Electricity: ${not empty building.electricityFee ? building.electricityFee : '-'} | Overtime: ${not empty building.overtimeFee ? building.overtimeFee : '-'}</td>
                            </tr>
                            <tr>
                                <th>Deposit &amp; Payment Terms</th>
                                <td>${not empty building.deposit ? building.deposit : '-'} (${not empty building.payment ? building.payment : '-'})</td>
                            </tr>
                            <tr>
                                <th>Minimum Lease Term</th>
                                <td>${not empty building.rentTime ? building.rentTime : '-'}</td>
                            </tr>
                            <tr>
                                <th>Fit-Out / Decoration Period</th>
                                <td>${not empty building.decorationTime ? building.decorationTime : '-'}</td>
                            </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

            <div class="col-12 col-md-5">
                <div class="card shadow-sm border-0 mb-4">
                    <div class="card-body p-4">
                        <h4 style="font-weight: 700; color: #35BF76;">Property Manager Contact</h4>
                        <hr/>
                        <p><strong>Manager Name:</strong> ${not empty building.managerName ? building.managerName : 'SkyLand Advisory Team'}</p>
                        <p><strong>Phone:</strong> ${not empty building.managerPhone ? building.managerPhone : '+91 98110 12345'}</p>
                        <p><strong>Email:</strong> contact@skylandindia.in</p>
                    </div>
                </div>

                <div class="card shadow-sm border-0">
                    <div class="card-body p-4">
                        <h4 style="font-weight: 700; color: #2c3e50;">Inquire About This Property</h4>
                        <p class="text-muted">Submit your details and our team will contact you for a site visit.</p>
                        <form id="propertyInquiryForm">
                            <div class="mb-3">
                                <label class="form-label">Full Name</label>
                                <input type="text" name="fullName" class="form-control" placeholder="Your Full Name" required/>
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Phone Number</label>
                                <input type="text" name="phone" class="form-control" placeholder="10-digit Mobile Number" required/>
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Email</label>
                                <input type="email" name="email" class="form-control" placeholder="Email Address" required/>
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Requirement / Message</label>
                                <textarea name="demand" class="form-control" rows="3" required>Interested in ${building.name} (${building.ward}, ${districtName})</textarea>
                            </div>
                            <button type="button" id="btnPropertyInquiry" class="btn btn-success w-100" style="background-color: #35BF76; border: none;">
                                Request Callback / Site Visit
                            </button>
                        </form>
                        <div class="mt-3">
                            <a href="/san-pham" class="btn btn-outline-secondary w-100">Back to All Properties</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://code.jquery.com/jquery-3.7.1.min.js" integrity="sha256-/JqT3SQfawRcv/BIHPThkBvs0OEvtFFmqPF/lYI/Cxo=" crossorigin="anonymous"></script>
<script>
    $("#btnPropertyInquiry").click(function (e) {
        e.preventDefault();
        var data = {};
        $.each($("#propertyInquiryForm").serializeArray(), function (i, v) {
            data[v.name] = v.value;
        });
        $.ajax({
            url: '/api/contact',
            type: 'POST',
            contentType: 'application/json',
            data: JSON.stringify(data),
            success: function () {
                alert("Your inquiry for ${building.name} has been sent! Our team will contact you shortly.");
                $("#propertyInquiryForm")[0].reset();
            },
            error: function () {
                alert("Please enter a valid name, email, and numeric phone number.");
            }
        });
    });
</script>
</body>
</html>
