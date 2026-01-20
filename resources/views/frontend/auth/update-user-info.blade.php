@extends('frontend.homepage_layouts.content')

@section('content')
<link rel="stylesheet" href="{{asset('homepage/web_assets')}}/css/my-account.css" />
<link rel="stylesheet" href="{{asset('homepage/web_assets')}}/css/body-white.css">
<link rel="stylesheet" href="{{asset('homepage/web_assets')}}/css/login-style.css">
    <!-- Custom Breadcrumb Starts here -->
    <section class="ptb--40 breadcrumb">
        <div class="container">
            <div class="row align-items-center">
                <div class="row align-items-center">
                    <div class="col-lg-6 col-md-6 col-12">
                        <h5 class="title text-center text-md-start page_heading">Update Info</h5>
                    </div>
                    <div class="col-lg-6 col-md-6 col-12">
                        <ul class="breadcrumb-list">
                            <li class="item"><a href="{{route('reservations')}}">Home</a></li>
                            <li class="separator"><i class="fa-solid fa-angle-right"></i></li>
                            <li class="item current page_heading">Update Info</li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Custom Breadcrumb Ends here -->

    <!-- Underground Dining Chef Details Starts Here -->


    <section class="pt-3 pt-md-5 pb-3 pb-md-5 section-gapTop career_form_sec" id="career-formsec">
		<div class="container custom_container">
			<div class="box_wrapper">
				 <form method="POST" class="form-login user-register">
                    @csrf
                    <input type="hidden" name="user" value="user">
					<div class="row">
					    <div class="col-md-6">
					        <div class="login-image-area">
        					    <img src="https://images.unsplash.com/photo-1600891964599-f61ba0e24092?ixlib=rb-4.0.3&ixid=MnwxMjA3fDB8MHxzZWFyY2h8Mnx8cmVzdGF1cmFudCUyMGZvb2R8ZW58MHx8MHx8&w=1000&q=80" class="img-fluid">
        					</div>
					    </div>
						<div class="col-md-6 col-sm-12 col-12 py-md-3">

        				<div class="sec_head">
        					<div class="col-md-12">
        						<h2 class="has-title">Update and Continue
        						</h2>
        					</div>
        					<p>you can update your email before verifying your mobile number. Once you verified through
                                otp, your will not be able to change you email again.</p>
        				</div>
					   <div class="row">
    						<div class="form-group col-12 mb-3">
                                <input type="hidden" name="user_id" value="{{$user->id}}">
    							<input type="text" class="form-control" id="first_name" name="first_name"
                                       value="{{$user->first_name}}"
                                       placeholder="First Name*" autocomplete="off"  required>
    						</div>
    						<div class="form-group col-12 mb-3">
    							<input type="text" class="form-control" id="last_name" name="last_name"
                                       value="{{$user->last_name}}"
                                       placeholder="Last Name*" autocomplete="off" required>
    						</div>
    						<div class="form-group col-12 mb-3">
    							<input type="text" class="form-control" id="preferred_name"
                                       value="{{$user->preferred_name}}"
                                       name="preferred_name" placeholder="Nick Name" autocomplete="off" >
    						</div>
    						<div class="form-group col-12 mb-3 mb-lg-4">
    					        <div class="row">
            						<div class="col-4">
            						    <div class="position-relative">
                							<select class="form-control select2" name="dial_code" id="dial_code" required>
                                                    @if($countries->count() > 0)
                                                    <!-- <option value="">-Select Dial Code-</option> -->
                                                    @foreach($countries as $country)
                                                        <option
                                                            @if($user->dial_code == $country->dial_code)
                                                                selected
                                                            @endif
                                                            value="{{$country->dial_code}}">{{$country->dial_code}}
                                                            ({{$country->name}})
                                                        </option>
                                                    @endforeach
                                                    @else

                                                    @endif
                                			</select>
            							</div>
            						</div>
            						<div class="col-8">
        							    <input type="number" class="form-control" id="phone_number" name="phone_number"
                                               value="{{$user->mobile}}"
                                               placeholder="Mobile Number*" autocomplete="off"  required>
            						</div>
        						</div>
    						</div>
    						<div class="form-group col-12 mb-3 mb-lg-4">
    							<input type="text" class="form-control" id="email" name="email" value="{{$user->email}}"
                                       placeholder="Email*" autocomplete="off" required >
    						</div>
    					    <input type="hidden" value="{{route('ajax.register')}}" id="send_url" name="send_url">
                            <!-- <input type="hidden" value="0" id="is_registered_by_admin" name="is_registered_by_admin"> -->
                            <input type="hidden" value="{{route('otp')}}" id="redirect_url" >

    						<div class="form-group col-12 mb-3 mb-lg-4">
                                <button type="submit" class="btn btn-custom submit-btn" id="submitBtn"><span>Update</span></button>
    						</div>
    						<div class="form-group col-12 mb-3 mb-lg-4 d-flex justify-content-center">
        						<p class="txt">
                                    <a href="{{route('otp')}}" class="link-signup">Back</a>
                                </p>
    						</div>

    						</div>
    					</div>
					</div>
				</form>

			</div>
		</div>
	</section>
@endsection
