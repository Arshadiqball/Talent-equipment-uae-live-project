@extends('frontend.homepage_layouts.content')

@section('content')

      <!-- Start Checkout Area -->
		<div class="checkout-area ptb-100">
            <div class="container">
                <div class="s-messgae">
                    <h2 class="title">Order Placed Successfully </h2>
                    <img src="{{asset('homepage')}}/assets/images/icon/success1525239.svg" alt="" class="img">
                    <p class="txt">Congratulations! You have successfully Booked Order. A confirmation mail has sent to your Email Address provided by you.</p>
                    <a href="{{route('home')}}" class="default-btn">
                        <span>Back to Home</span>
                    </a>
                </div>
            </div>
        </div>
		<!-- End Checkout Area -->
@endsection
@section("script")

<script type="text/javascript">
        
</script>

@endsection