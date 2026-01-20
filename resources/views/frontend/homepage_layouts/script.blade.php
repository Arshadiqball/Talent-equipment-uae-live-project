<!-- End Footer Area -->

        <div class="go-top"><i class="bx bx-upvote"></i></div>

        <!-- Start QuickView Modal -->
        {{--<div class="modal fade productsQuickView" id="productsQuickView" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered">
                <div class="modal-content">
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    <div class="modal-body">
                        <div class="row align-items-center">
                            <div class="col-lg-6 col-md-6">
                                <div class="image">
                                    <img src="{{asset('homepage')}}/assets/img/products/products1.jpg" alt="image" />
                                </div>
                            </div>
                            <div class="col-lg-6 col-md-6">
                                <div class="content">
                                    <h3><a href="{{url('products-details')}}">Pet Brash</a></h3>
                                    <div class="price">
                                        <span class="new-price">{{config('global.default_currency_code')}} 150.00</span>
                                        <span class="old-price">{{config('global.default_currency_code')}} 200.00</span>
                                    </div>
                                    <div class="rating">
                                        <i class="bx bxs-star"></i>
                                        <i class="bx bxs-star"></i>
                                        <i class="bx bxs-star"></i>
                                        <i class="bx bxs-star"></i>
                                        <i class="bx bxs-star"></i>
                                    </div>
                                    <p>Nemo malesuada animi consectetur, cras consectetuer laborum tenetur, cum, lacus nemo imperdiet facilisis aute metus lorem.</p>
                                    <div class="atrr-select select-box-checked">
                                        <span>Select Size:</span>
                                        <div class="values">
                                            <label class="select-radio">
                                                <input type="radio" checked="checked" name="radio" />
                                                <span class="txt">Small</span>
                                                <span class="checkmark"></span>
                                            </label>
                                            <label class="select-radio">
                                                <input type="radio" name="radio" />
                                                <span class="txt">Medium</span>
                                                <span class="checkmark"></span>
                                            </label>
                                            <label class="select-radio">
                                                <input type="radio" name="radio" />
                                                <span class="txt">Large</span>
                                                <span class="checkmark"></span>
                                            </label>
                                        </div>
                                    </div>
                                    <div class="products-add-to-cart">
                                        <div class="input-counter">
                                            <span class="minus-btn"><i class="bx bx-minus"></i></span>
                                            <input type="text" value="1" />
                                            <span class="plus-btn"><i class="bx bx-plus"></i></span>
                                        </div>
                                        <button type="submit" class="default-btn"><span>Add to Cart</span></button>
                                    </div>
                                    <a href="{{url('wishlist')}}" class="add-to-wishlist"><i class="bx bx-heart"></i> Add to wishlist</a>
                                    <ul class="products-info">
                                        <li><span>SKU:</span> 007</li>
                                        <!-- <li><span>Categories:</span> <a href="shop-grid.html">Brash</a></li>
                                        <li><span>Availability:</span> In stock (7 items)</li>
                                        <li><span>Tag:</span> Accessories</li> -->
                                    </ul>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>--}}
        <!-- End QuickView Modal -->
        <form id="wishlist_form" action="{{route('user.add_wishlist')}}" method="post">
            @csrf
            <input type="hidden" name="product_id" id="wish_id">
            <input type="hidden" name="product_attribute_id" id="wish_attr_id">
            <input type="hidden" name="send_url" value="{{route('user.add_wishlist')}}">
            <button type="submit"  class="remove remove_wish d-none"></button>
        </form>
        

        <!-- Link of JS files -->
        <!-- <script data-cfasync="false" src="../../cdn-cgi/scripts/5c5dd728/cloudflare-static/email-decode.min.js"></script> -->
        <!--<script src="{{asset('homepage')}}/assets/js/jquery.min.js"></script>-->
        <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.5.0/jquery.min.js" integrity="sha512-k2WPPrSgRFI6cTaHHhJdc8kAXaRM4JBFEDo1pPGGlYiOyv4vnA0Pp0G5XMYYxgAPmtmv/IIaQA6n5fLAyJaFMA==" crossorigin="anonymous" referrerpolicy="no-referrer"></script>
        <script src="https://ajax.googleapis.com/ajax/libs/jqueryui/1.11.2/jquery-ui.min.js"></script>
        <script src="{{asset('homepage')}}/assets/js/bootstrap.bundle.min.js"></script>
        <script src="{{asset('homepage')}}/assets/js/magnific-popup.min.js"></script>
        <script src="{{asset('homepage')}}/assets/js/meanmenu.min.js"></script>
        <script src="{{asset('homepage')}}/assets/js/appear.min.js"></script>
        <script src="{{asset('homepage')}}/assets/js/countrySelect.min.js"></script>
        <script src="{{asset('homepage')}}/assets/js/odometer.min.js"></script>
        <script src="{{asset('homepage')}}/assets/js/loopcounter.js"></script>
        <script src="{{asset('homepage')}}/assets/js/owl.carousel.min.js"></script>
        <script src="{{asset('homepage')}}/assets/js/rangeSlider.min.js"></script>
        <script src="{{asset('homepage')}}/assets/js/slick.min.js"></script>
        <script src="{{asset('homepage')}}/assets/js/swiper-bundle.min.js"></script>
        <script src="{{asset('homepage')}}/assets/js/contact-form-script.js"></script>
        <script src="{{asset('homepage')}}/assets/js/main.js"></script>
        <script src="{{asset('homepage')}}/assets/js/jquery.nice-select.min.js"></script>
        <script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/js/all.min.js" integrity="sha512-uKQ39gEGiyUJl4AI6L+ekBdGKpGw4xJ55+xyJG7YFlJokPNYegn9KwQ3P8A7aFQAUtUsAQHep+d/lrGqrbPIDQ==" crossorigin="anonymous" referrerpolicy="no-referrer"></script>
        <script src="https://cdnjs.cloudflare.com/ajax/libs/flatpickr/4.6.13/flatpickr.min.js" integrity="sha512-K/oyQtMXpxI4+K0W7H25UopjM8pzq0yrVdFdG21Fh5dBe91I40pDd9A4lzNlHPHBIP2cwZuoxaUSX0GJSObvGA==" crossorigin="anonymous" referrerpolicy="no-referrer"></script>
        <script src="//cdnjs.cloudflare.com/ajax/libs/timepicker/1.3.5/jquery.timepicker.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/@fancyapps/ui@5.0/dist/fancybox/fancybox.umd.js"></script>
        <script src="{{asset('homepage')}}/js/utilities/axios.min.js"></script>
        <script src="{{asset('homepage')}}/js/utilities/mo.min.js"></script>
        <script src="{{asset('homepage')}}/js/utilities/noty.js"></script>
        <script src="{{asset('homepage')}}/js/utilities/sweetalert.min.js"></script>
        <script src="{{asset('homepage')}}/js/utilities/validator.min.js"></script>
        <script src="{{asset('homepage')}}/js/app.js" type="module"></script>
        <!-- <script src="https://www.jqueryscript.net/demo/Clean-jQuery-Date-Time-Picker-Plugin-datetimepicker/jquery.datetimepicker.js" ></script> -->
        
