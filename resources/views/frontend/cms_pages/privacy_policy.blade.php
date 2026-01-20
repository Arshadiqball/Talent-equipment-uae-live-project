@extends('frontend.homepage_layouts.content')

@section('content')

         <!-- Start Page Title Area -->
        <div class="page-title-area">
            <div class="container">
                <div class="page-title-content">
                    <h1>Privacy Policy</h1>
                    <ul>
                        <li><a href="{{route('home')}}">Home</a></li>
                        <li>Privacy Policy</li>
                    </ul>
                </div>
            </div>
        </div>
        <!-- End Page Title Area -->

        <!-- Start Privacy Policy Area -->
        <div class="privacy-policy-area ptb-100">
            <div class="container">
                <div class="privacy-policy-content">
                     @if($page) {!! $page->desc_en !!} @endif
                </div>
            </div>
        </div>
        <!-- End Privacy Policy Area -->  

@endsection
@section("script")

<script type="text/javascript">
        
</script>

@endsection