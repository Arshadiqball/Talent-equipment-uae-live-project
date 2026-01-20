@extends('web.layouts.content') 
@section('content')

    
    <!-- Register Or Login -->
	<section class="register-or-login">
		<div class="container">
    		<div class="row">
    			<div class="col-xl-6 col-lg-12 col-sm-12 wow fadeInLeft"  data-wow-delay="400ms">
    				<div class="login-form">
    					<div class="title-two"><h2>User Login</h2></div>
    					<form action="#" class="user-login" method="post" data-parsley-validate="true" >
    						@csrf
							<div class="form-group">
								<div class="title"><h3>Email address*</h3></div>
								<input type="email" name="email" placeholder="" value="{{ old('email') }}" autocomplete="off" placeholder="Email Address" autofocus required >
							</div>

							<div class="form-group">
								<div class="title"><h3>Password*</h3></div>
								<input type="password" name="password" placeholder="" class="@error('password') is-invalid @enderror" required autocomplete="off">
							</div>
							
							<!-- <div class="form-group two">
								<div class="main-checkbox">
									<input value="None" id="checkbox1" name="check" type="checkbox">
									<label for="checkbox1"></label>
								</div>
								<span class="text">Remember password</span>
							</div> -->
							<input type="hidden" value="website" id="device_type" name="device_type" />
	                        <input type="hidden" value="website" id="fcm_token" name="fcm_token" />
	                        <input type="hidden" value="{{ route('ajax.login') }}" id="login_send_url" name="send_url" />
							<div class="form-group">
								<button class="theme-btn btn-style-one submit-btn login_btn" type="submit" name="submit-form"><span class="btn-title">Login</span></button>
							</div>
							
							<div class="form-group forgot-pass">
								<a href="#!" class="btn btn-default" data-toggle="modal" data-target="#forgotpass">Forgot Password</a>
							</div>
						</form>
    				</div>
                    <!-- Button trigger modal -->
                    {{--<button type="button" class="btn btn-primary" data-toggle="modal" data-target="#otpModal">
                    OTP Modal
                    </button>
                    
                    <button type="button" class="btn btn-primary" data-toggle="modal" data-target="#alertModal">
                    Alert Modal
                    </button>--}}
    			</div>
    			<div class="col-xl-6 col-lg-12 col-sm-12 wow fadeInRight"  data-wow-delay="400ms">
    				<div class="register-form">
    					<div class="title-two"><h2>User Register</h2></div>
    					<form  method="POST" class="form-login user-register" data-parsley-validate="true" >
                            @csrf
    						<div class="form-group">
								<div class="title"><h3>First name</h3></div>
								<input type="text" id="first_name" name="first_name" placeholder="" required>
							</div>
    						<div class="form-group">
								<div class="title"><h3>Last name</h3></div>
								<input type="text" id="last_name" name="last_name" placeholder="" required>
							</div>
    					
							<div class="form-group">
								<div class="title"><h3>Email address*</h3></div>
								<input type="email" name="email" placeholder="" id="email" required>
							</div>
                            <div class="form-group">
                            <label>Phone</label>
                            <div class="row">
                                <div class="col-md-4">
                                    <select class="select" name="dial_code" id="dial_code" required>
                                        @if($countries->count() > 0) @foreach($countries as $country)
                                        <option value="{{$country->dial_code}}">+{{$country->dial_code}} </option>
                                        @endforeach @else @endif
                                    </select>
                                </div>
                                <div class="col-md-8">
                                    <input type="text" data-parsley-minlength="5" data-parsley-minlength-message="Mobile Number must be at least 5 numbers" oninput="this.value=this.value.replace(/[^0-9]/g,'');" class="" id="phone" name="phone" placeholder="Mobile Number*" autocomplete="off" required />
                                </div>
                            </div>
                        </div>

							<div class="form-group">
								<div class="title"><h3>Password*</h3></div>
								<div style="position:relative">
								    <input type="password" id="password" name="password" placeholder="" required>
								    <a href="#!" class="toggle-password fas fa-eye-slash ae-3 done" style="width: 20px; height: 20px; position: absolute; z-index:99; right: 10px; margin-top: 20px; color: #000; top: 0;"></a>
								</div>
							</div>

							<div class="form-group">
								<div class="title"><h3>Confrim Password*</h3></div>
								<div style="position:relative">
								    <input type="password" id="cpassword" name="conf_password" placeholder="" data-parsley-equalto="#password"  data-parsley-equalto-message="Passwords must be same" required>
								    <a href="#!" class="toggle-password2 fas fa-eye-slash ae-3 done" style="width: 20px; height: 20px; position: absolute; z-index:99; right: 10px; margin-top: 20px; color: #000; top: 0;"></a>
								</div>
								
								
							</div>
							
							<div class="form-group two custom_checkbox">
								<div class="main-checkbox-two">
									<input value="1" id="checkbox2" name="check" type="checkbox" required>
									<label for="checkbox2"></label>
								</div>
								<div class="text">Accept <span>terms</span> & <span>condition</span></div>
							</div>
								<input type="hidden" value="{{route('ajax.register')}}" id="send_url" name="send_url" />
                        		<input type="hidden" value="{{route('otp')}}" id="redirect_url" />
                        		<input type="hidden" value="website" name="device_type" />
                        		<input type="hidden" value="website" name="fcm_token" />
							<div class="form-group">
								<button class="theme-btn btn-style-one" type="submit" id="submitBtn" name="submit-form"><span class="btn-title">Register</span></button>
							</div>
						</form>
    				</div>
    			</div>
    		</div>
		</div>
	</section>
    <!-- End Register Or Login -->


@endSection
 @section("script")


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

  
</script>

<script>


    // $('.login_btn').on('click',function(e){
    // 	e.preventDefault();
    // 	alert('dddddddddd');
    // })
    // $('.user-login').on('submit',function(e) {
    // 	e.preventDefault();
    // 	alert('dddddddddd');
    // })
    
    
            $("body").on('click','.toggle-password',function(){
    $(this).toggleClass("fa-eye fa-eye-slash");

    var input = $("#password");

    if (input.attr("type") === "password") {
        input.attr("type", "text");
    } else {
        input.attr("type", "password");
    }
});



$("body").on('click','.toggle-password2',function(){
    $(this).toggleClass("fa-eye fa-eye-slash");

    var input = $("#cpassword");

    if (input.attr("type") === "password") {
        input.attr("type", "text");
    } else {
        input.attr("type", "password");
    }
});
</script>

@endsection