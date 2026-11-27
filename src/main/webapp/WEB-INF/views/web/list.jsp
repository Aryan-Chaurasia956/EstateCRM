<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>
<%@include file="/common/taglib.jsp"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>

<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Properties</title>
</head>

<body>
<div class="page-wrapper">
    <!-- INTRO  -->
    <div class="intro text-center">
        <div class="title-page">All Projects</div>
        <div class="row">
            <div class="col-xs-12 a-left">
                <ul class="desc-intro">
                    <li class="home">
                        <a href="/trang-chu"><span style="color:#fff">Home</span></a>
                        <span class="mx-1" style="color:#fff"> / </span>
                    </li>
                    <li class="intro-item"><span>All Properties</span></li>
                </ul>
            </div>
        </div>
    </div>
    <!-- SEARCH  -->
    <div class="search">
        <div class="container">
            <form action="/san-pham" method="GET">
            <div class="row">
                <div class="col-12 col-md-3 search-item">
                    <p class="search-text">Property Name</p>
                    <input type="text" class="search-option" name="name" value="${modelSearch.name}" placeholder="Search by property name..."/>
                </div>
                <div class="col-12 col-md-3 search-item">
                    <p class="search-text">Select City / District</p>
                    <select class="search-option" name="district" id="search-district">
                        <option value="">-- All Cities / Districts --</option>
                        <c:forEach var="item" items="${districts}">
                            <option value="${item.key}" ${modelSearch.district == item.key ? 'selected' : ''}>${item.value}</option>
                        </c:forEach>
                    </select>
                </div>

                <div class="col-12 col-md-3 search-item">
                    <p class="search-text">Select Property Type</p>
                    <select class="search-option" name="typeCode" id="search-type">
                        <option value="">-- All Property Types --</option>
                        <c:forEach var="item" items="${types}">
                            <option value="${item.key}">${item.value}</option>
                        </c:forEach>
                    </select>
                </div>
                <div class="col-12 col-md-3 search-btn">
                    <button type="submit" class="search-btn-text pb-0">
                        <i class="fa-solid fa-magnifying-glass search-btn-icon"></i>
                        <span>Quick Search</span>
                    </button>
                </div>
            </div>
            </form>
        </div>
    </div>

    <!-- CONTENT  -->
    <div class="product mt-5">
        <div class="container">
            <c:if test="${empty buildings}">
                <div class="alert alert-info text-center">
                    No properties matched your search filters. <a href="/san-pham" class="alert-link">Show all properties</a>.
                </div>
            </c:if>
            <div class="row">
                <c:forEach var="building" items="${buildings}" varStatus="st">
                    <div class="col-12 col-md-4 mb-4">
                        <div class="product1 ${st.index % 2 == 0 ? 'vip' : 'hot'}">
                            <div class="product${(st.index % 3) + 1}-image new"></div>

                            <div class="product1-conntent">
                                <div class="product1-conntent-header">
                                    <a href="/property-detail-${building.id}">${building.name}</a>
                                </div>
                                <span class="product1-conntent-title">Premium commercial and residential spaces at ${building.name}. Manager: ${not empty building.managerName ? building.managerName : 'SkyLand Team'}.</span>
                                <ul class="product1-conntent-list">
                                    <li class="product1-conntent-item">
                                        <i class="fa-solid fa-location-dot"></i>
                                        <span>${building.address}</span>
                                    </li>
                                    <li class="product1-conntent-item">
                                        <i class="fa-solid fa-building"></i>
                                        <span>Floor Area: ${not empty building.floorArea ? building.floorArea : '-'} sq.ft | Basements: ${not empty building.numberOfBasement ? building.numberOfBasement : 0}</span>
                                    </li>
                                    <li class="product1-conntent-item">
                                        <i class="fa-solid fa-earth-asia"></i>
                                        <span>Rental Units: ${not empty building.rentArea ? building.rentArea : '-'} sq.ft</span>
                                    </li>
                                </ul>
                            </div>
                            <div class="product1-footer">
                                <span class="product1-footer-cost">&#8377;${not empty building.rentPrice ? building.rentPrice : 'N/A'}K/mo</span>
                                <button type="button" class="product1-footer-detail" onclick="window.location.href='/property-detail-${building.id}'"><a href="/property-detail-${building.id}" style="color:#fff">View Details</a></button>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </div>

        <!-- TIEN TRINH  -->
        <div class="container text-center">
            <div class="shop-pag text-xs-right mt-5">
                <nav class="text-center">
                    <ul class="pagination clearfix justify-content-center">
                        <li class="page-item disabled"><a class="page-link" href="#">«</a></li>
                        <li class="active page-item disabled"><a class="page-link" href="javascript:;">1</a></li>
                        <li class="page-item"><a class="page-link" onclick="doSearch(2)" href="javascript:;">2</a>
                        </li>
                        <li class="page-item"><a class="page-link" onclick="doSearch(2)" href="javascript:;">»</a>
                        </li>
                    </ul>
                </nav>
            </div>
        </div>

        <!-- FOOTER  -->
        <footer class="footer">
            <div class="container">
                <div class="top-footer text-center mt-0">
                    <div class="logo logo-footer pt-5">
                        <a href="/trang-chu"><img src="https://bizweb.dktcdn.net/100/328/362/themes/894751/assets/logo_footer.png?1676257083798"
                                                       alt="logo-footer"></a>
                        <p class="desc-logo-footer mt-3">With over 10 years of experience, SkyLand is proud to be a
                            leading real estate brokerage, transaction, and marketing platform.</p>
                        <div class="item-footer mt-5">
                            <div class="row">
                                <div class="col-12 col-md-4 text-center">
                                    <div class="icon-footer">
                                        <img src="https://bizweb.dktcdn.net/100/328/362/themes/894751/assets/place_maps.png?1676257083798" alt="">
                                    </div>
                                    <div class="content-center-footer">
                                        <p class="mb-1 mt-3">Headquarters</p>
                                        <p class="desc-footer">Plot 46, Cyber Hub Road, DLF Phase 2, Gurugram, Haryana</p>
                                    </div>
                                </div>
                                <div class="col-12 col-md-4 text-center">
                                    <div class="icon-footer">
                                        <img src="https://bizweb.dktcdn.net/100/328/362/themes/894751/assets/place_phone.png?1676257083798" alt="">
                                    </div>
                                    <div class="content-center-footer">
                                        <p class="mb-1 mt-3">Hotline</p>
                                        <p class="desc-footer"><a class="a-text" href="#">+91 98110 12345</a></p>
                                    </div>
                                </div>
                                <div class="col-12 col-md-4 text-center">
                                    <div class="icon-footer">
                                        <img src="https://bizweb.dktcdn.net/100/328/362/themes/894751/assets/place_email.png?1676257083798" alt="">
                                    </div>
                                    <div class="content-center-footer">
                                        <p class="mb-1 mt-3">Email</p>
                                        <p class="desc-footer"><a class="a-text" href="#">contact@skylandindia.in</a>
                                        </p>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="text-center">
                        <div class="border-bottom mb-5 mt-4"></div>
                    </div>
                </div>
                <div class="bottom-footer">
                    <div class="row">
                        <div class="col-12 col-md-3">
                            <h4 class="title-item-bottom-footer">Company Information</h4>
                            <p class="desc-item-bottom-footer desc-1"><a class="a-text" href="/trang-chu">Home</a></p>
                            <p class="desc-item-bottom-footer"><a class="a-text" href="/gioi-thieu">About</a></p>
                            <p class="desc-item-bottom-footer"><a class="a-text" href="/san-pham">Real Estate Projects</a></p>
                            <p class="desc-item-bottom-footer"><a class="a-text" href="/tin-tuc">News</a></p>
                            <p class="desc-item-bottom-footer"><a class="a-text" href="/lien-he">Contact</a></p>
                        </div>
                        <div class="col-12 col-md-3">
                            <h4 class="title-item-bottom-footer">Operating Policies</h4>
                            <p class="desc-item-bottom-footer desc-1"><a class="a-text" href="/trang-chu">Home</a></p>
                            <p class="desc-item-bottom-footer"><a class="a-text" href="/gioi-thieu">About</a></p>
                            <p class="desc-item-bottom-footer"><a class="a-text" href="/san-pham">Real Estate Projects</a></p>
                            <p class="desc-item-bottom-footer"><a class="a-text" href="/tin-tuc">News</a></p>
                            <p class="desc-item-bottom-footer"><a class="a-text" href="/lien-he">Contact</a></p>
                        </div>
                        <div class="col-12 col-md-3">
                            <h4 class="title-item-bottom-footer">Customer Support</h4>
                            <p class="desc-item-bottom-footer desc-1"><a class="a-text" href="/trang-chu">Home</a></p>
                            <p class="desc-item-bottom-footer"><a class="a-text" href="/gioi-thieu">About</a></p>
                            <p class="desc-item-bottom-footer"><a class="a-text" href="/san-pham">Real Estate Projects</a></p>
                            <p class="desc-item-bottom-footer"><a class="a-text" href="/tin-tuc">News</a></p>
                            <p class="desc-item-bottom-footer"><a class="a-text" href="/lien-he">Contact</a></p>
                        </div>
                        <div class="col-12 col-md-3">
                            <h4 class="title-item-bottom-footer">Connect With Us</h4>
                            <p class="desc-item-bottom-footer desc-1"><a class="a-text" href="/trang-chu">Home</a></p>
                            <p class="desc-item-bottom-footer"><a class="a-text" href="/gioi-thieu">About</a></p>
                            <p class="desc-item-bottom-footer"><a class="a-text" href="/san-pham">Real Estate Projects</a></p>
                            <p class="desc-item-bottom-footer"><a class="a-text" href="/tin-tuc">News</a></p>
                            <p class="desc-item-bottom-footer"><a class="a-text" href="/lien-he">Contact</a></p>
                        </div>
                    </div>
                </div>
            </div>
            <div class="bottom-footer-2">
                <div class="text-center desc-bottom-footer-2">&copy; Copyright EstateCRM |
                    Powered by <a class="a-text group-name" href="#">EstateCRM</a></div>
            </div>
        </footer>
    </div>
</div>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.2/dist/umd/popper.min.js" integrity="sha384-IQsoLXl5PILFhosVNubq5LC7Qb9DXgDA9i+tQ8Zj3iwWAwPtgFTxbJ8NT4GN1R8p" crossorigin="anonymous"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.min.js" integrity="sha384-cVKIPhGWiC2Al4u+LWgxfKTRIcfu0JTxR+EQDz/bgldoEyl4H0zUF0QKbrJ0EcQF" crossorigin="anonymous"></script>
</body>

</html>