<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/common/taglib.jsp"%>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>Đăng ký tài khoản</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
    body {
        background-color: #2b7a54;
        margin: 0;
        padding: 0;
    }

    .vh-100-custom {
        min-height: 100vh;
    }

    .form-label {
        font-weight: 500;
        margin-bottom: 0.25rem;
    }
</style>
</head>
<body>
   <section class="vh-100-custom d-flex justify-content-center align-items-center">
      <div class="container py-5">
         <div class="row d-flex justify-content-center align-items-center">
            <div class="col-12 col-md-8 col-lg-6 col-xl-5">

               <!-- Thông báo lỗi / thành công -->
               <c:if test="${param.error != null}">
                  <div class="alert alert-danger text-center">
                        Registration failed. Username or Email already exists.
                  </div>
               </c:if>

               <!-- Thẻ Card Đăng Ký -->
               <div class="card text-white shadow-lg" style="border-radius: 1rem; background-color: #35bf76;">
                  <div class="card-body p-5 text-center">

                     <div class="mb-md-4 mt-md-4 pb-3">
                        <h2 class="fw-bold mb-2 text-uppercase">Sign Up</h2>
                        <p class="text-white-50 mb-4">Please fill in the information to create an account!</p>

                        <form action="<c:url value='/sign-up'/>" id="formSignup" method="post">

                           <div class="form-outline form-white mb-4 text-start">
                              <label class="form-label" for="userName">Username</label>
                              <input type="text" class="form-control form-control-lg" id="userName" name="userName" placeholder="Tên đăng nhập" required>
                           </div>

                           <div class="form-outline form-white mb-4 text-start">
                              <label class="form-label" for="fullName">Full Name</label>
                              <input type="text" class="form-control form-control-lg" id="fullName" name="fullName" placeholder="Họ và tên" required>
                           </div>

                           <div class="form-outline form-white mb-4 text-start">
                              <label class="form-label" for="email">Email</label>
                              <input type="email" class="form-control form-control-lg" id="email" name="email" placeholder="Địa chỉ email" required>
                           </div>

                           <div class="form-outline form-white mb-4 text-start">
                              <label class="form-label" for="password">Password</label>
                              <input type="password" class="form-control form-control-lg" id="password" name="password" placeholder="Mật khẩu" required>
                           </div>

                           <button type="submit" class="btn btn-primary btn-lg px-5 mt-2">Đăng ký</button>
                        </form>
                     </div>

                     <!-- Điều hướng về Login -->
                     <div>
                        <p class="mb-0">Already have an account? <a href="<c:url value='/login'/>" class="text-white-50 fw-bold">Login</a></p>
                     </div>

                  </div>
               </div>
            </div>
         </div>
      </div>
   </section>
</body>
</html>