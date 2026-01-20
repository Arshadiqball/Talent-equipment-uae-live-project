@extends('frontend.homepage_layouts.content') 
@section('content')
<!-- Start Page Title Area -->
<div class="page-title-area">
    <div class="container">
        <div class="page-title-content">
            <h1>Login & Register</h1>
            <ul>
                <li><a href="{{route('home')}}">Home</a></li>
                <li>Login & Register</li>
            </ul>
        </div>
    </div>
</div>
<!-- End Page Title Area -->

<!-- Start Profile Authentication Area -->
<div class="profile-authentication-area ptb-100">
    <div class="container">
        <div class="row">
            <div class="col-sm-6 col-lg-6 col-md-6">
                <div class="login-form">
                    <h2>Login</h2>
                    <form method="POST" class="form-login user-login">
                        @csrf
                        <div class="form-group">
                            <label>Username or email</label>
                            <input id="login_email" type="text" class="form-control @error('email') is-invalid @enderror" name="email" value="{{ old('email') }}" autocomplete="off" placeholder="Email Address" autofocus required />
                        </div>
                        <div class="form-group position-relative">
                            <label>Password</label>
                            <a href="javascript:Void(0);" onclick="myFunction()" id="eyeIcon" class="fa fa-fw fa-eye-slash" style="color: #212529 !important; position: absolute; background: transparent; border: 0; right: 10px; top: 50px; }"></a>
                            <input id="login_password" type="password" placeholder="Password" class="form-control @error('password') is-invalid @enderror" name="password" required autocomplete="off" />
                        </div>
                        <div class="row align-items-center">
                            <div class="col-lg-6 col-md-6 col-sm-6 col-6 remember-me-wrap">
                                <div class="form-check">
                                    <!-- <input type="checkbox" class="form-check-input mr-2" name="remember" value="1" id="remember-me" {{ old('remember') ? 'checked' : '' }}> -->
                                    <!-- <label class="form-check-label" for="remember-me">Remember me</label> -->
                                </div>
                            </div>
                            <div class="col-lg-6 col-md-6 col-sm-6 col-6 lost-your-password-wrap">
                                <a href="javascript:;" class="lost-your-password" data-bs-toggle="modal" data-bs-target="#forgotPasswordModal">Forgot Password?</a>
                            </div>
                            @if(Session::has('message'))
                            <div class="form-group col-12 mb-3 mb-lg-4">
                                <p class="alert alert-primary">{{ Session::get('message') }}</p>
                            </div>
                            @endif
                        </div>

                        <input type="hidden" value="website" id="device_type" name="device_type" />
                        <input type="hidden" value="website" id="fcm_token" name="fcm_token" />
                        <input type="hidden" value="{{ route('ajax.login') }}" id="login_send_url" name="send_url" />
                        <div class="form-group col-12 mb-3 mb-lg-4">
                            <button type="submit" class="default-btn mt-4 w-100 text-center submit-btn"><span>LOGIN</span></button>
                        </div>

                        <!-- <button type="submit">Log In</button> -->
                        <!-- <a class="default-btn mt-4 w-100 text-center" href="my-account.html"><span>Log In</span> </a> -->
                    </form>
                </div>
            </div>
            <div class="col-sm-6 col-lg-6 col-md-6">
                <div class="register-form">
                    <h2>Register</h2>
                    <form method="POST" class="form-login user-register">
                        @csrf
                        <input type="hidden" name="role" value="2" />
                        <div class="form-group">
                            <label>First name *</label>
                            <!-- <input type="text" class="form-control" placeholder="First name" /> -->
                            <input type="text" class="form-control" id="first_name" name="first_name" placeholder="First Name*" autocomplete="off" required />
                        </div>
                        <div class="form-group">
                            <label>Last name *</label>
                            <!-- <input type="text" class="form-control" placeholder="Last name" /> -->
                            <input type="text" class="form-control" id="last_name" name="last_name" placeholder="Last Name*" autocomplete="off" required />
                        </div>
                        <div class="form-group">
                            <label>Email</label>
                            <!-- <input type="email" class="form-control" placeholder="Email" /> -->
                            <input type="email" class="form-control registeremail" id="email" name="email" placeholder="Email Address*" autocomplete="off" required />
                        </div>

                        <div class="form-group">
                            <label>Phone</label>
                            <div class="row">
                                <div class="col-md-4">
                                    <select class="form-control select" name="dial_code" id="dial_code" required>
                                        @if($countries->count() > 0) @foreach($countries as $country)
                                        <option value="{{$country->dial_code}}">+{{$country->dial_code}} </option>
                                        @endforeach @else @endif
                                    </select>
                                </div>
                                <div class="col-md-8">
                                    <input type="text" maxlength="12" oninput="this.value=this.value.replace(/[^0-9]/g,'');" class="form-control" id="phone" name="phone" placeholder="Mobile Number*" autocomplete="off" required />
                                </div>
                            </div>
                        </div>
                        <div class="form-group">
                            <label>Password</label>
                            <div class="row position-relative">
                                <span
                                    class="input-group-text"
                                    onclick="password_show_hide();"
                                    style="width: fit-content; margin-left: 0; margin-bottom: -50px; z-index: 2; position: relative; background: transparent; border: 0; margin-left: auto; margin-right: 10px;"
                                >
                                    <i class="fas fa-eye-slash" id="show_eye"></i>
                                    <i class="fas fa-eye d-none" id="hide_eye"></i>
                                </span>
                                <input type="password" class="form-control" id="password" name="password" placeholder="Password*" autocomplete="off" required oninput="validate();" />
                                <div id="pwd-length-1" style="width: fit-content; position: absolute; right: 10px; color: #212529;"></div>
                                <div id="pwd_strength_wrap">
                                    <div id="passwordDescription">Password not entered</div>
                                    <div id="passwordStrength" class="strength0"></div>
                                    <div id="pswd_info">
                                        <strong>Strong Password Tips:</strong>
                                        <ul>
                                            <li class="invalid" id="length">At least 6 characters</li>
                                            <li class="invalid" id="pnum">At least one number</li>
                                            <li class="invalid" id="capital">At least one lowercase &amp; one uppercase letter</li>
                                            <li class="invalid" id="spchar">At least one special character</li>
                                        </ul>
                                    </div>
                                    <!-- END pwd_strength_wrap -->
                                </div>
                            </div>
                        </div>
                        <!-- <p class="description">The password should be at least eight characters long. To make it stronger, use upper and lower case letters, numbers, and symbols like ! " ? $ % ^ & )</p> -->
                        <div class="form-group">
                            <label>Confrim Password</label>
                            <div class="row position-relative">
                                <span
                                    class="input-group-text"
                                    onclick="cpassword_show_hide();"
                                    style="margin-top: 20px; width: fit-content; margin-left: 0; margin-bottom: -40px; z-index: 2; position: relative; background: transparent; border: 0; margin-left: auto; margin-right: 10px;"
                                >
                                    <i class="fas fa-eye-slash" id="show_eyes"></i>
                                    <i class="fas fa-eye d-none" id="hide_eyes"></i>
                                </span>
                                <input type="password" class="form-control" id="cpassword" name="conf_password" placeholder="Confirm Password*" autocomplete="off" oninput="validate();" />
                                <div id="pwd-length-2" style="width: fit-content; position: absolute; right: 10px; color: #212529;"></div>
                                <div id="message" class="cmessage"></div>
                            </div>
                        </div>

                        <input type="hidden" value="{{route('ajax.register')}}" id="send_url" name="send_url" />
                        <input type="hidden" value="{{route('otp')}}" id="redirect_url" />
                        <input type="hidden" value="website" name="device_type" />
                        <input type="hidden" value="website" name="fcm_token" />
                        <!-- <button type="submit">Register</button> -->
                        <button type="submit" class="default-btn mt-5 w-100 text-center submit-btn" id="submitBtn"><span>Register</span></button>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>
