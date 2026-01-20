


<div id="scrollUp" class="">
  <!-- <i class='bx bx-chevron-up'></i> -->
  <svg width="16" height="9" viewBox="0 0 16 9" fill="none" xmlns="http://www.w3.org/2000/svg">
        <path fill-rule="evenodd" clip-rule="evenodd" d="M14.3171 8.73699L8.00893 2.49033L1.66594 8.73699C0.829534 9.58107 -0.599523 8.19675 0.271933 7.35247L7.41669 0.22788C7.73029 -0.0759601 8.25309 -0.0759601 8.5319 0.22788L15.7462 7.35247C16.5826 8.19655 15.1538 9.58112 14.3172 8.73699H14.3171Z"/>
    </svg>
</div>

  <!-- Activation Script -->
  <script src="{{asset('homepage')}}/js/jquery.min.js"></script>
  <script src="{{asset('homepage')}}/js/bootstrap.bundle.min.js"></script>
  <script src="{{asset('homepage')}}/slick/slick.min.js"></script>
  <script src="{{asset('')}}js/utilities/sweetalert.min.js"></script>
  <script src="{{asset('homepage')}}/web_assets/plugins/select2/select2.min.js"></script>
  <script src="{{asset('homepage')}}/web_assets/plugins/fontawesome/all.min.js"></script>
  <script src="https://cdnjs.cloudflare.com/ajax/libs/boxicons/2.1.4/dist/boxicons.min.js" integrity="sha512-VTptlAlSWKaYE3DbrmwNYTzZg1zO6CtoGxplxlHxObgfLiCcRYDBqzTUWE/0ANUmyfYR7R227ZirV/I4rQsPNA==" crossorigin="anonymous" referrerpolicy="no-referrer"></script>
  <script src="{{asset('homepage')}}/js/instafeed.min.js"></script>
  <script src="{{asset('homepage')}}/js/custom.js"></script>
  <script src="{{asset('homepage/js')}}/jquery-ui.js"></script>
  <script src="{{asset('homepage')}}/new/newglobal.js"></script>

  <script>
        $(window).on('load', function () {
            $("#overlayer").delay(100).fadeOut(200);
        })
    </script>
    <script>


    $('#submit-application-form').on('submit', function (e) {
        e.preventDefault();
        var formData = new FormData(this);
        $.ajax({
            type: 'POST',
            url: "{{route('submit.application')}}",
            data: formData,
            cache: false,
            contentType: false,
            processData: false,
            success: (data) => {
                if (data.status == true) {
                    Swal.fire({
                        title: 'Success!',
                        text: data.message,
                        icon: 'success',
                    }).then((result) => {
                        if (result.isConfirmed) {
                            $('#submit-application-form')[0].reset();
                        }
                    })
                } else {
                    Swal.fire({
                        title: 'Error!',
                        text: data.message,
                        icon: 'error',
                        confirmButtonText: 'Ok'
                    })
                }
            },
            error: function (data) {
                console.log(data);
            }
        });
    });
