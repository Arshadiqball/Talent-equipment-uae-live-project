<link rel="stylesheet" href="{{asset('homepage/web_assets')}}/css/login-style.css">
<div class="user-dashboard-content">
    <h3 class="text-center text-lg-start d-none">Password Change</h3>
    <!-- <div class="mt-4 mb-2 form-wrapper-my-account"> -->
    <div class="mb-2 form-wrapper-my-account">
        <form id="change-password-form">
            @csrf
            <div class="row">
                <input type="hidden" name="send_url" value="{{route('user.post-change-password')}}">
                <div class="col-lg-6 mb-4">
                    <div class="form-group">
                        <label for="" class="form-label">Current Password</label>
                        <input name="current_password" id="current_password" type="password"
                               placeholder="Enter Old Password"/>
                    </div>
                </div>
                <div class="col-lg-6 mb-4">
                    <div class="form-group">
                        <label for="" class="form-label">New Password</label>
                        <span class="input-group-text" onclick="password_show_hide();"
                              style="width: fit-content; margin-left: 0; margin-bottom: -30px; z-index: 2;
                              position: relative; background: transparent; border: 0; margin-left: auto; margin-right: 10px;">
                                <i class="fas fa-eye d-none" id="show_eye"></i>
                                <i class="fas fa-eye-slash" id="hide_eye"></i>
                            </span>
                        <input name="new_password" id="password" type="password" placeholder="Enter New Password"  autocomplete="off" required  oninput="validate();"/>
                        <div id="pwd_strength_wrap">
                            <div id="passwordDescription">Password not entered</div>
                            <div id="passwordStrength" class="strength0"></div>
                            <div id="pswd_info">
                                <strong>Strong Password Tips:</strong>
                                <ul>
                                    <li class="invalid" id="length">At least 6 characters</li>
                                    <li class="invalid" id="pnum">At least one number</li>
                                    <li class="invalid" id="capital">At least one lowercase &amp; one uppercase letter
                                    </li>
                                    <li class="invalid" id="spchar">At least one special character</li>
                                </ul>
                            </div><!-- END pswd_info -->
                        </div>
                    </div>
                </div>
                <div class="col-lg-6 mb-4">
                    <div class="form-group">
                        <label for="" class="form-label">Confirm New Password</label>
                        <span class="input-group-text" onclick="cpassword_show_hide();" style="margin-top: 10px; width: fit-content; margin-left: 0; margin-bottom: -30px; z-index: 2; position: relative; background: transparent; border: 0; margin-left: auto; margin-right: 10px;">
                                <i class="fas fa-eye d-none" id="show_eyes"></i>
                                <i class="fas fa-eye-slash" id="hide_eyes"></i>
                            </span>
                        <input name="confirm_password" id="password_confirmation" type="password"
                               placeholder="Confirm New Password" autocomplete="off" required  oninput="validate();"/>
                        <div id="message"></div>
                    </div>
                </div>
                <div class="col-lg-12 mb-4 text-lg-start text-center">
                    <div class="form-group">
                        <button type="submit" id="submitBtn" class="btn-custom">Save Password</button>
                    </div>
                </div>
            </div>
        </form>
    </div>