<!-- End Profile Authentication Area -->

<!-- Thank You Modal -->
<div class="modal fade" id="forgotPasswordModal" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">Forgot Password</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body text-center">
                
                <form id="forgot-password-form_">
                    @method("POST") @csrf
                    <div>
                        <input id="forgotemail" type="text" class="form-control" name="email" autocomplete="off" placeholder="Enter your email" autofocus required />
                    </div>
                    <input type="hidden" name="is_web" value="1" />
                    <input type="hidden" name="send_url" value="{{route('api.forgot_password')}}" />
                    <div class="otp-actions mt-4">
                        <button type="submit" class="btn btn-custom">Submit</button>
                        <button class="btn btn-secondary" data-bs-dismiss="modal" aria-label="Close">Cancel</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>
<!-- Underground Dining Chef Details Ends Here -->

@endsection 

@section("script")
<!-- <script>
        $(window).on('load', function () {
            $("#overlayer").delay(300).fadeOut(200);
        })
    </script> -->

<script type="text/javascript">
    function myFunction() {
        icon = document.getElementById("eyeIcon");
        var x = document.getElementById("login_password");
        if (x.type === "password") {
            x.type = "text";
            icon.classList.add("fa-eye");
        } else {
            x.type = "password";
            icon.classList.remove("fa-eye");
            icon.classList.add("fa-eye-slash");
        }
    }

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

    $("input#password").on("focus keyup", function () {});

    $("input#password").blur(function () {});

    $("input#password").blur(function () {});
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
    $("input#cpassword").on("focus keyup", function () {});

    $("input#cpassword").blur(function () {});

    $("input#cpassword").blur(function () {});

    let check = function () {
        if (document.getElementById("password").value == document.getElementById("cpassword").value) {
            document.getElementById("submitBtn").disabled = false;
            document.getElementById("submitBtn").style.background = "#A4CB39";
            document.getElementById("message").style.color = "green";
            document.getElementById("message").innerHTML = "Password Matched";
        } else {
            document.getElementById("submitBtn").disabled = true;
            document.getElementById("submitBtn").style.background = "grey";
            document.getElementById("message").style.color = "red";
            document.getElementById("message").innerHTML = "Password and Confirm Password is not matched";
        }
    };
    let validate = function () {
        console.log(document.getElementById("password").value);
        console.log(document.getElementById("cpassword").value);
        if (document.getElementById("password").value.length < 5) {
            document.getElementById("pwd-length-1").innerHTML = "Minimum 6 characters";
        } else {
            document.getElementById("pwd-length-1").innerHTML = "";
            check();
        }
        if (document.getElementById("cpassword").value.length < 5) {
            document.getElementById("pwd-length-2").innerHTML = "Minimum 6 characters";
        } else {
            document.getElementById("pwd-length-2").innerHTML = "";
            check();
        }
    };

    function password_show_hide() {
        var x = document.getElementById("password");
        var show_eye = document.getElementById("show_eye");
        var hide_eye = document.getElementById("hide_eye");
        hide_eye.classList.remove("d-none");
        if (x.type === "password") {
            x.type = "text";
            show_eye.style.display = "none";
            hide_eye.style.display = "block";
        } else {
            x.type = "password";
            show_eye.style.display = "block";
            hide_eye.style.display = "none";
        }
    }
</script>

<script>
    function cpassword_show_hide() {
        var x = document.getElementById("cpassword");
        var show_eye = document.getElementById("show_eyes");
        var hide_eye = document.getElementById("hide_eyes");
        hide_eye.classList.remove("d-none");
        if (x.type === "password") {
            x.type = "text";
            show_eye.style.display = "none";
            hide_eye.style.display = "block";
        } else {
            x.type = "password";
            show_eye.style.display = "block";
            hide_eye.style.display = "none";
        }
    }
</script>

@endsection
