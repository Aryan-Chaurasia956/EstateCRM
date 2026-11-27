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
    <title>Home</title>
</head>

<body>
<div class="page-wrapper">
    <div class="">
        <!-- SLIDESHOW -->
        <div class="container-fluid">
            <div class="p-0">
                <div id="carouselExampleCaptions" class="carousel slide" data-bs-ride="carousel">
                    <div class="carousel-indicators">
                        <button type="button" data-bs-target="#carouselExampleCaptions" data-bs-slide-to="0"
                                class="active" aria-current="true" aria-label="Slide 1"></button>
                        <button type="button" data-bs-target="#carouselExampleCaptions" data-bs-slide-to="1"
                                aria-label="Slide 2"></button>
                        <button type="button" data-bs-target="#carouselExampleCaptions" data-bs-slide-to="2"
                                aria-label="Slide 3"></button>
                    </div>
                    <div class="carousel-inner">
                        <div class="carousel-item active">
                            <div><img src="https://bizweb.dktcdn.net/100/328/362/themes/894751/assets/slider_1.png?1676257083798" alt="">
                            </div>
                            <div class="carousel-caption d-none d-md-block">
                            </div>
                        </div>
                        <div class="carousel-item">
                            <div class="img-slideshow"><img src="https://media.tapchitaichinh.vn/images/upload/hoangthuviet/04202019/bat-dong-san.jpg"
                                                            alt=""></div>
                            <div class="carousel-caption d-none d-md-block">
                                <!-- <h5>Cho thuê căn hộ chung cư Saigon Mia</h5>
                                <p>. Dự án cho thuê căn hộ chung cư Saigon Mia là dự án được sử dụng dành cho các
                                    khách hàng thành đạt với sở thích và mong muốn được sống trong môi trường có
                                    nguồn không khí trong lành</p> -->
                            </div>
                        </div>
                        <div class="carousel-item">
                            <img src="https://richnguyen.vn/wp-content/uploads/2020/08/buc-anh-bat-dong-san-dep-2.jpg" alt="...">
                            <div class="carousel-caption d-none d-md-block">
                                <!-- <h5>Dự án Chung cư Hòa Khánh Liên Chiểu Đà Nẵng</h5>
                                <p>Dự án xây dựng nhằm đáp ứng nhu cầu về nhà ở cho cán bộ, công nhân viên chức, các
                                    đối tượng chính sách xã hội có thu nhập thấp</p> -->
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <!-- SEARCH -->
        <div class="search">
            <div class="container">
                <form action="/san-pham" method="GET">
                <div class="row">
                    <div class="col-12 col-md-3">
                        <div class="search-item">
                            <p class="search-text">Property Name</p>
                            <input type="text" class="search-option" name="name" placeholder="Search by property name..."/>
                        </div>
                    </div>
                    <div class="col-12 col-md-3">
                        <div class="search-item">
                            <p class="search-text">Select City / District</p>
                            <select class="search-option" name="district" id="search-district">
                                <option value="">-- All Cities / Districts --</option>
                                <c:forEach var="item" items="${districts}">
                                    <option value="${item.key}">${item.value}</option>
                                </c:forEach>
                            </select>
                        </div>
                    </div>
                    <div class="col-12 col-md-3">
                        <div class="search-item">
                            <p class="search-text">Select Property Type</p>
                            <select class="search-option" name="typeCode" id="search-type">
                                <option value="">-- All Property Types --</option>
                                <c:forEach var="item" items="${types}">
                                    <option value="${item.key}">${item.value}</option>
                                </c:forEach>
                            </select>
                        </div>
                    </div>
                    <div class="col-12 col-md-3 ">
                        <div class="search-btn">
                            <button type="submit" class="search-btn-text">
                                <i class="fa-solid fa-magnifying-glass search-btn-icon"></i>
                                <span>Quick Search</span>
                            </button>
                        </div>
                    </div>
                </div>
                </form>
            </div>
        </div>
        <!-- CONTENT 1  -->
        <div class="content">
            <div class="content-title">
                <div class="title-cover">
                    <span id="title1">Featured Real Estate Projects</span>
                    <span id="title2">Curated properties across Mumbai, Delhi NCR, Bengaluru, Hyderabad, Pune, and other major Indian cities</span>
                </div>
            </div>
            <div class="content-product ">
                <div class="container">
                    <div class="content1 justify-content-center">
                        <div class="row">
                            <c:forEach var="building" items="${buildings}" begin="0" end="2" varStatus="st">
                                <div class="col-12 col-md-4 mb-3">
                                    <div class="product1 ${st.index == 1 ? 'hot' : 'vip'}">
                                        <div class="product${(st.index % 3) + 1}-image new"></div>

                                        <div class="product1-conntent">
                                            <div class="product1-conntent-header">
                                                <a href="/property-detail-${building.id}">${building.name}</a>
                                            </div>
                                            <span class="product1-conntent-title">Premium commercial and residential units available at ${building.name}, managed by ${not empty building.managerName ? building.managerName : 'SkyLand Advisory'}.</span>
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
                </div>
            </div>
        </div>
        <!-- CONTENT 2  -->
        <section class="section-why mt-5">
            <div class="container">
                <div class="row">
                    <div class="col-12 col-md-12">
                        <div class="title_module_main a-center text-center">
                            <h2 style="margin-bottom: 15px;"><span>Why Choose SkyLand Real Estate?</span>
                            </h2>
                            <p style="margin-bottom: 30px;">We provide the most complete and accurate
                                information on real estate projects nationwide, alongside fast and effective
                                advisory services.</p>
                        </div>
                    </div>
                    <div class="col-12 col-md-12">
                        <div class="wrap">
                            <div
                                    class="swiper_why swiper-container swiper-container-initialized swiper-container-horizontal swiper-container-multirow">
                                <div class="swiper-wrapper">
                                    <div class="item swiper-slide swiper-slide-active">
                                        <div class="row section-why">
                                            <div class="col-12 col-md-4">
                                                <div class="wrap-temp d-flex">
                                                    <div class="ico">
                                                        <img class="img-responsive lazyload loaded"
                                                             src="https://bizweb.dktcdn.net/100/328/362/themes/894751/assets/img_why1.png?1676257083798" data-src=""
                                                             alt="Best Quality" data-was-processed="true">
                                                    </div>
                                                    <div class="content_p ml-4">
                                                        <h4><a href="#" class="why-title a-text">Best Quality</a>
                                                        </h4>
                                                        <p class="why-desc">Researched, designed, and developed
                                                            with top-tier service standards.</p>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-12 col-md-4">
                                                <div class="wrap-temp d-flex">
                                                    <div class="ico">
                                                        <img class="img-responsive lazyload loaded"
                                                             src="https://bizweb.dktcdn.net/100/328/362/themes/894751/assets/img_why2.png?1676257083798" data-src="" alt=""
                                                             data-was-processed="true">
                                                    </div>
                                                    <div class="content_p ml-4">
                                                        <h4><a href="#" class="why-title a-text">Easy Information Search</a></h4>
                                                        <p class="why-desc">Effortlessly find the properties you
                                                            want organized by clear categories.</p>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-12 col-md-4">
                                                <div class="wrap-temp d-flex">
                                                    <div class="ico">
                                                        <img class="img-responsive lazyload loaded"
                                                             src="https://bizweb.dktcdn.net/100/328/362/themes/894751/assets/img_why3.png?1676257083798" data-src="" alt=""
                                                             data-was-processed="true">
                                                    </div>
                                                    <div class="content_p ml-4">
                                                        <h4><a href="#" class="why-title a-text">Direct Developer Connection</a>
                                                        </h4>
                                                        <p class="why-desc">Connect directly with developers
                                                            offering the best properties and services for your needs.</p>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="row">
                                        <div class="col-12 col-md-4">
                                            <div class="wrap-temp d-flex">
                                                <div class="ico">
                                                    <img class="img-responsive lazyload loaded"
                                                         src="https://bizweb.dktcdn.net/100/328/362/themes/894751/assets/img_why4.png?1676257083798" data-src=""
                                                         alt="Service Optimization" data-was-processed="true">
                                                </div>
                                                <div class="content_p ml-4">
                                                    <h4 class=""><a href="#" class="why-title a-text">Service Optimization</a></h4>
                                                    <p class="why-desc">Continuously refined workflows and
                                                        personalized support for every client.</p>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-12 col-md-4">
                                            <div class="wrap-temp d-flex">
                                                <div class="ico">
                                                    <img class="img-responsive lazyload loaded"
                                                         src="https://bizweb.dktcdn.net/100/328/362/themes/894751/assets/img_why5.png?1676257083798" data-src=""
                                                         alt="Customer Protection" data-was-processed="true">
                                                </div>
                                                <div class="content_p ml-4">
                                                    <h4><a href="#" class="why-title a-text">Customer Rights Guaranteed</a></h4>
                                                    <p>
                                                    <p class="why-desc">Dedicated customer care programs that
                                                        maximize value and peace of mind.</p>
                                                    </p>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-12 col-md-4">
                                            <div class="wrap-temp d-flex">
                                                <div class="ico">
                                                    <img class="img-responsive lazyload loaded"
                                                         src="https://bizweb.dktcdn.net/100/328/362/themes/894751/assets/img_why6.png?1676257083798" data-src=""
                                                         alt="Save Time and Cost" data-was-processed="true">
                                                </div>
                                                <div class="content_p ml-4">
                                                    <h4><a href="#" class="why-title a-text">Save Time &amp; Cost</a></h4>
                                                    <p class="why-desc">Fast and accurate pricing updates help
                                                        you save significantly more.</p>
                                                    </p>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>
        <!-- CONTENT 3 - NEW  -->
        <div class="content3">
            <div class="container">
                <div class="text-center">
                    <a class="content3-title" href="/san-pham">Latest Properties</a>
                </div>
                <div class="content3-product justify-content-center">
                    <div class="row">
                        <c:forEach var="building" items="${buildings}" begin="0" end="3" varStatus="st">
                            <div class="col-12 col-md-3 mb-3">
                                <div class="product2">
                                    <div class="product${(st.index % 3) + 1}-image"></div>
                                    <div class="product1-conntent">
                                        <div class="product1-conntent-header">
                                            <a href="/property-detail-${building.id}">${building.name}</a>
                                        </div>
                                        <span class="product1-conntent-title">Located at ${building.address}. Contact ${not empty building.managerName ? building.managerName : 'our team'} for viewing.</span>
                                        <ul class="product1-conntent-list">
                                            <li class="product1-conntent-item">
                                                <i class="fa-solid fa-location-dot"></i>
                                                <span>${building.address}</span>
                                            </li>
                                            <li class="product1-conntent-item">
                                                <i class="fa-solid fa-building"></i>
                                                <span>Floor Area: ${not empty building.floorArea ? building.floorArea : '-'} sq.ft</span>
                                            </li>
                                            <li class="product1-conntent-item">
                                                <i class="fa-solid fa-earth-asia"></i>
                                                <span>Units: ${not empty building.rentArea ? building.rentArea : '-'} sq.ft</span>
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
            </div>
        </div>
        <!-- CONTENT 4 - HOT -->
        <div class="content3">
            <div class="container">
                <div class="text-center">
                    <a class="content3-title" href="/san-pham">Most Viewed Properties</a>
                </div>
                <div class="content3-product justify-content-center">
                    <div class="row">
                        <c:forEach var="building" items="${buildings}" begin="2" end="5" varStatus="st">
                            <div class="col-12 col-md-3 mb-3">
                                <div class="product2">
                                    <div class="product${((st.index + 1) % 3) + 1}-image"></div>
                                    <div class="product1-conntent">
                                        <div class="product1-conntent-header">
                                            <a href="/property-detail-${building.id}">${building.name}</a>
                                        </div>
                                        <span class="product1-conntent-title">Located at ${building.address}. Contact ${not empty building.managerName ? building.managerName : 'our team'} for viewing.</span>
                                        <ul class="product1-conntent-list">
                                            <li class="product1-conntent-item">
                                                <i class="fa-solid fa-location-dot"></i>
                                                <span>${building.address}</span>
                                            </li>
                                            <li class="product1-conntent-item">
                                                <i class="fa-solid fa-building"></i>
                                                <span>Floor Area: ${not empty building.floorArea ? building.floorArea : '-'} sq.ft</span>
                                            </li>
                                            <li class="product1-conntent-item">
                                                <i class="fa-solid fa-earth-asia"></i>
                                                <span>Units: ${not empty building.rentArea ? building.rentArea : '-'} sq.ft</span>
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
            </div>
        </div>
        <!-- CONTENT 5 -->
        <section class="section-subscribe mt-5">
            <div class="container">
                <div class="row text-center">
                    <div class="title_module_main a-center">
                        <h2>Receive Free Property Updates</h2>
                        <p class="mt-15">Get over 1,000,000 monthly real estate listings and market
                            updates nationwide</p>
                    </div>
                </div>
                <div class="wrap-subscribe text-center">
                    <div class="row justify-content-center">
                        <div class="col-lg-8 col-md-8 col-sm-12 col-xs-12 col-lg-offset-2 col-md-offset-2">
                            <div class="module-get">
                                <div class="inner-get">
                                    <div class="form-inner">
                                        <form class="a-center"
                                              action="//dkt.us13.list-manage.com/subscribe/post?u=0bafe4be7e17843051883e746&amp;id=3bdd6e9e3b"
                                              method="post" id="mc-embedded-subscribe-form"
                                              name="mc-embedded-subscribe-form" target="_blank">
                                            <input type="email" value="" placeholder="Enter your email address..."
                                                   name="EMAIL" id="mail"
                                                   aria-label="general.newsletter_form.newsletter_email">
                                            <button class="button-subscribe button-45 subscribe" name="subscribe"
                                                    id="subscribe">SUBSCRIBE FREE</button>
                                        </form>
                                    </div>
                                </div>
                            </div>

                        </div>
                    </div>
                </div>
            </div>
        </section>
        <!-- CONTENT 6 - NEW  -->

        <!-- FOOTER  -->
        <div class="brand mt-5 border-top">
            <div class="container">
                <div class="row">
                    <div class="d-flex justify-content-evenly mt-4">
                        <div><img src="https://bizweb.dktcdn.net/100/328/362/themes/894751/assets/brand1.png?1676257083798" alt=""></div>
                        <div><img src="https://bizweb.dktcdn.net/100/328/362/themes/894751/assets/brand2.png?1676257083798" alt=""></div>
                        <div><img src="https://bizweb.dktcdn.net/100/328/362/themes/894751/assets/brand3.png?1676257083798" alt=""></div>
                        <div><img src="https://bizweb.dktcdn.net/100/328/362/themes/894751/assets/brand4.png?1676257083798" alt=""></div>
                        <div><img src="https://bizweb.dktcdn.net/100/328/362/themes/894751/assets/brand5.png?1676257083798" alt=""></div>
                        <div><img src="https://bizweb.dktcdn.net/100/328/362/themes/894751/assets/brand6.png?1676257083798" alt=""></div>
                    </div>
                </div>
            </div>
        </div>

        <footer class="footer">
            <div class="container-fluid">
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
                <div class="bottom-footer container">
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

