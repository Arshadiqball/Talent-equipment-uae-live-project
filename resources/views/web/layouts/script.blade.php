 
        <!-- End Sidebar Page Container -->
<script src="{{asset('web_assets')}}/assets/js/jquery.js"></script>
<script src="{{asset('web_assets')}}/assets/js/popper.min.js"></script>
	<script src="{{asset('web_assets')}}/assets/js/bootstrap.min.js"></script>
	<script src="{{asset('web_assets')}}/assets/js/appear.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/parsley.js/2.9.2/parsley.js" integrity="sha512-Fq/wHuMI7AraoOK+juE5oYILKvSPe6GC5ZWZnvpOO/ZPdtyA29n+a5kVLP4XaLyDy9D1IBPYzdFycO33Ijd0Pg==" crossorigin="anonymous" referrerpolicy="no-referrer"></script>
	
	<script src="{{asset('web_assets')}}/assets/js/swiper.min.js"></script>
	<script src="{{asset('web_assets')}}/assets/js/jquery.fancybox.js"></script>
	<script src="{{asset('web_assets')}}/assets/js/lazyload.js"></script>
	<script src="{{asset('web_assets')}}/assets/js/wow.js"></script>
	<script src="{{asset('web_assets')}}/assets/js/isotope.js"></script>
	<script src="{{asset('web_assets')}}/assets/js/owl.js"></script>
	<script src="{{asset('web_assets')}}/assets/js/scrollbar.js"></script>
	<script src="{{asset('web_assets')}}/assets/js/TweenMax.min.js"></script>
	<script src="{{asset('web_assets')}}/assets/js/knob.js"></script>
	<script src="{{asset('web_assets')}}/assets/js/script.js"></script>
	<script src="{{asset('/')}}/homepage/js/utilities/axios.min.js"></script>
  <script src="{{asset('/')}}/homepage/js/utilities/mo.min.js"></script>
  <script src="{{asset('/')}}/homepage/js/utilities/noty.js"></script>
  <script src="{{asset('/')}}/homepage/js/utilities/sweetalert.min.js"></script>
  <script src="{{asset('/')}}/homepage/js/utilities/validator.min.js"></script>
	 <script src="{{asset('/')}}homepage/js/app.js" type="module"></script>

	<!--Google Map APi Key-->
	<script src="https://maps.googleapis.com/maps/api/js?key=AIzaSyD12qKppGVDn6Y5QPwpO5liu8326w9jNwY&v=weekly&libraries=places"></script>
	<script src="{{asset('web_assets')}}/assets/js/map-script.js"></script>
	<!--End Google Map APi-->
    <script>
        $(document).ready(function() { 
          $("a.scroll-link").click(function(event) {
            event.preventDefault();
            var target = $(this).attr("href");
            $('html, body').animate({
              scrollTop: $(target).offset().top
            }, 700); // Adjust the duration as needed
          });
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

                $(document).on('click','.add-to-wishlist',function(e){
                    var product_id  = $(this).attr('product_id');
                    var attributeid  = $(this).attr('attributeid');
                    var listpro = $(this).find('.listpro');
                    $.ajax({
                        type: "POST",
                        url: '{{ route("user.add_wishlist") }}',
                        data: {
                                    
                            "_token": "{{ csrf_token() }}",
                            'product_id' :product_id,
                            'product_attribute_id':attributeid,
                           
                        },
                        dataType: 'json',
                        success: function(res) { 
                            if(res.status == 1){
                                if(res.oData.liked ==1) {
                                    $('.wishlistbtn').html('<i class="fas fa-heart mr-2"></i> Remove from wishlist');
                                    listpro.addClass('fas');
                                    listpro.removeClass('far');
                                } else  {
                                    $('.wishlistbtn').html('<i class="far fa-heart mr-2"></i> Add to wishlist');
                                    listpro.removeClass('fas');
                                    listpro.addClass('far');
                                }
                            }else {
                                window.location.href='{{route("user_login")}}';
                            }
                        }
                   });
                })
                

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
		
		// $(document).ready(function(){
		// 	$('#dropDown').click(function(){
		// 		$('.drop-down').toggleClass('drop-down--active');
		// 	});
		// });
        </script>
     @yield('script')
    

</body>

</html>