@extends('frontend.homepage_layouts.content')

@section('content')

 
        <!-- Start Page Title Area -->
        <div class="page-title-area">
            <div class="container">
                <div class="page-title-content">
                    <h1>Frequently Asked Questions</h1>
                    <ul>
                        <li><a href="{{route('home')}}">Home</a></li>
                        <li>FAQ</li>
                    </ul>
                </div>
            </div>
        </div>
        <!-- End Page Title Area -->

        <!-- Start FAQ Area -->
        <div class="faq-area ptb-100">
            <div class="container">
                <div class="faq-accordion accordion" id="faqAccordion">
                	@foreach($faqs as $row)
                    <div class="accordion-item">
                        <button class="accordion-button" type="button" data-bs-toggle="collapse" data-bs-target="#collapseOne_{{$row->id}}" aria-expanded="true" aria-controls="collapseOne_{{$row->id}}">
                            <span>Que:</span>  {{$row->title}}
                        </button>
                        <div id="collapseOne_{{$row->id}}" class="accordion-collapse collapse show" data-bs-parent="#faqAccordion">
                            <div class="accordion-body">
                                <span class="title">Ans:</span>
                                {{$row->description}}
                            </div>
                        </div>
                    </div>
                    @endforeach
                </div>
            </div>
        </div>
        <!-- End FAQ Area -->
 

@endsection
@section("script")

<script type="text/javascript">
        
</script>

@endsection