<section class="vh-100 gradient-custom form-register">
    <div class="container">
        <div class="row d-flex justify-content-center align-items-center h-100">
            <div class="col-12 col-md-8 col-lg-6 col-xl-5">
                <div class="card text-white" style="border-radius: 1rem; background-color: #35bf76;">
                    <div class="card-body p-2 px-5 text-center">
                        <div class="md-5 md-4 mt-4 pb-2">
                            <h2 class="fw-bold mb-2 text-uppercase">Create an account</h2>
                            <p class="text-white-50 mb-2">Please enter your Information</p>

                            <div class="row">
                                <div class="col-md-6 mb-2">
                                    <div class="form-outline">
                                        <label class="form-label" for="form3Example1m">First name</label>
                                        <input type="text" id="form3Example1m"
                                               class="form-control form-control-lg" />
                                    </div>
                                </div>
                                <div class="col-md-6 mb-2">
                                    <div class="form-outline">
                                        <label class="form-label" for="form3Example1n">Last name</label>
                                        <input type="text" id="form3Example1n"
                                               class="form-control form-control-lg" />
                                    </div>
                                </div>
                            </div>

                            <div class="d-md-flex justify-content-start align-items-center mb-4 py-2">
                                <h6 class="mb-0 me-4">Gender: </h6>

                                <div class="form-check form-check-inline mb-0 me-4">
                                    <input class="form-check-input" type="radio" name="inlineRadioOptions"
                                           id="femaleGender" value="option1" />
                                    <label class="form-check-label" for="femaleGender">Female</label>
                                </div>

                                <div class="form-check form-check-inline mb-0 me-4">
                                    <input class="form-check-input" type="radio" name="inlineRadioOptions"
                                           id="maleGender" value="option2" />
                                    <label class="form-check-label" for="maleGender">Male</label>
                                </div>

                                <div class="form-check form-check-inline mb-0">
                                    <input class="form-check-input" type="radio" name="inlineRadioOptions"
                                           id="otherGender" value="option3" />
                                    <label class="form-check-label" for="otherGender">Other</label>
                                </div>
                            </div>

                            <div class="form-outline form-white mb-2">
                                <label class="form-label" for="typePasswordX">Username</label>
                                <input type="email" id="typePasswordX" class="form-control form-control-lg" />
                            </div>

                            <div class="form-outline form-white mb-2">
                                <label class="form-label" for="typeEmailX">Password</label>
                                <input type="email" id="typeEmailX" class="form-control form-control-lg" />
                            </div>

                            <div class="form-outline form-white mb-2">
                                <label class="form-label" for="typeEmailX">Repeat your password</label>
                                <input type="email" id="typeEmailX" class="form-control form-control-lg" />
                            </div>

                            <div class="form-check d-flex justify-content-center mb-2">
                                <input class="form-check-input me-2" type="checkbox" value=""
                                       id="form2Example3cg" />
                                <label class="form-check-label">
                                    I agree all statements in <a href="#!" class="text-body"><u
                                        style="color: white ;">Terms of
                                    service</u></a>
                                </label>
                            </div>


                            <button class="btn btn-outline-light btn-lg px-5" type="submit">Register</button>

                            <div class="d-flex justify-content-center text-center mt-2 pt-1">
                                <a href="#!" class="login-extension text-white"><i
                                        class="fab fa-facebook-f fa-lg"></i></a>
                                <a href="#!" class="login-extension text-white"><i
                                        class="fab fa-twitter fa-lg mx-4 px-2"></i></a>
                                <a href="#!" class="login-extension text-white"><i
                                        class="fab fa-google fa-lg"></i></a>
                            </div>

                            <p class="text-center text-muted mt-2 mb-0">Have already an account? <a href="#!"
                                                                                                    class="fw-bold text-body"><u style="color: white ;">Login here</u></a></p>

                            </form>

                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>


<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.2/dist/umd/popper.min.js" integrity="sha384-IQsoLXl5PILFhosVNubq5LC7Qb9DXgDA9i+tQ8Zj3iwWAwPtgFTxbJ8NT4GN1R8p" crossorigin="anonymous"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.min.js" integrity="sha384-cVKIPhGWiC2Al4u+LWgxfKTRIcfu0JTxR+EQDz/bgldoEyl4H0zUF0QKbrJ0EcQF" crossorigin="anonymous"></script>
</body>

</html>