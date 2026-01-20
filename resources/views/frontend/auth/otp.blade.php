@extends('frontend.homepage_layouts.content')

@section('content')

    <!-- Custom Breadcrumb Ends here -->

    <!-- Underground Dining Chef Details Starts Here -->

    <section class="pt-3 pt-md-5 pb-3 pb-md-5 section-gapTop career_form_sec" id="career-formsec">
        <div class="container custom_container">
            <div class="box_wrapper">
                <div class="row">
                    <div class="col-lg-6 d-none d-lg-block">
                        <div class="login-image-area">
                            <img
                                src="{{asset('homepage')}}/assets/img/banner/banner1.png"
                                class="img-fluid">
                        </div>
                    </div>
                    <div class="col-lg-6 col-sm-12 col-12 py-md-3">
                        <div class="sec_head">
                            <div class="col-md-12">
                                <h2 class="has-title text-center">Enter the 4 digit OTP sent to your registered email address</h2>
                            </div>
                            <!-- <p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Vivamus ante justo, mattis et
                                molestie at</p> -->
                        </div>
                        <div class="row">

                            <form method="post" id="otp-form" class="digit-group">
                                @csrf
                                <div class="card p-2 mt-4 mb-4 text-center">
                                    @if(request()->has('token'))
                                        <!-- <input type="hidden" name="is_change_mobile_request" value="1"> -->
                                        <input type="hidden" name="token" value="{{request()->get('token')}}">
                                        <input type="hidden" name="email" value="{{request()->get('email')}}">
                                        <input type="hidden" name="signup" value="{{request()->get('signup')}}">
                                    @endif
                                    
                                    <div id="otp" class="inputs otp-box">
                                        <input class="text-center form-control rounded" type="text" id="digit-1"
                                               name="digit_1" data-next="digit-2" maxlength="1" autofocus/>
                                        <input class="text-center form-control rounded" type="text" id="digit-2"
                                               name="digit_2" data-next="digit-3" data-previous="digit-1"
                                               maxlength="1"/>
                                        <input class="text-center form-control rounded" type="text" id="digit-3"
                                               name="digit_3" data-next="digit-4" data-previous="digit-2"
                                               maxlength="1"/>
                                        <input class="text-center form-control rounded" type="text" id="digit-4"
                                               name="digit_4" data-previous="digit-3" maxlength="1"/>
                                    </div>
                                    <input type="hidden" value="{{route('verify-otp')}}" id="send_url"
                                           name="send_url">
                                    <input type="hidden" value="{{route('user_login')}}" id="redirect_url"
                                    >
                                    @if(Session::has('success'))
                                        <p class="alert alert-success mt-3 mb-0">{{ Session::get('success') }}</p>
                                    @endif
                                    <div class="mt-4">
                                        <button type="submit" class="btn btn-otp btn-custom validate">Validate</button>
                                    </div>
                                    <div class="mt-4 mb-2">
                                        @php
                                        $url = route('otp.resend',['email'=>  request()->get('email'),'token'=>request()->get('token')]);
                                        if(request()->get('signup')){
                                            $url = route('otp.resend',['signup'=>  request()->get('signup'),'token'=>request()->get('token')]);
                                        }
                                        @endphp
                                        <a id="resend-btn"
                                           href="{{$url}}">Click
                                            Here To Resend
                                            OTP</a>
                                        <a id="timer-link" href="javascript:void(0);">Didn't received OTP? Resend after
                                            <span id="timer"></span> </a>
                                    </div>
                                    @if(Session::has('user_id'))
                                        <!-- <div class="mt-4 mb-2">
                                            <a href="{{route('update-user-info')}}">change email / mobile number</a>
                                        </div> -->
                                    @endif
                                    @if(request()->has('email'))
                                        <span>{{session()->get('reset-pass-'. \App\Models\User::whereEmail(request()->get('email'))->first()->id)}}</span>
                                        @endif
                                </div>

                            </form>

                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div class="cancelmodal-4 modal fade" id="success-modal" data-bs-backdrop="static" data-bs-keyboard="false"
             tabindex="-1" aria-labelledby="staticBackdropLabel" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered">
                <div class="modal-content">
                    <div class="modal-body text-center p-0">
                        <h3>
                            @if(request()->has('token'))
                                Password Reset
                            @else
                                Profile Created
                            @endif
                        </h3>
                        <img src="{{asset('homepage/web_assets')}}/image/success.svg" class="img-fluid mt-4 mb-4"
                             width="150" alt="">
                        <p class=" mb-2">
                            @if(request()->has('token'))
                                Your password has been reset successfully.
                            @else
                                Your profile has been created successfully.
                            @endif
                        </p>
                        <div class="mt-4 text-center">
                            <a href="{{route('home')}}" class="btn-custom">Start using HoP</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

@endsection
@section("script")
    <script>

        document.addEventListener("DOMContentLoaded", function (event) {

            function OTPInput() {
                const inputs = document.querySelectorAll('#otp > *[id]');
                for (let i = 0; i < inputs.length; i++) {
                    inputs[i].addEventListener('keyup', function (event) {
                        if (event.key === "Backspace") {
                            inputs[i].value = '';
                            if (i !== 0) inputs[i - 1].focus();
                        } else {
                            if (i === inputs.length - 1 && inputs[i].value !== '') {
                                return true;
                            } else if (event.keyCode > 47 && event.keyCode < 58) {
                                inputs[i].value = event.key;
                                if (i !== inputs.length - 1) inputs[i + 1].focus();
                                event.preventDefault();
                            } else if (event.keyCode > 64 && event.keyCode < 91) {
                                inputs[i].value = String.fromCharCode(event.keyCode);
                                if (i !== inputs.length - 1) inputs[i + 1].focus();
                                event.preventDefault();
                            }
                        }
                    });
                }
            }

            OTPInput();

            $('.digit-group').find('input').each(function () {
                $(this).attr('maxlength', 1);
                $(this).on('keyup', function (e) {
                    var parent = $($(this).parent());

                    if (e.keyCode === 8 || e.keyCode === 37) {
                        var prev = parent.find('input#' + $(this).data('previous'));

                        if (prev.length) {
                            $(prev).select();
                        }
                    } else if ((e.keyCode >= 48 && e.keyCode <= 57) || (e.keyCode >= 65 && e.keyCode <= 90) || (e.keyCode >= 96 && e.keyCode <= 105) || e.keyCode === 39) {
                        var next = parent.find('input#' + $(this).data('next'));

                        if (next.length) {
                            $(next).select();
                        } else {
                            if (parent.data('autosubmit')) {
                                parent.submit();
                            }
                        }
                    }
                });
            });
        });
        let timerOn = true;
        const resendBtn = $('#resend-btn');
        const timerLink = $('#timer-link');
        resendBtn.fadeOut();

        function timer(remaining) {
            var m = Math.floor(remaining / 60);
            var s = remaining % 60;

            m = m < 10 ? '0' + m : m;
            s = s < 10 ? '0' + s : s;
            document.getElementById('timer').innerHTML = m + ':' + s;
            remaining -= 1;

            if (remaining >= 0 && timerOn) {
                setTimeout(function () {
                    timer(remaining);
                }, 1000);
                return;
            }

            if (!timerOn) {
                return;
            }
            timerLink.hide();
            resendBtn.fadeIn();
        }

        timer(61);
    </script>
@endsection
