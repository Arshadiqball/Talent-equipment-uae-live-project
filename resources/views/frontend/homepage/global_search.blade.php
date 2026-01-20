@extends('frontend.homepage_layouts.content')

@section('content')
<style>
    .splidunew-box .price-tag{
        
    }
</style>
    <section class="ptb--40 breadcrumb">
        <div class="container">
            <div class="row align-items-center">
                <div class="row align-items-center">
                    <div class="col-lg-6 col-md-6 col-12">
                        <h5 class="title text-center text-md-start page_heading">Search</h5>
                    </div>
                    <div class="col-lg-6 col-md-6 col-12">
                        <ul class="breadcrumb-list">
                            <li class="item"><a href="{{route('reservations')}}">Home</a></li>
                            <li class="separator"><i class="fa-solid fa-angle-right"></i></li>
                            <li class="item current page_heading">Search</li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>
    </section>
    <section class="pt-5 pb-5 section-gapTop">
        <div class="container">
            <div class="row">

                @forelse($data as $key => $row)

                 @if(isset($row->type) && $row->type == 'event')

                            @include('frontend.partials.globalsearch_dining')
                    @endif
                        @if(isset($row->type) && $row->type == 'chef')

                            @include('frontend.partials.globalsearch_chef')
                    @endif
                @empty
                    <div class="text-white text-center">
                        <img src="{{asset('homepage/web_assets')}}/image/logo/icon.png" class="img-fluid mb-4" width="120" alt="">
                        <h6>Sorry! Nothing matches your search...</h6>
                    </div>
                @endforelse


            </div>

        </div>
    </section>
    <!-- Share Modal -->
        <div class="share-modal-wrapper modal fade" id="shareModal" tabindex="-1" aria-hidden="true">
            <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"><i
                    class="fa-solid fa-xmark"></i>
            </button>
            <div class="modal-dialog modal-dialog-centered modal-dialog-scrollable">
                <div class="modal-content share-wrapper">
                    <div class="modal-header share-area">
                        <h5 class="modal-title">Share</h5>
                    </div>
                    <div class="modal-body">
                        <ul class="social-share-default">
                            <li>
                                <a href="#" id="share-on-facebook">
                                    <span class="icon"><i class="fa-brands fa-facebook-f"></i></span><span
                                        class="text">Facebook</span>
                                </a>
                            </li>
                            <li>
                                <a href="#" id="share-on-twitter">
                                    <span class="icon"><i class="fa-brands fa-twitter"></i></span><span
                                        class="text">Twitter</span>
                                </a>
                            </li>
                            <li>
                                <a href="#" id="share-on-linkedin">
                                    <span class="icon"><i class="fa-brands fa-linkedin-in"></i></span><span
                                        class="text">Linkedin</span>
                                </a>
                            </li>
                            <li>
                                <a href="#" id="share-on-whatsapp">
                                    <span class="icon"><i class="fa-brands fa-whatsapp"></i></span><span
                                        class="text">Whatsapp</span>
                                </a>
                            </li>
                            <li>
                                <a href="#" id="copy-link">
                                    <span class="icon"><i class="fa-regular fa-copy"></i></span><span
                                        class="text">Copy Link</span>
                                </a>
                            </li>
                        </ul>

                    </div>
                    <input type="url" name="copy_link" class="form-control" readonly id="copy_link">
                </div>
            </div>
        </div>
@endsection
@section("script")

    <script>
        

        function loadShareModal(id) {
            $('#copy_link').hide();
            var url = "{{route('user.share-on-social-media')}}";
            var data = {
                "_token": "{{ csrf_token() }}",
                "id": id,
                "type": "@if(isset($data['is_dining']) && $data['is_dining'] == true) dining @else chef @endif"
            };
            $.ajax({
                url: url,
                type: "POST",
                data: data,
                success: function (response) {
                    console.log(response);
                    if (response.status) {
                        $("#share-on-facebook").attr("href", response.urls.facebook);
                        $("#share-on-twitter").attr("href", response.urls.twitter);
                        $("#share-on-linkedin").attr("href", response.urls.linkedin);
                        $("#share-on-whatsapp").attr("href", response.urls.whatsapp);
                        $("#copy_link").val(response.urls.url);

                        $("#shareModal").modal("show");
                    }
                }
            });
        }


        $("#copy-link").click(function () {
            var copyText = document.getElementById("copy_link");
            $(copyText).show();
            copyText.select();
            // copyText.setSelectionRange(0, 99999)
            document.execCommand("copy");
            Swal.fire({
                position: 'top-end',
                icon: 'success',
                title: 'Link Copied to Clipboard',
                toast: true,
                showConfirmButton: false,
                timer: 1500
            })
        });

       
    </script>
   
@endsection