<!--Google Map APi Key-->
    <script src="https://maps.googleapis.com/maps/api/js?key=AIzaSyD12qKppGVDn6Y5QPwpO5liu8326w9jNwY&v=weekly&libraries=places"></script>
    <script src="{{asset('web_assets')}}/assets/js/map-script.js"></script>
    <!--End Google Map APi-->
        <script>
            var like_url = "{{route('user.my_account')}}?tab=wishlist";
            var logout_url = "{{route('user.logout')}}";
            $("#overlayer").delay(0).fadeOut(0);
            $(window).on('load', function () {
            })
            $(document).ready(function(){ 
                $("input").attr("autocomplete", "off");
            }); 
            $(document).ready(function () {
                $(".js-example-basic-single").niceSelect();
                $("#dial_code").niceSelect();
                $(".sort_by").niceSelect();
            });
            function blockSpecialChar(e){
                var k;
                document.all ? k = e.keyCode : k = e.which;
                return ((k > 64 && k < 91) || (k > 96 && k < 123) || k == 8 || k == 32 );
            }

            var swiper = new Swiper(".h2-services-slider", {
                slidesPerView: 5,
                centeredSlides: true,
                loop: true,
                speed: 1500,
                autoplay: {
                    delay: 2200,
                },
                navigation: {
                    nextEl: ".next-btn-2",
                    prevEl: ".prev-btn-3",
                },
                breakpoints: {
                    280: {
                        slidesPerView: 1,
                        centeredSlides: false,
                    },
                    480: {
                        slidesPerView: 2,
                        centeredSlides: false,
                    },
                    768: {
                        slidesPerView: 3,
                        centeredSlides: false,
                    },
                    992: {
                        slidesPerView: 3,
                    },
                    1200: {
                        slidesPerView: 5,
                    },
                    1400: {
                        slidesPerView: 5,
                    },
                    1600: {
                        slidesPerView: 5,
                    },
                },
            });

                function addToFav(id) {
                    console.log(id);
                    let isUserLoggedIn = "{{auth()->check()}}";
                    if (!isUserLoggedIn) {
                        window.location.href = "{{route('user_login',['link'=>url()->full()])}}";
                        return;
                        Swal.fire({
                            title: 'Please Login First',
                            icon: 'info',
                            showCancelButton: true,
                            confirmButtonColor: '#3085d6',
                            cancelButtonColor: '#d33',
                            confirmButtonText: 'Login'
                        }).then((result) => {
                            if (result.isConfirmed) {
                                // window.location.href = "{{route('user_login',['link'=>url()->full()])}}";

                            }
                        })
                        return;
                    }
                    // let form = $('#wishlist_form');
                    $('#wish_id').val(id);
                    $('#wish_attr_id').val(id);
                    $('.remove_wish').click();
                }

                let digitValidate = function(ele){
        console.log(ele.value);
        ele.value = ele.value.replace(/[^0-9]/g,'');
        if (ele.value.length > 1) {
                        var string = ele.value;
                        ele.value = ele.value.replace(string.substring(0, string.length - 1), '');
                    }
        }

        let tabChange = function(val){
            let ele = document.querySelectorAll('.otpinput');
            if(ele[val-1].value != ''){
            ele[val].focus()
            }else if(ele[val-1].value == ''){
            ele[val-2].focus()
            }   
        }
        </script>
        @yield('script')
    </body>
</html>
