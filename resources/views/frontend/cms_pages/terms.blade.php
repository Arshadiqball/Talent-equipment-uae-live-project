@extends('frontend.homepage_layouts.content')

@section('content')

         <!-- Start Page Title Area -->
        <div class="page-title-area">
            <div class="container">
                <div class="page-title-content">
                    <h1>Terms & Conditions</h1>
                    <ul>
                        <li><a href="{{route('home')}}">Home</a></li>
                        <li>Terms & Conditions</li>
                    </ul>
                </div>
            </div>
        </div>
        <!-- End Page Title Area -->

        <!-- Start Terms & Conditions Area -->
        <div class="terms-conditions-area ptb-100">
            <div class="container">
                <div class="terms-conditions-content">
                     @if($page) {!! $page->desc_en !!} @endif
                </div>
            </div>
        </div>
        <!-- End Terms & Conditions Area -->

@endsection
@section("script")

<script type="text/javascript">
        
</script>

@endsection