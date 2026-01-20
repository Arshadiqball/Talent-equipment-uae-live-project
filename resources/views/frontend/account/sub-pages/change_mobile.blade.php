<h2>Change Mobile</h2>
<div class="form-my-account">
    <input type="hidden" value="1" id="change_mobile" name="change_mobile">
    <form method="POST" class="form-profile" id="profile_form">
        @csrf
        <input type="hidden" value="{{ route('user.my_profile_update') }}" id="send_url" name="send_url">
        <input type="hidden" value="{{$user->id}}" id="id" name="id">
        <div class="form-group">
            <label>Phone</label>
            <div class="row">
                <div class="col-md-4">
                    <select class="form-control select" name="dial_code" id="dial_code" required>
                        @if($countries->count() > 0) 
                            @foreach($countries as $country)
                            <option value="{{$country->dial_code}}" {{$user->dial_code == $country->dial_code ? 'selected' : ''}}>+{{$country->dial_code}} </option>
                            @endforeach 
                        @else 
                        @endif
                    </select>
                </div>
                <div class="col-md-8">
                    <input type="text" maxlength="12" oninput="this.value=this.value.replace(/[^0-9]/g,'');" class="form-control" id="phone" value="{{$user->phone}}" name="phone" placeholder="Mobile Number*" autocomplete="off" required />
                </div>
            </div>
        </div>
        <!-- <div class="form-group">
            <label>Email</label>
            <input type="email" class="form-control" placeholder="Email">
        </div> -->
        <button type="submit">Update</button>
    </form>
    <div class="col-lg-12 col-sm-12 col-12 py-md-3 otp_change_div d-none">
        <div class="sec_head">
            <div class="col-md-12">
                <h2 class="has-title text-center">Enter the 4 digit OTP sent to your registered email address</h2>
            </div>
            <!-- <p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Vivamus ante justo, mattis et
                molestie at</p> -->
        </div>
        <div class="row">

            <form method="post" id="otp_change_form" class="digit-group">
                @csrf
                <input type="hidden" value="{{ route('user.change_mobile_update') }}" id="send_url" name="send_url">
                <input type="hidden" value="{{$user->id}}" id="id" name="id">

                <div class="card p-2 mt-4 mb-4 text-center">
                    
                    <div id="otp" class="inputs otp-box">
                        <input class="text-center form-control rounded" type="text" id="digit-1"
                               name="digit_1" data-next="digit-2" maxlength="1"/>
                        <input class="text-center form-control rounded" type="text" id="digit-2"
                               name="digit_2" data-next="digit-3" data-previous="digit-1"
                               maxlength="1"/>
                        <input class="text-center form-control rounded" type="text" id="digit-3"
                               name="digit_3" data-next="digit-4" data-previous="digit-2"
                               maxlength="1"/>
                        <input class="text-center form-control rounded" type="text" id="digit-4"
                               name="digit_4" data-previous="digit-3" maxlength="1"/>
                    </div>
                    <!-- <p class="alert alert-success mt-3 mb-0 resend_message" ></p> -->
                    <div class="mt-3">
                        <button type="submit" class="btn btn-otp btn-custom validate mx-auto">Validate</button>
                    </div>
                    <div class="mt-0 mb-2">
                        <!-- <button type="submit" class="btn btn-otp btn-custom mx-auto" form="profile_form" style="width: fit-content !important;">Click Here To Resend OTP</button> -->
                        <button type="submit" class="mx-auto" form="profile_form" style="width: fit-content !important; background: transparent; color: var(--primaryColor);">Click Here To Resend OTP</button>
                    </div>
                    
                    
                </div>

            </form>

        </div>
    </div>

</div>
@section('script')
<script type="text/javascript">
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
</script>
@endsection
