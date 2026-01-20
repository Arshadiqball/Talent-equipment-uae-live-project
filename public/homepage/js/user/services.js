import SubmitAction from "../utilities/SubmitAction.js";
import Validation from '../utilities/Validation.js';
import SendRequest from "../utilities/Axios.js";
import Notification from "../utilities/notification.js";

export default () => {


    const service_checkout_form = document.querySelector("#service_checkout_form");
    if (service_checkout_form) {
        service_checkout_form.addEventListener('submit', async function (e) {
            e.preventDefault();
            // Notification('error in seats',"error",2000);
            // return
            try {
                SubmitAction(service_checkout_form, "TRUE");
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
                    $('#messagealert').html(Response.message);
                    $('#alertsuccess').modal('show');
                    //Notification(Response.message,"success",2000);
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
                    SubmitAction(service_checkout_form, "FALSE");
                }, 500);
            }
        });
    }

    const setDateAndTimeSlots = async () => {
        const pet_ids = $('.chnage_pet_ids').val();
        let date = $('#drop_of_date_change').val();
        const pickupdate = $('#pick_up_date_change').val();
        const time = $('.drop_of_time_change').val();
        const slug = $('#slug').val();
        if(pickupdate){
            date = pickupdate;
        }
        let SEND_URL = document.getElementById("timeslots_url") ? document.getElementById("timeslots_url").value+'?pet_ids='+pet_ids+'&slug='+slug : '';
        if(date != ''){
            SEND_URL = document.getElementById("timeslots_url") ? document.getElementById("timeslots_url").value+'?pet_ids='+pet_ids+'&date='+date+'&slug='+slug : '';
        }
        if(slug == 'pets-grooming' || slug == 'veterinary'){
            if(time != ''){
                SEND_URL = document.getElementById("timeslots_url") ? document.getElementById("timeslots_url").value+'?pet_ids='+pet_ids+'&date='+date+'&time_slot='+time+'&slug='+slug : '';
            }
        }
        if(slug == 'day-care-reservations'){
            if(time != ''){
                SEND_URL = document.getElementById("timeslots_url") ? document.getElementById("timeslots_url").value+'?pet_ids='+pet_ids+'&date='+date+'&time_slot='+time+'&slug='+slug : '';
            }
        }
        console.log(pet_ids);
        if (pet_ids) {
            const Response = await SendRequest(`${SEND_URL}`, "GET", {});
            if (Response) {
                if(slug == 'pets-grooming' || slug == 'veterinary'){
                    if(!date){
                        $(".dates_clender").html(Response.dates);
                        let dates = $("#drop_of_date_change").flatpickr({
                            // dateFormat: "d-m-Y",
                            minDate: "today",
                            enable: Response.slots.dates,
                        });
                    }
                }else{
                    $(".dates_clender").html(Response.dates);
                    let dates = $("#drop_of_date_change").flatpickr({
                        // dateFormat: "d-m-Y",
                        minDate: "today",
                        disable: Response.slots.holidays,
                    });
                    let d = 'today';
                    if(slug == 'boarding-services' && date){
                        d = Response.next_date != undefined ? Response.next_date : 'today';
                    }
                    let pick_up_date_change = $("#pick_up_date_change").flatpickr({
                        // dateFormat: "d-m-Y",
                        minDate: d ,
                        disable: Response.slots.holidays,
                    });

                    

                }
                if(!time){
                    $(".slots_selection_drop_down").html(Response.time);
                }
                if(Response.pickup_time != undefined){
                    $(".pickup_slots_selection_drop_down").html(Response.pickup_time);
                }
                if(slug == 'pets-grooming' && Response.groomer){
                    $(".doctor_selection").html(Response.groomer);
                }
                if(slug == 'veterinary' && Response.doctor){
                    $(".doctor_selection").html(Response.doctor);

                }
                // $(".doctor_selection").html(Response.time);
                // console.log(Response.slots.dates);
                // let respo_html = create_slots_section(Response.filled_slots,Response.available_slots,Response.unknown_seats,Response.guests_booking)
            }
        }
        // $('.select_time_niceselect, .pick_up_time_select, .select-doctor').niceSelect();
        // $('.custom_nice_select').niceSelect();
    };
    

    $(document).on('change', ".chnage_pet_ids", async function () {
        
        $('.change_doctor_id').val('');
        // $('.change_doctor_id').html('');
        $('.drop_of_time_change').val('');
        // $('.drop_of_time_change').html('');
        $('#drop_of_date_change').val('');
        $('.pick_up_time_select').val('');
        $('#pick_up_date_change').val('');
        let slug = $('#slug').val();
        if(slug == 'pets-grooming' || slug == 'veterinary'){
            let dates = $("#drop_of_date_change").flatpickr({
                dateFormat: "d-m-Y",
                minDate: "today",
                enable: [],
            });
        }
        
        await setDateAndTimeSlots();
    });
    $(document).on('change', "#drop_of_date_change", async function () {
        $('.change_doctor_id').val('');
        // $('.change_doctor_id').html('');
        $('.drop_of_time_change').val('');
        if($('#slug').val() == 'boarding-services'){
            $("#pick_up_date_change").val('');
        }

        // $('.drop_of_time_change').html('');
        await setDateAndTimeSlots();
    });

    $(document).on('change', ".drop_of_time_change", async function () {
        $('.change_doctor_id').val('');
        // $('.change_doctor_id').html('');
        await setDateAndTimeSlots();
    });
    $(document).on('change', "#pick_up_date_change", async function () {
        $('.change_doctor_id').val('');
        // $('.change_doctor_id').html('');
        await setDateAndTimeSlots();
    });


    $(document).on('change', "#flexSwitchCheckChecked", async function () {
        var select_food = $('#flexSwitchCheckChecked:checkbox:checked').val();
        $('.food_multiple').val('').trigger('change');
        $('.food_text').val('');
        if($('#flexSwitchCheckChecked_not_in_list:checkbox:checked').val()){
            $('#flexSwitchCheckChecked_not_in_list').click();
        }
    });

    $(document).on('change', ".food_multiple", async function () {
         var selected_food_options = $('.food_multiple').val();
        $('.food_text').val('');
        if($('#flexSwitchCheckChecked_not_in_list:checkbox:checked').val()){
            $('#flexSwitchCheckChecked_not_in_list').click();
        }
    });
    $(document).on('change', "#flexSwitchCheckChecked_not_in_list", async function () {
         var flexSwitchCheckChecked_not_in_list = $('#flexSwitchCheckChecked_not_in_list').val();

        $('.food_multiple').val('').trigger('change');
        $('.food_text').val('');
    });

    

    

    function isEmailValid(email) {
        const emailRegexp = new RegExp(/^\w+([\.-]?\w+)*@\w+([\.-]?\w+)*(\.\w{1,3})+$/)
        return emailRegexp.test(email)
    }




    
    
    
}
