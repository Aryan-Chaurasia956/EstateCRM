<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>
<%@include file="/common/taglib.jsp"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/css/bootstrap.min.css">
    <title>Contact</title>
</head>
<body>
<div class="page-wrapper">
    <!-- INTRO  -->
    <div class="intro text-center mb-5">
        <div class="title-page">Contact</div>
        <div class="row">
            <div class="col-xs-12 a-left">
                <ul class="desc-intro">
                    <li class="home">
                        <a href="/trang-chu"><span style="color:#fff">Home</span></a>
                        <span class="mx-1" style="color:#fff"> / </span>
                    </li>
                    <li class="intro-item"><span>Contact</span></li>
                </ul>
            </div>
        </div>
    </div>

    <!-- CONTENT  -->
    <div class="map">
        <div class="container">
            <div class="row">
                <div class="col-lg-12 col-md-12 col-sm-12 col-xs-12">
                    <div class="google-map margin-bottom-30">
                        <div class="maps_iframe">
                            <iframe style="width: 100%;"
                                    src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d224345.83923192776!2d77.06889754725782!3d28.52758200617607!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x390cfd5b347eb62d%3A0x52c2b7494e204dce!2sNew%20Delhi%2C%20Delhi!5e0!3m2!1sen!2sin!4v1700000000000!5m2!1sen!2sin"
                                    width="600" height="450" style="border:0;" allowfullscreen=""
                                    loading="lazy"></iframe>
                        </div>

                    </div>
                </div>
            </div>
        </div>
    </div>
    <div class="box-lienhe mt-5">
        <div class="container">
            <div class="row">
                <div class="col-12 col-md-6">
                    <h2 class="title-lienhe"><strong>SkyLand India Real Estate Pvt. Ltd.</strong></h2>
                    <div class="desc-lienhe">
                        <p>Founded on August 20, 2008 with passion and ambition to succeed in the Indian real estate sector.
                            Through a clear strategy and the right direction, SkyLand India has grown rapidly and achieved
                            remarkable milestones across major Indian cities.</p>
                        <ul class="margin-bottom-15 link" style="list-style-type: none;">
                            <li>
                                <span class="block_fonticon"><i class="fa fa-map-marker icon-lienhe"></i></span>
                                <span class="title-li"> Plot 46, Cyber Hub Road, DLF Phase 2, Gurugram, Haryana 122002</span>
                            </li>
                            <li>
                                <span class="block_fonticon"><i class="fa fa-mobile icon-lienhe"></i></span>
                                <span class="title-li">
                                        Hotline: <a style="color: #434a6e;" class="fone" href="">+91 98110 12345</a>

                                    </span>
                            </li>
                            <li>
                                <span class="block_fonticon"><i class="fa fa-envelope icon-lienhe"></i></span>
                                <span class="title-li">Email: <a style="color: #434a6e;"
                                                                 href="">contact@skylandindia.in</a></span>
                            </li>
                        </ul>
                    </div>
                </div>
                <div class="col-12 col-md-6">
                    <h2 class="title-lienhe"><strong>Contact Us</strong></h2>
                    <form id="formIn4">
                        <div class="row">
                            <div class="col">
                                <input type="text" name="fullName" class="form-control" placeholder="Full Name">
                            </div>
                            <div class="col">
                                <input type="email" name="email" class="form-control" placeholder="Email">
                            </div>
                        </div>
                        <input type="text" name="phone" class="form-control mt-3" placeholder="Phone Number">
                        <input type="text" name="demand" class="form-control mt-3" placeholder="Message">
                        <button type="button" class="btn btn-primary px-4 mt-3" id="btnSendIn4">
                            Send Message
                        </button>
                    </form>
                </div>
            </div>
        </div>
    </div>
    <!-- FOOTER  -->
    <footer class="footer">
        <div class="container">
            <div class="top-footer text-center mt-0">
                <div class="logo logo-footer pt-5">
                    <a href="/trang-chu"><img src="https://bizweb.dktcdn.net/100/328/362/themes/894751/assets/logo_footer.png?1676257083798" alt="logo-footer"></a>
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
                                    <img src="https://bizweb.dktcdn.net/100/328/362/themes/894751/assets/place_email.png?1676257083798g" alt="">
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
<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.2/dist/umd/popper.min.js" integrity="sha384-IQsoLXl5PILFhosVNubq5LC7Qb9DXgDA9i+tQ8Zj3iwWAwPtgFTxbJ8NT4GN1R8p" crossorigin="anonymous"></script>
<script src="https://code.jquery.com/jquery-3.7.1.min.js" integrity="sha256-/JqT3SQfawRcv/BIHPThkBvs0OEvtFFmqPF/lYI/Cxo=" crossorigin="anonymous"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.min.js" integrity="sha384-cVKIPhGWiC2Al4u+LWgxfKTRIcfu0JTxR+EQDz/bgldoEyl4H0zUF0QKbrJ0EcQF" crossorigin="anonymous"></script>
<script>
    $("#btnSendIn4").click((e) => {
       e.preventDefault();
        var data = {};
        var formData = $('#formIn4').serializeArray();
        $.each(formData, function (i, v) {
            data[v.name] = v.value;
        });



        $.ajax({
            url: '/api/contact',
            type: 'POST',
            contentType: 'application/json',
            data: JSON.stringify(data),
            success: function (response) {
                alert("Contact inquiry sent successfully!");
                $('#formIn4')[0].reset();
            },
            error: function (error) {
                alert("An error occurred, please try again!");
                console.log(error);
            }
        });
    });
</script>

</body>
</html>