</script>
  <script>
   document.addEventListener("DOMContentLoaded", function(){

		window.addEventListener('scroll', function() {

			if (window.scrollY > 200) {
				document.getElementById('navbar_top').classList.add('fixed-top');
				// add padding top to show content behind navbar
				navbar_height = document.querySelector('.navbar').offsetHeight;
				document.body.style.paddingTop = navbar_height + 'px';
			} else {
			 	document.getElementById('navbar_top').classList.remove('fixed-top');
				 // remove padding top from body
				document.body.style.paddingTop = '0';
			}
		});
	});
	// DOMContentLoaded  end

  var btn = $("#scrollUp");

  $(window).scroll(function () {
    if ($(window).scrollTop() > 250) {
      btn.addClass("open");
    } else {
      btn.removeClass("open");
    }
  });

  btn.on("click", function (e) {
    e.preventDefault();
    $("html, body").animate({ scrollTop: 0 }, "250");
  });

  /* Tabbing Function */
  $('[data-targetit]').on('click', function(e) {
			$(this).addClass('active');
			$(this).siblings().removeClass('active');
			var target = $(this).data('targetit');
			$('.' + target).siblings('[class^="box-"]').hide();
			$('.' + target).fadeIn();
			$('.pricing-slider').slick("setPosition", 0);
			$('.responsive-slider').slick("setPosition", 0);
		});


        $(document).ready(function () {


            $('.category-slider').slick({
                infinite: true,
                draggable: true,
                slidesToShow: 6,
                slidesToScroll: 1,
                autoplay: true,
                autoplaySpeed: 3000,
                dots: false,
                arrows: true,
                cssEase: 'linear',
                loop: true,
                prevArrow: '<button class="slide-arrow prev-arrow"><span aria-label="Previous">‹</span></button>',
                nextArrow: '<button class="slide-arrow next-arrow"><span aria-label="Next">›</span></button>',
                responsive: [{
                        breakpoint: 1399,
                        settings: {
                            slidesToShow: 5,
                        }
                    },
                    {
                        breakpoint: 991,
                        settings: {
                            slidesToShow: 4,
                        }
                    },
                    {
                        breakpoint: 576,
                        settings: {
                            slidesToShow: 3,
                        }
                    },
                ]
            });

          $('.testimonial-slider').slick({
            infinite: true,
            draggable: true,
            slidesToShow: 3,
            slidesToScroll: 1,
            autoplay: true,
            autoplaySpeed: 3000,
            dots: false,
            arrows: true,
            cssEase: 'linear',
            loop: true,
            prevArrow: '<button class="slide-arrow prev-arrow"><span aria-label="Previous">‹</span></button>',
            nextArrow: '<button class="slide-arrow next-arrow"><span aria-label="Next">›</span></button>',
            responsive: [{
                    breakpoint: 1399,
                    settings: {
                        slidesToShow: 3,
                    }
                },
                {
                    breakpoint: 991,
                    settings: {
                        slidesToShow: 1,
                    }
                },
                {
                    breakpoint: 576,
                    settings: {
                        slidesToShow: 1,
                    }
                },
            ]
        });

        $('.experience-carousel').slick({
            infinite: true,
            draggable: true,
            slidesToShow: 3,
            slidesToScroll: 1,
            autoplay: true,
            autoplaySpeed: 3000,
            dots: false,
            arrows: true,
            cssEase: 'linear',
            loop: true,
            prevArrow: '<button class="slide-arrow prev-arrow"><span aria-label="Previous">‹</span></button>',
            nextArrow: '<button class="slide-arrow next-arrow"><span aria-label="Next">›</span></button>',
            responsive: [{
                    breakpoint: 1399,
                    settings: {
                        slidesToShow: 3,
                    }
                },
                {
                    breakpoint: 991,
                    settings: {
                        slidesToShow: 2,
                    }
                },
                {
                    breakpoint: 576,
                    settings: {
                        slidesToShow: 1,
                    }
                },
            ]
        });

});
  </script>

  <script>
    $(document).ready(function() {
        $('.js-example-basic-multiple').select2();
    });
  </script>
  <script>
    // var eventdates = ["07-03-2023", "08-03-2023", "14-03-2023", "17-03-2023", "25-03-203", "01-04-2023", "04-04-2023", "21-04-2023", "29-04-203"];
    //       $(function () {
    //           $('.datepicker-filter').datepicker({
    //              minDate: new Date(),
    //              dateFormat: 'dd-mm-yy',
    //              changeMonth: true,
    //              changeYear: true,
    //               beforeShowDay: function (date) {
    //                   var datestring = jQuery.datepicker.formatDate('dd-mm-yy', date);
    //                   if (eventdates.indexOf(datestring) != -1) {
    //                       return [true, "experience_available_date"];
    //                   } 
    //                   else {
    //                       return [true];
    //                   }                   
    //               }
    //           });
    //       });
  </script>
</body>
</html>
