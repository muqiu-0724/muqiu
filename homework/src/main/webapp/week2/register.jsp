<%--
  Created by IntelliJ IDEA.
  User: Debris
  Date: 2026/3/15
  Time: 22:36
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>New User Registration</title>
    <!-- 引入 jQuery（用于验证） -->
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <style>
        body { font-family: Arial, sans-serif; margin: 50px; }
        form { max-width: 400px; margin: auto; }
        input[type=text], input[type=password], input[type=email], input[type=date] {
            width: 100%; padding: 10px; margin: 8px 0; box-sizing: border-box;
        }
        input[type=submit] {
            background-color: #e67e22; color: white; padding: 12px 20px; border: none; cursor: pointer;
        }
        input[type=submit]:hover { background-color: #d35400; }
        .error { color: red; font-size: 12px; display: none; }
    </style>
</head>
<body>

<h2>New User Registration!</h2>

<form id="registerForm" action="registerServlet" method="post">
    <label for="username">Username</label>
    <input type="text" id="username" name="username" placeholder="Enter username">
    <div class="error" id="usernameError">Username is required!</div>

    <label for="password">Password</label>
    <input type="password" id="password" name="password" placeholder="Enter password">
    <div class="error" id="passwordError">Password must be at least 6 characters!</div>

    <label for="email">Email</label>
    <input type="email" id="email" name="email" placeholder="Enter email">
    <div class="error" id="emailError">Please enter a valid email!</div>

    <label>Gender</label><br>
    <input type="radio" id="male" name="gender" value="male" checked>
    <label for="male">Male</label>
    <input type="radio" id="female" name="gender" value="female">
    <label for="female">Female</label>
    <div class="error" id="genderError"></div>

    <label for="dob">Date of Birth (yyyy-mm-dd)</label>
    <input type="date" id="dob" name="dob">
    <div class="error" id="dobError">Date of birth is required!</div>

    <input type="submit" value="Register">
</form>

<script>
    $(document).ready(function() {
        $('#registerForm').on('submit', function(e) {
            let isValid = true;

            // 清空所有错误
            $('.error').hide();

            // 验证用户名
            if ($('#username').val().trim() === '') {
                $('#usernameError').show();
                isValid = false;
            }

            // 验证密码
            if ($('#password').val().length < 6) {
                $('#passwordError').show();
                isValid = false;
            }

            // 验证邮箱
            const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            if (!emailRegex.test($('#email').val())) {
                $('#emailError').show();
                isValid = false;
            }

            // 验证出生日期
            if ($('#dob').val() === '') {
                $('#dobError').show();
                isValid = false;
            }

            if (!isValid) {
                e.preventDefault(); // 阻止表单提交
            }
        });
    });
</script>

</body>
</html>
