@extends('frontend.homepage_layouts.content')

@section('content')
<link rel="stylesheet" href="{{asset('homepage/web_assets')}}/css/my-account.css" />
<link rel="stylesheet" href="{{asset('homepage/web_assets')}}/css/body-white.css">
<link rel="stylesheet" href="{{asset('homepage/web_assets')}}/css/login-style.css">
<link rel="stylesheet" href="{{asset('homepage/web_assets')}}/plugins/select2/select2.min.css">
    <!-- Custom Breadcrumb Starts here -->
    <section class="ptb--40 breadcrumb">
        <div class="container">
            <div class="row align-items-center">
                <div class="row align-items-center">
                    <div class="col-lg-6 col-md-6 col-12">
                        <h5 class="title text-center text-md-start page_heading">Register</h5>
                    </div>
                    <div class="col-lg-6 col-md-6 col-12">
                        <ul class="breadcrumb-list">
                            <li class="item"><a href="{{route('reservations')}}">Home</a></li>
                            <li class="separator"><i class="fa-solid fa-angle-right"></i></li>
                            <li class="item current page_heading">Register</li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Custom Breadcrumb Ends here -->

    <!-- Underground Dining Chef Details Starts Here -->

    <style>
        @media(min-width:1500px){
            .user-register .cmessage{
                margin-top: 10px;
            }
        }
    </style>

    <section class="pt-3 pt-md-5 pb-3 pb-md-5 section-gapTop career_form_sec" id="career-formsec">
		<div class="container custom_container">
			<div class="box_wrapper">
				 <form method="POST" class="form-login user-register">
                    @csrf
                    <input type="hidden" name="user" value="user">
					<div class="row">
					    <div class="col-lg-6 d-none d-lg-block">
					        <div class="login-image-area">
        					    <img src="https://images.unsplash.com/photo-1600891964599-f61ba0e24092?ixlib=rb-4.0.3&ixid=MnwxMjA3fDB8MHxzZWFyY2h8Mnx8cmVzdGF1cmFudCUyMGZvb2R8ZW58MHx8MHx8&w=1000&q=80" class="img-fluid">
        					</div>
					    </div>
						<div class="col-lg-6 col-12 py-md-3">

        				<div class="sec_head">
        					<div class="col-md-12">
        						<h2 class="has-title">Sign Up
        						</h2>
        					</div>
        					<!-- <p>register and explore some of the most exclusive, intimate and extraordinary underground dining experiences around town!</p> -->
        				</div>
					   <div class="row">
    						<div class="form-group col-12 mb-3">
    							<input type="text" class="form-control" id="first_name" name="first_name" placeholder="First Name*" autocomplete="off"  required>
    						</div>
    						<div class="form-group col-12 mb-3">
    							<input type="text" class="form-control" id="last_name" name="last_name" placeholder="Last Name*" autocomplete="off" required>
    						</div>
    						<div class="form-group col-12 mb-3">
    							<input type="text" class="form-control" id="preferred_name" name="preferred_name" placeholder="Nickname" autocomplete="off" >
    						</div>
                            <div class="form-group col-12">
    							<input type="text" class="form-control registeremail" id="email" name="email" placeholder="Email Address*" autocomplete="off" required style="margin-bottom: 15px;">
    						</div>
    						<div class="form-group col-12 mb-4">
    					        <div class="row">
            						<div class="col-md-4">
            						    <div class="position-relative">
                							<select class="form-control select2" name="dial_code" id="dial_code" required>
                                                    @if($countries->count() > 0)
                                                    <!-- <option value="">-Select Dial Code-</option> -->
                                                    @foreach($countries as $country)
                                                        <option value="{{$country->dial_code}}">{{$country->dial_code}}
                                                            ({{$country->name}})
                                                        </option>
                                                    @endforeach
                                                    @else

                                                    @endif
                                			</select>
            							</div>
            						</div>
            						<div class="col-md-8">
        							    <input type="text" maxlength="12" oninput="this.value=this.value.replace(/[^0-9]/g,'');" class="form-control" id="phone_number" name="phone_number" placeholder="Mobile Number*" autocomplete="off"  required>
            						</div>
        						</div>
    						</div>
    						<div class="form-group col-12 mb-3 position-relative">
                            <span class="input-group-text" onclick="password_show_hide();" style="width: fit-content; margin-left: 0; margin-bottom: -40px; z-index: 2; position: relative; background: transparent; border: 0; margin-left: auto; margin-right: 10px;">
                                <i class="fas fa-eye-slash" id="show_eye"></i>
                                <i class="fas fa-eye d-none" id="hide_eye"></i>
                            </span>
    							<input type="password" class="form-control" id="password" name="password" placeholder="Password*" autocomplete="off" required  oninput="validate();">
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
                                        </div><!-- END pswd_info -->
                                </div><!-- END pwd_strength_wrap -->
    						</div>
    						<div class="form-group col-12 mb-3 mb-lg-4 position-relative">
                            <span class="input-group-text" onclick="cpassword_show_hide();" style="margin-top: 20px; width: fit-content; margin-left: 0; margin-bottom: -40px; z-index: 2; position: relative; background: transparent; border: 0; margin-left: auto; margin-right: 10px;">
                                <i class="fas fa-eye-slash" id="show_eyes"></i>
                                <i class="fas fa-eye d-none" id="hide_eyes"></i>
                            </span>
    							<input type="password" class="form-control" id="cpassword" name="cpassword" placeholder="Confirm Password*" autocomplete="off" oninput="validate();" >
                                <div id="pwd-length-2" style="width: fit-content; position: absolute; right: 10px; color: #212529;"></div>
                                    <div id="message" class="cmessage"></div>
    						</div>

    						<div class="form-group col-12 mb-3 mb-lg-4">
        						<div class="form-check">
                                  <input class="form-check-input" type="checkbox" name="terms_condition" id="terms_condition"
                                         oninvalid="this.setCustomValidity('Please accept Terms & Conditions')"
                                            oninput="this.setCustomValidity('')" required>

                                  <label class="form-check-label" for="terms_condition">
                                    I accept the <a href="{{route('customer_cms_page',\App\Article::TERMS_CONDITIONS)}}"
                                                    target="_blank"
                                                    class="link-signup">Terms & conditions</a> and
                                      <a href="{{route('customer_cms_page',\App\Article::PRIVACY_POLICY)}}"
                                         target="_blank" class="link-signup">Privacy Policy</a>
                                  </label>
                                </div>
                            </div>
                            <input type="hidden" value="{{route('ajax.register')}}" id="send_url" name="send_url">
                            <!-- <input type="hidden" value="0" id="is_registered_by_admin" name="is_registered_by_admin"> -->
                            <input type="hidden" value="{{route('otp')}}" id="redirect_url" >

    						<div class="form-group col-12 mb-3 mb-lg-4">
                                <button type="submit" class="btn btn-custom submit-btn" id="submitBtn"><span>Register</span></button>
    						</div>
    						<div class="form-group col-12 mb-3 mb-lg-4 d-flex justify-content-center">
        						<p class="txt">
    						        Already have an account?
                                    <a href="{{route('user_login')}}" class="link-signup">Login</a>
                                </p>
    						</div>

    						</div>
    					</div>
					</div>
				</form>

			</div>
		</div>
	</section>

    <!-- Underground Dining Chef Details Ends Here -->



@endsection
@section("script")
<script src="{{asset('homepage/web_assets')}}/plugins/select2/select2.min.js"></script>
<script>
    $(".select2").select2({
          allowClear: false
      });
</script>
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


let check = function() {
            if (document.getElementById('password').value == document.getElementById('cpassword').value) {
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
        let validate = function() {
            console.log(document.getElementById('password').value)
            console.log(document.getElementById('cpassword').value)
            if (document.getElementById('password').value.length < 5) {
                document.getElementById('pwd-length-1').innerHTML = 'Minimum 6 characters';
            } else {
                document.getElementById('pwd-length-1').innerHTML = '';
                check();
            }
            if (document.getElementById('cpassword').value.length < 5) {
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
