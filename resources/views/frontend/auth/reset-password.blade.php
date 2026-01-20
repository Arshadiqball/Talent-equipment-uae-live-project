@extends('frontend.homepage_layouts.content')

@section('content')


    <!-- Custom Breadcrumb Ends here -->

    <!-- Underground Dining Chef Details Starts Here -->

    <section class="pt-3 pt-md-5 pb-3 pb-md-5 section-gapTop career_form_sec" id="career-formsec">
        <div class="container custom_container">
            <div class="box_wrapper">
                <!-- <form method="post" action="" enctype="multipart/form-data"> -->
                <form id="reset-password-form" method="POST" class="">
                    @csrf
                    @method("PUT")
                    <input id="" type="hidden" class="form-control" name="token" value="{{$request->token}}">
                    <input id="" type="hidden" class="form-control" name="type" value="{{Request::get('type')}}">
                    <div class="row">
                        <div class="col-md-6">
                            <div class="login-image-area">
                               
                            </div>
                        </div>
                        <div class="col-md-6 col-sm-12 col-12 py-md-3">
                            <div class="sec_head">
                                <div class="col-md-12">
                                    <h2 class="has-title">{{Request::has('type') ? 'Set' : 'Reset'}} Password</h2>
                                </div>
                                <!-- <p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Vivamus ante justo, mattis
                                    et molestie at</p> -->
                            </div>
                            <div class="row">
                                <div class="form-box">
                                </div>

                                <div class="form-group col-12 mb-3 mb-lg-4 position-relative">
                                    <!-- <input type="password" class="form-control" id="contact_numberc" name="numberc" placeholder="password*" autocomplete="off" required=""> -->
                                    <a href="javascript:Void(0);" onclick="myFunction()" id="eyeIcon" class="fa fa-fw fa-eye-slash" style="padding: 13px 6px 12px 9px; position: absolute; right: 5%; top: 5px; color: #486a85;"></a>
                                    <input id="password" type="password" placeholder="Enter password"
                                           class="form-control @error('password') is-invalid @enderror" name="password"
                                           required autocomplete="off">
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
                                    <!-- <input type="password" class="form-control" id="contact_numberc" name="numberc" placeholder="password*" autocomplete="off" required=""> -->
                                    <a href="javascript:Void(0);" onclick="myFunctions()" id="eyesIcon" class="fa fa-fw fa-eye-slash" style="padding: 13px 6px 12px 9px; position: absolute; right: 5%; top: 5px; color: #486a85;"></a>
                                    <input id="confirm_password" type="password" placeholder="Confirm password"
                                           class="form-control @error('password') is-invalid @enderror"
                                           name="confirm_password"
                                           required autocomplete="off">
                                </div>
                                <input type="hidden" value="{{ route('reset_password')}}" id="send_url" name="send_url">
                                <div class="form-group col-12  ">
                                    @if(Session::has('message'))
                                        <p class="alert alert-primary mb-3 mb-lg-4">{{ Session::get('message') }}</p>
                                    @endif
                                </div>
                                <div class="form-group col-12 mb-3 mb-lg-4">
                                    <button type="submit" class="btn btn-custom submit-btn"><span>{{Request::has('type') ? 'Set' : 'Save'}} Password</span>
                                    </button>
                                </div>

                            </div>
                        </div>
                    </div>
                </form>
            </div>
        </div>
    </section>
    <!-- Thank You Modal -->
    <div class="modal fade" id="forgotPasswordModal" tabindex="-1" aria-labelledby="exampleModalLabel"
         aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">
                <div class="modal-body text-center">
                    <h5 class="modal-title">Forgot Password</h5>
                    <form id="forgot-password-form">
                        @method("POST")
                        @csrf
                        <div>
                            <input id="forgotemail" type="text" class="form-control" name="email" autocomplete="off"
                                   placeholder="Enter your email" autofocus required>
                               </div>
                </div>
                <input type="hidden" name="send_url" value="#">
                <div class="otp-actions">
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

    </script>

    <script>
        function myFunction() {
            icon =  document.getElementById('eyeIcon');
        var x = document.getElementById("password");
        if (x.type === "password") {
            x.type = "text";
            icon.classList.add("fa-eye");
        } else {
            x.type = "password";
            icon.classList.remove("fa-eye");
            icon.classList.add("fa-eye-slash");
        }
        }
    </script>

    <script>
        function myFunctions() {
            icons =  document.getElementById('eyesIcon');
        var y = document.getElementById("confirm_password");
        if (y.type === "password") {
            y.type = "text";
            icons.classList.add("fa-eye");
        } else {
            y.type = "password";
            icons.classList.remove("fa-eye");
            icons.classList.add("fa-eye-slash");
        }
        }
    </script>
@endsection
