import SubmitAction from "../utilities/SubmitAction.js";
import Validation from '../utilities/Validation.js';
import SendRequest from "../utilities/Axios.js";
import Notification from "../utilities/notification.js";

export default () => {


    const doggy_checkout_form = document.querySelector("#doggy_checkout_form");
    if (doggy_checkout_form) {
        doggy_checkout_form.addEventListener('submit', async function (e) {
            e.preventDefault();
            // Notification('error in seats',"error",2000);
            // return
            try {
                SubmitAction(doggy_checkout_form, "TRUE");
                $('#overlayer').fadeIn();
                $('.content').fadeOut();
                const SEND_URL = this.send_url.value;
                const Response = await SendRequest(
                    `${SEND_URL}`,
                    "POST",
                    new FormData(this)
                );

                if(Response.status == '1'){
                    // $('#overlayer').fadeOut();
                    // $('.content').fadeIn();
                    // Notification(Response.message,"success",2000);
                    window.location.href = Response.oData.url;
                    this.reset();
                    return
                }
                if(Response.message != undefined){
                    $('#overlayer').fadeOut();
                    $('.content').fadeIn();
                    $('#messagealert').html(Response.message);
                    $('#alertsuccess').modal('show');
                    //Notification(Response.message,"error",2000);
                }
                
            } catch (error) {
                console.log(error);
            } finally {
                setTimeout(() => {
                    SubmitAction(doggy_checkout_form, "FALSE");
                }, 500);
            }
        });
    }

    const loadDoggySlots = async () => {
        const date_selected = $('.change_date').val();
        const pet_selected  = $('.petid').val();
        if(pet_selected.length == 0)
        {
           $('#messagealert').html('Pls select a pet');
           $('#alertsuccess').modal('show'); 
        }
        else
        {
            const SEND_URL = document.getElementById("doggy_slots_by_date") ? document.getElementById("doggy_slots_by_date").value+'?date='+date_selected+'&pet_id='+pet_selected : '';
           if (date_selected) {
            const Response = await SendRequest(`${SEND_URL}`, "GET", {});
            if (Response) {
                // let respo_html = create_slots_section(Response.filled_slots,Response.available_slots,Response.unknown_seats,Response.guests_booking)
                $("#slots").html(Response.slots);
                $('.d_price_per_slot').html(Response.price_per_slots);

            }
          } 
        }
        
    };
    

    $(document).on('change', ".change_date", async function () {
        $('.d_price_html').html(0);
        $('.d_price_multiple').html('');
        $('.d_price_total').html(0);
        await loadDoggySlots();
    });


    // $(document).on('click', ".select_slots", async function () {
    //     var selected_seats = $('.select_slots:checkbox:checked').map(function() {
    //         return this.value;
    //     }).get();
    //     // await generateSummary();
    // });

    $(document).on('click', ".select_slots", async function () {
        var selected_seats = $('.select_slots:checkbox:checked').map(function() {
            return this.value;
        }).get();
        let slot_price = $('#slot_price').val();
        $('.d_price_html').html(0);
        $('.d_price_multiple').html('');
        $('.d_price_total').html(0);
        $('.total_price_label').addClass('d-none');

        if(slot_price && selected_seats.length > 0){
            let total_price = selected_seats.length * slot_price;
            $('.d_price_multiple').html(selected_seats.length+' x '+slot_price+' = ');
            $('.d_price_total').html(total_price);
            $('.total_price_label').removeClass('d-none');
        }
        // await generateSummary();
    });

    function isEmailValid(email) {
        const emailRegexp = new RegExp(/^\w+([\.-]?\w+)*@\w+([\.-]?\w+)*(\.\w{1,3})+$/)
        return emailRegexp.test(email)
    }





    
    
    
}