</div>
@section('script')
    <script>
        let state = false;
        let password = document.getElementById("password");
        let passwordStrength = document.getElementById("password-strength");
        let lowUpperCase = document.querySelector(".low-upper-case i");
        let number = document.querySelector(".one-number i");
        let specialChar = document.querySelector(".one-special-char i");
        let eightChar = document.querySelector(".eight-character i");

        password.addEventListener("keyup", function () {
            let pass = document.getElementById("password").value;
            // checkStrength(pass);
        });

        $("input#password").on("focus keyup", function () {
        });

        $("input#password").blur(function () {
        });

        $("input#password").blur(function () {
        });
        $("input#password").on("focus keyup", function () {
            var score = 0;
            var a = $(this).val();
            var desc = new Array();

            // strength desc
            desc[0] = "Too short";
            desc[1] = "Weak";
            desc[2] = "Good";
            desc[3] = "Strong";
            desc[4] = "Best";

            $("#pwd_strength_wrap").fadeIn(400);

            // password length
            if (a.length >= 6) {
                $("#length").removeClass("invalid").addClass("valid");
                score++;
            } else {
                $("#length").removeClass("valid").addClass("invalid");
            }

            // at least 1 digit in password
            if (a.match(/\d/)) {
                $("#pnum").removeClass("invalid").addClass("valid");
                score++;
            } else {
                $("#pnum").removeClass("valid").addClass("invalid");
            }

            // at least 1 capital & lower letter in password
            if (a.match(/[A-Z]/) && a.match(/[a-z]/)) {
                $("#capital").removeClass("invalid").addClass("valid");
                score++;
            } else {
                $("#capital").removeClass("valid").addClass("invalid");
            }

            // at least 1 special character in password {
            if (a.match(/.[!,@,#,$,%,^,&,*,?,_,~,-,(,)]/)) {
                $("#spchar").removeClass("invalid").addClass("valid");
                score++;
            } else {
                $("#spchar").removeClass("valid").addClass("invalid");
            }

            if (a.length > 0) {
                //show strength text
                $("#passwordDescription").text(desc[score]);
                // show indicator
                $("#passwordStrength")
                    .removeClass()
                    .addClass("strength" + score);
            } else {
                $("#passwordDescription").text("Password not entered");
                $("#passwordStrength")
                    .removeClass()
                    .addClass("strength" + score);
            }
        });

        $("input#password").blur(function () {
            $("#pwd_strength_wrap").fadeOut(400);
        });
        $("input#password_confirmation").on("focus keyup", function () {
        });

        $("input#password_confirmation").blur(function () {
        });

        $("input#password_confirmation").blur(function () {
        });


        let check = function () {
            if (document.getElementById('password').value == document.getElementById('password_confirmation').value) {
                document.getElementById("submitBtn").disabled = false;
                document.getElementById("submitBtn").style.background = 'blue';
                document.getElementById('message').style.color = 'green';
                document.getElementById('message').innerHTML = 'Password Matched';
            } else {
                document.getElementById("submitBtn").disabled = true;
                document.getElementById("submitBtn").style.background = 'grey';
                document.getElementById('message').style.color = 'red';
                document.getElementById('message').innerHTML ='Password and Confirm Password is not matched';
            }
        }
        let validate = function () {
            console.log(document.getElementById('password').value)
            console.log(document.getElementById('password_confirmation').value)
            if (document.getElementById('password').value.length < 5) {
                document.getElementById('pwd-length-1').innerHTML = 'Minimum 6 characters';
            } else {
                document.getElementById('pwd-length-1').innerHTML = '';
                check();
            }
            if (document.getElementById('password_confirmation').value.length < 5) {
                document.getElementById('pwd-length-2').innerHTML = 'Minimum 6 characters';
            } else {
                document.getElementById('pwd-length-2').innerHTML = '';
                check();
            }
        }

        function password_show_hide() {
            var x = document.getElementById("password");
            var show_eye = document.getElementById("show_eye");
            var hide_eye = document.getElementById("hide_eye");
            show_eye.classList.remove("d-none");
            if (x.type === "text") {
                x.type = "password";
                show_eye.style.display = "none";
                hide_eye.style.display = "block";
            } else {
                x.type = "text";
                show_eye.style.display = "block";
                hide_eye.style.display = "none";
            }
        }

        function cpassword_show_hide() {
            var x = document.getElementById("password_confirmation");
            var show_eye = document.getElementById("show_eyes");
            var hide_eye = document.getElementById("hide_eyes");
            show_eye.classList.remove("d-none");
            if (x.type === "text") {
                x.type = "password";
                show_eye.style.display = "none";
                hide_eye.style.display = "block";
            } else {
                x.type = "text";
                show_eye.style.display = "block";
                hide_eye.style.display = "none";
            }
        }
    </script>
@endsection
