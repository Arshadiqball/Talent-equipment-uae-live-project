import SubmitAction from "../utilities/SubmitAction.js";
import Validation from '../utilities/Validation.js';
import SendRequest from "../utilities/Axios.js";
import Notification from "../utilities/notification.js";

export default () => {

    const checkout = document.querySelector(".checkout-form");
    if (checkout) {
        checkout.addEventListener('submit', async function (e) {

            e.preventDefault();
            const email = this.email;

            if (!Validation(email)) return false;

            try {
                SubmitAction(checkout, "TRUE");
                $('#overlayer').fadeIn();
                $('.content').fadeOut();
                const SEND_URL = this.send_url.value;
                const Response = await SendRequest(
                    `${SEND_URL}`,
                    "POST",
                    new FormData(this)
                );

                if(Response.status == false){
                    $('#overlayer').fadeOut();
                    $('.content').fadeIn();
                    $('#messagealert').html('Please enter a valid email address.');
                    $('#alertsuccess').modal('show');
                    //Notification(Response.message,"error",2000);
                    $("#"+Response.open_model).modal("show");
                    return
                }
                if(Response.status){
                    $('#overlayer').fadeOut();
                    $('.content').fadeIn();
                    if(Response.ref_id){
                        $('#ref_id').val(Response.ref_id);
                    }else{
                        $('#messagealert').html(Response.message);
                        $('#alertsuccess').modal('show');
                        //Notification(Response.message,"success",2000);
                        if(Response.booked == 0){
                            $('#invite_guest').html('see you order');
                        }
                        $('#invite_guest').attr('href',Response.route);
                        $('#calender_route').attr('href',Response.calender_route);
                        $('#order_number').html('#'+Response.order_number);

                        if(Response.request.confirm_number){

                            clevertap.event.push("Confirm waiting seats", {
                                "confirm_number" : Response.request.confirm_number,
                                "dining_id" : Response.dining_id,
                                "date" : Response.request.str_date,
                                "time" : Response.request.time,
                                "booked_seats" : Response.request.booked_seats,
                                "chef_comments" : Response.request.chef_comments,
                                "payment_type" : "1",
                                "payment_status" : "PAID",
                                "promo_code" : Response.request.promo_code,
                                // "secret_code" : "string",
                                "wallet_balance" : Response.request.wallet_balance,
                                "partial_payment" : Response.request.partial_payment == 1 ? 1 : 0,
                                "subtotal" : Response.request.total,
                                "discount" : Response.request.discount,
                                "total" : Response.request.total,
                                "waiting_users": Response.request.waiting_users,
                                "transaction_id": "",
                            });

                        }else{
                            clevertap.event.push("Booking", {
                                "dining_id" : Response.dining_id,
                                "date" : Response.request.str_date,
                                "time" : Response.request.time,
                                "booked_seats" : Response.request.booked_seats,
                                "chef_comments" : Response.request.chef_comments,
                                "payment_type" : "1",
                                "payment_status" : Response.request.booked_seats == 0 ? 'UNPAID' :"PAID",
                                "promo_code" : Response.request.promo_code,
                                // "secret_code" : "string",
                                "wallet_balance" : Response.request.wallet_balance,
                                "partial_payment" : Response.request.partial_payment == 1 ? 1 : 0,
                                "subtotal" : Response.request.total,
                                "discount" : Response.request.discount,
                                "total" : Response.request.total,
                                "waiting_users": Response.request.waiting_users,
                                "transaction_id": "",
                                "treet":0,
                                // "treet":Response.request.treet,
                                "is_waiting":Response.request.is_waiting ? 1 : 0,
                                "name":Response.request.name,
                                "age": Response.request.age,
                                "gender":Response.request.gender,
                                "joining":Response.request.joining,
                                "dietaries": Response.request.c_dietaries,
                                "allergens": Response.request.c_allergens,
                                "is_accept": Response.request.is_accept,
                                "dislike_comment":Response.request.dislike_comment,
                                "deep_linking":Response.request.deep_linking,
                                "fcm_token": "",
                                "user_device_type":"website"
                            });
                        }

                    }
                    $("#"+Response.open_model).modal("show");
                    if(Response.form){
                        $(Response.form).submit();
                    }
                    this.reset();
                    return
                }
                if (Response.trim() === "Success") {
                    $('#messagealert').html(Response.message);
                    $('#alertsuccess').modal('show');
                    //Notification(Response.message, "success",2000);
                    $("#purchase-thankyou").modal("show");
                    this.reset();
                    return
                }
                if (Response.trim() !== "Success") return Notification(Response,"error",2000);

            } catch (error) {
                console.log(error);
            } finally {
                setTimeout(() => {
                    SubmitAction(checkout, "FALSE");
                }, 500);
            }
        });
    }
    const manage_guest = document.querySelector(".manage-guest-form");
    if (manage_guest) {
        manage_guest.addEventListener('submit', async function (e) {
            e.preventDefault();
            // const confirmation = this.confirmation;
            //  console.log(confirmation.checked());
            //  return
            // if (!Validation(confirmation)) return false;

            try {
                SubmitAction(manage_guest, "TRUE");
                $('#overlayer').fadeIn();
                $('.content').fadeOut();
                const SEND_URL = this.send_url.value;
                const Response = await SendRequest(
                    `${SEND_URL}`,
                    "POST",
                    new FormData(this)
                );

                if(Response.status == 'Fail'){
                    $('#overlayer').fadeOut();
                    $('.content').fadeIn();
                    $('#messagealert').html(Response.message);
                    $('#alertsuccess').modal('show');
                    //Notification(Response.message,"error",2000);
                    // $("#"+Response.open_model).modal("show");
                    return
                }
                if(Response.status == 'Success'){
                    $('#overlayer').fadeOut();
                    $('.content').fadeIn();
                    $('.message_guest').html(Response.message);
                    $('#messagealert').html(Response.message);
                    $('#alertsuccess').modal('show');
                    //Notification(Response.message,"success",2000);
                    $("#"+Response.open_model).modal("show");
                    if(Response.request.guest_add){
                        clevertap.event.push("add guest details after accept invitation", {
                            "name":Response.request.name,
                            "age": Response.request.age,
                            "gender":Response.request.gender,
                            "joining":Response.request.joining,
                            "dietaries": Response.request.c_dietaries,
                            "allergens": Response.request.c_allergens,
                            "is_accept": Response.request.is_accept,
                            "dislike_comment":Response.request.dislike_comment,
                            "deep_linking":Response.request.deep_linking,
                            "id":Response.request.id
                        });

                    }else{
                        clevertap.event.push("Invite  guest after booking", {
                            "name":Response.request.name,
                            "age": Response.request.age,
                            "gender":Response.request.gender,
                            "joining":Response.request.joining,
                            "dietaries": Response.request.c_dietaries,
                            "allergens": Response.request.c_allergens,
                            "is_accept": Response.request.is_accept,
                            "dislike_comment":Response.request.dislike_comment,
                            "deep_linking":Response.request.deep_linking,
                            "id":Response.request.id
                        });

                    }
                    


                    // this.reset();
                    return
                }
                if (Response.trim() === "Success") {
                    $('#messagealert').html(Response.message);
                    $('#alertsuccess').modal('show');
                    //Notification(Response.message, "success",2000);
                    $("#purchase-thankyou").modal("show");
                    this.reset();
                    return
                }
                if (Response.trim() !== "Success") return Notification(Response,"error",2000);

            } catch (error) {
                console.log(error);
            } finally {
                setTimeout(() => {
                    SubmitAction(manage_guest, "FALSE");
                }, 500);
            }
        });
    }
    const deep_link_accept = document.querySelector(".deep_link-form");
    if (deep_link_accept) {
        deep_link_accept.addEventListener('submit', async function (e) {
            e.preventDefault();
            // const confirmation = this.confirmation;
            //  console.log(confirmation.checked());
            //  return
            // if (!Validation(confirmation)) return false;

            try {
                SubmitAction(deep_link_accept, "TRUE");
                $('#overlayer').fadeIn();
                $('.content').fadeOut();
                const SEND_URL = this.send_url.value;
                const Response = await SendRequest(
                    `${SEND_URL}`,
                    "POST",
                    new FormData(this)
                );

                if(Response.status == 'Fail'){
                    $('#overlayer').fadeOut();
                    $('.content').fadeIn();
                    $('#messagealert').html(Response.message);
                    $('#alertsuccess').modal('show');
                    //Notification(Response.message,"error",2000);
                    // $("#"+Response.open_model).modal("show");
                    return
                }
                if(Response.status == 'Success'){
                    $('#overlayer').fadeOut();
                    $('.content').fadeIn();
                    $('.accept_invitation_message').html(Response.message);
                    $('#messagealert').html(Response.message);
                    $('#alertsuccess').modal('show');
                    //Notification(Response.message,"success",2000);
                    // console.log(Response);
                // return
                    $("#"+Response.open_model).modal("show");
                    $('.accept_invitation_route').attr('href',Response.route);
                    $('.accept_invitation_route').html(Response.text);
                    
                    if(Response.request.type){
                        clevertap.event.push("accept invitation", {
                            "link": Response.request.link,
                            "confirm_number": Response.request.confirm_number,
                            "type": Response.request.type
                        });
                    }
                    return
                }

                if (Response.trim() !== "Success") return Notification(Response,"error",2000);

            } catch (error) {
                console.log(error);
            } finally {
                setTimeout(() => {
                    SubmitAction(deep_link_accept, "FALSE");
                }, 500);
            }
        });
    }
    const deep_link_reject = document.querySelector("#deep_link_reject");
    if (deep_link_reject) {
        deep_link_reject.addEventListener('submit', async function (e) {
            e.preventDefault();
            // const confirmation = this.confirmation;
             // console.log(this.send_url_reject.value);
            //  return
            // if (!Validation(confirmation)) return false;

            try {
                SubmitAction(deep_link_reject, "TRUE");
                $('#overlayer').fadeIn();
                $('.content').fadeOut();
                const SEND_URL = this.send_url_reject.value;
                const Response = await SendRequest(
                    `${SEND_URL}`,
                    "POST",
                    new FormData(this)
                );

                if(Response.status == 'Fail'){
                    $('#overlayer').fadeOut();
                    $('.content').fadeIn();
                    $('#messagealert').html(Response.message);
                    $('#alertsuccess').modal('show');
                    //Notification(Response.message,"error",2000);
                    // $("#"+Response.open_model).modal("show");
                    return
                }
                if(Response.status == 'Success'){
                    $('#overlayer').fadeOut();
                    $('.content').fadeIn();
                    $('.accept_invitation_message').html(Response.message);
                    $('#messagealert').html(Response.message);
                    $('#alertsuccess').modal('show');
                    //Notification(Response.message,"success",2000);
                    $("#"+Response.open_model).modal("show");
                    $('.accept_invitation_route').attr('href',Response.route);
                    $('.accept_invitation_route').html(Response.text);
                    console.log(Response.message);
                    $("#reject_invitation_model").modal("hide");
                    return
                }

                if (Response.trim() !== "Success") return Notification(Response,"error",2000);

            } catch (error) {
                console.log(error);
            } finally {
                setTimeout(() => {
                    SubmitAction(deep_link_reject, "FALSE");
                }, 500);
            }
        });
    }
    const order = $('#order_number').html();
    const calender_add = $('#calender_add').val();
    if(order && calender_add == ''){
        $('#messagealert').html('Thank You! Booking Has Been Confirmed');
        $('#alertsuccess').modal('show');
        //Notification("Thank You! Booking Has Been Confirmed.", "success",2000);
    }
    // $(document).on('click', ".accept_invitation", async function () {
    //     $('#invitation_type').val('1');
    //     $('.deep_link-form').submit();
    // });
    const loadDiningSlots = async () => {
        const date_selected = $('#date_selected').val();
        const SEND_URL = document.getElementById("experience_dates") ? document.getElementById("experience_dates").value+'?date='+date_selected : '';
        if (date_selected) {
            const Response = await SendRequest(`${SEND_URL}`, "GET", {});
            if (Response) {
                // let respo_html = create_slots_section(Response.filled_slots,Response.available_slots,Response.unknown_seats,Response.guests_booking)
                $(".time_slots_input").val(Response.time);
                $(".time_slots_html").html(Response.time);
                $("#slots").html(Response.html);
            }
        }
    };
    const generateSummary = async () => {
        var selected_seats = $('.select_seat:checkbox:checked').map(function() {
            return this.value;
        }).get();

        var waiting_seat = $('.waiting_seat:checkbox:checked').map(function() {
            return this.value;
        }).get();

        let max_booking = $('#max_booking').val() ? parseInt($('#max_booking').val()) : 0;

        let selected_count =  (selected_seats.length  + waiting_seat.length);
        console.log(selected_count , max_booking);
        if(selected_count > max_booking ){
            $('#messagealert').html('You cannot select more than '+max_booking+' seats.');
            $('#alertsuccess').modal('show');
            //Notification('You cannot select more than '+max_booking+' seats.',"error",2000);
            $(this).prop("checked", false)
            return
        }

        for (let i = 0; i < selected_seats.length; i++) {
            console.log(selected_seats);
        }
        const promo_code = $('.apply_code_input').val() ? $('.apply_code_input').val() : '';
        const date_selected = $('#date_selected').val();
        var wallet_balance = $('.checkout-wallet-amount').val() ? $('.checkout-wallet-amount').val() : 0;
        if (selected_seats) {
            const SEND_URL = document.getElementById("get_summary_url") ? document.getElementById("get_summary_url").value+'?date='+date_selected+'&count='+selected_seats.length+'&wallet_balance='+wallet_balance+'&promo_code='+promo_code : '';
            const Response = await SendRequest(`${SEND_URL}`, "GET", {});
            if (Response) {
                $("#checkout_summary").html(Response);
            }
        }

    };

    $(document).on('click', ".change_date", async function () {
        $('.checkout-wallet-amount').val('')
        $('.apply_code_input').val('')
        await loadDiningSlots();
        await generateSummary();
    });

    $(document).on('click', ".apply_code", async function () {
        $('.apply_code_input').val($('.promocode').val())
        $('.remove_wallet_ballance').click();
        if(!$('.promocode').val()){
            $('#messagealert').html('Please Enter Coupon.');
            $('#alertsuccess').modal('show');
            //Notification("Please Enter Coupon.", "error");
            return
        }
        await generateSummary();
        if($('#summary_discount').html()){
            $('.remove_code').removeClass('d-none');
            $('.apply_code').addClass('d-none');
            $('.promocode').attr('disabled',true);
            // Notification("Coupon has been applied", "success",2000);
            $('#messagealert').html('Promo Code Discount Has Been Successfully Calculated');
            $('#alertsuccess').modal('show');
            //Notification("Promo Code Discount Has Been Successfully Calculated", "success",2000);
        }else{
            $('.promocode').attr('disabled',false);
            $('.remove_code').addClass('d-none');
            $('.apply_code').removeClass('d-none');
            $('#messagealert').html('No Coupon Found');
            $('#alertsuccess').modal('show');
            //Notification("No Coupon Found", "error");
        }
    });
    $(document).on('click', ".remove_code", async function () {
        $('.remove_wallet_ballance').click();
        $('.promocode').val('')
        $('.promocode').attr('disabled',false);
        $('.apply_code_input').val('')
        $('.apply_code').removeClass('d-none');
        $('.remove_code').addClass('d-none');
        await generateSummary();

    });
    $(document).on('click', ".select_seat", async function () {
        $('.checkout-wallet-amount').val('')
        $('.apply_code_input').val('')
        var selected_seats = $('.select_seat:checkbox:checked').map(function() {
            return this.value;
        }).get();
        let max_booking = $('#max_booking').val()
        if(selected_seats.length > max_booking ){
            $('#messagealert').html('You cannot select more than '+max_booking+' seats.');
            $('#alertsuccess').modal('show');
            //Notification('You cannot select more than '+max_booking+' seats.',"error",2000);
            $(this).prop("checked", false)
            return
        }

        await generateSummary();
    });

    $(document).on('click', ".waiting_seat", async function () {
        $('.checkout-wallet-amount').val('')
        $('.apply_code_input').val('')
        var selected_seats = $('.select_seat:checkbox:checked').map(function() {
            return this.value;
        }).get();

        var waiting_seat = $('.waiting_seat:checkbox:checked').map(function() {
            return this.value;
        }).get();

        let max_booking = $('#max_booking').val() ? parseInt($('#max_booking').val()) : 0;

        let selected_count =  (selected_seats.length  + waiting_seat.length);
        console.log(selected_count , max_booking);
        if(selected_count > max_booking ){
            $('#messagealert').html('You cannot select more than '+max_booking+' seats.');
            $('#alertsuccess').modal('show');
            //Notification('You cannot select more than '+max_booking+' seats.',"error",2000);
            $(this).prop("checked", false)
            return
        }

    });


    $(document).on('change', ".paymentOptionChoose", async function () {
        $('.checkout-wallet-amount').val('')
        await generateSummary();
    });

    $(document).on('click', ".add_wallet_ballance", async function () {
        let wallet_amount = $('.wallet_amount').val();
        let subtotal = $('#summary_subtotal').data('price');
        if(subtotal < wallet_amount){
        $('#messagealert').html("Please enter a value up to the total bill and/or available Wallet Tokens.");
        $('#alertsuccess').modal('show');
        //Notification("Please enter a value up to the total bill and/or available Wallet Tokens.", "error");
            return
        }
        $('.checkout-wallet-amount').val(wallet_amount)
        await generateSummary();
        $('.remove_wallet_ballance').removeClass('d-none');
        $('.add_wallet_ballance').addClass('d-none');
        $('.wallet_amount').attr('disabled',true);
    });

    $(document).on('click', ".remove_wallet_ballance", async function () {
        $('.wallet_amount').attr('disabled',false);
        $('.wallet_amount').val('')
        $('.checkout-wallet-amount').val('')
        $('.add_wallet_ballance').removeClass('d-none');
        $('.remove_wallet_ballance').addClass('d-none');
        await generateSummary();
    });


    $(document).on('click', ".dietry-submit-btn", async function () {
        var c_dietaries = $('.c_dietaries:checkbox:checked').map(function() {
            return this.value;
        }).get();
        var c_allergens = $('.c_allergens:checkbox:checked').map(function() {
            return this.value;
        }).get();
        var c_confirm_dieteries = $('.c_confirm_dieteries:checkbox:checked').map(function() {
            return this.value;
        }).get();
            console.log(c_dietaries,c_allergens,c_confirm_dieteries);

        if(c_dietaries.length == 0){
            $('.c_dietaries').focus();
            $('#messagealert').html('Please select dietary restrictions.');
            $('#alertsuccess').modal('show');
            //Notification('Please select dietary restrictions.',"error",2000);
            return;
        }
        if(c_allergens.length == 0){
            $('.c_allergens').focus();
            $('#messagealert').html('Please select allergens.');
            $('#alertsuccess').modal('show');
            //Notification('Please select allergens.',"error",2000);
            return;
        }
        if(c_confirm_dieteries.length == 0){
            $('.c_confirm_dieteries').focus();
            $('#messagealert').html('Please confirm Dietary and Allergens Restrictions.');
            $('#alertsuccess').modal('show');
            //Notification('Please confirm Dietary and Allergens Restrictions.',"error",2000);
            return;
        }
        $('#adddietryrestrictions').modal('hide');
        $('.adddietryrestrictions').modal('hide');
    });
    
        function isEmailValid(email) {
            const emailRegexp = new RegExp(/^\w+([\.-]?\w+)*@\w+([\.-]?\w+)*(\.\w{1,3})+$/)
            return emailRegexp.test(email)
        }

    $(document).on('click', ".guest_info_submit_btn", async function () {
        var g_first_name = $('#g_first_name').val();
        var g_last_name = $('#g_last_name').val();
        var g_mobile = $('#g_mobile').val();
        var g_dial_code = $('#g_dial_code').val();
        var g_email = $('#g_email').val();

            console.log(g_first_name,g_last_name,g_mobile,g_email);

        if(!g_first_name){
            $('#g_first_name').focus();
            $('#messagealert').html('Please enter first name.');
            $('#alertsuccess').modal('show');
            //Notification('Please enter first name.',"error",2000);
            return;
        }
        if(!g_last_name){
            $('#g_last_name').focus();
            $('#messagealert').html('Please enter last name.');
            $('#alertsuccess').modal('show');
            //Notification('Please enter last name.',"error",2000);
            return;
        }
        if(!g_mobile){
            $('#g_mobile').focus();
            $('#messagealert').html('Please enter mobile number.');
            $('#alertsuccess').modal('show');
            //Notification('Please enter mobile number.',"error",2000);
            return;
        }
        if(!g_email){
            $('#g_email').focus();
            $('#messagealert').html('Please enter email.');
            $('#alertsuccess').modal('show');
            //Notification('Please enter email.',"error",2000);
            return;
        }

        if (isEmailValid(g_email) == false) {
            $('#g_email').focus();
            $('#messagealert').html('Please enter a valid email address.');
            $('#alertsuccess').modal('show');
            //Notification('Please enter a valid email address.',"error",2000);
            return;
        }
        $('#label_g_first_name').html(g_first_name);
        $('#label_g_last_name').html(g_last_name);
        $('#label_g_mobile').html(g_dial_code+' '+g_mobile);
        $('#label_g_email').html(g_email);

        $('#name').val(g_first_name+' '+g_last_name);

        $('.label_guest_details').removeClass('d-none');
        // $('.adddietryrestrictions').modal('hide');
        $('#guestinfo').modal('hide');
    });

    $(document).on('click', ".dietry-submit", async function () {
        var c_dietaries = $('.c_dietaries'+$(this).data('id')+':checkbox:checked').map(function() {
            return this.value;
        }).get();
        var c_allergens = $('.c_allergens'+$(this).data('id')+':checkbox:checked').map(function() {
            return this.value;
        }).get();
        var c_confirm_dieteries = $('.c_confirm_dieteries:checkbox:checked').map(function() {
            return this.value;
        }).get();
            console.log(c_dietaries,c_allergens,c_confirm_dieteries);

        if(c_dietaries.length == 0){
            $('.c_dietaries'+$(this).data('id')).focus();
            $('#messagealert').html('Please select dietary restrictions.');
            $('#alertsuccess').modal('show');
            //Notification('Please select dietary restrictions.',"error",2000);
            return;
        }
        if(c_allergens.length == 0){
            $('.c_allergens'+$(this).data('id')).focus();
            $('#messagealert').html('Please select allergens.');
            $('#alertsuccess').modal('show');
            //Notification('Please select allergens.',"error",2000);
            return;
        }
        if(c_confirm_dieteries.length == 0){
            $('.c_confirm_dieteries').focus();
            $('#messagealert').html('Please confirm Dietary and Allergens Restrictions.');
            $('#alertsuccess').modal('show');
            //Notification('Please confirm Dietary and Allergens Restrictions.',"error",2000);
            return;
        }
        $('#adddietryrestrictions'+$(this).data('id')).modal('hide');
        $('.adddietryrestrictions'+$(this).data('id')).modal('hide');
    });

    $(document).on('change', ".guest_selection_option", async function () {
        $('.select_seat').attr('checked',false);
       let selected_option  = $('.guest_selection_option:radio:checked').val();
       let available_slots  = $('#available_slots').val();
       let guests_booking   = $('#guests_booking').val();
        console.log(selected_option,available_slots,guests_booking);

        // 1 -> book_the_available_seats
        // 2 -> book_the_available_seats_and_put_the_rest_on_the_waitlist
        // 3 -> add_all_to_the_waitlist_get_notified_if_When_seats_are_available
        // 4 -> explore_other_experiences
        if(selected_option == 4){
            window.location.href = $('#underground_url').val();
            return
        }
        if(selected_option == 1){
            $('.select_seat').attr('checked',true);
            create_waiting_slots_section(0,false);

        }
        if(selected_option == 2){
            $('.select_seat').attr('checked',true);
            let waiting_slots_count = guests_booking - available_slots;
            create_waiting_slots_section(waiting_slots_count,true);
        }
        if(selected_option == 3){
            $('.select_seat').attr('checked',false);
            let waiting_slots_count = guests_booking;
            create_waiting_slots_section(waiting_slots_count,true);
            // $('.waiting_seat').attr('checked',true);
        }
        await generateSummary();
        $('#add-guestlist').modal('hide');
    });
    function create_waiting_slots_section(waiting_slots_count,checked=false){

        let waiting_slots = '';
        if(waiting_slots_count > 0){
            let type = checked == true ? '':'';
            for (let i = 0; i < waiting_slots_count; i++) {
                waiting_slots = waiting_slots+`<div class="seat">
                    <input type="checkbox" class="waiting_seat" value="`+i+`" id="waiting_seat`+i+`" `+type+` name="waiting_seats[]" />
                    <label for="waiting_seat`+i+`"></label>
                </div>`;
            }
        }
        let waitlist_summary = waiting_slots_count > 0 ? `
        <span class="available-seats"></span>
            <p class="mb-0">waitlist Seats : `+waiting_slots_count+`</p>
            ` : '';
        $('.waitlist_summary').html(waitlist_summary);

        $('.waiting_seat_booking').html(waiting_slots);
        return waiting_slots;
    }

    // not used
    function create_slots_section(booked_slots_count,available_slots_count,unknown_seats_count,guests_booking){

        let booked_slots = '';
        if(booked_slots_count > 0){
            for (let i = 0; i < booked_slots_count; i++) {
                booked_slots = booked_slots+`<div class="seat">
                    <input type="checkbox" value="None" id="seat`+i+`" disabled />
                    <label for="seat`+i+`"></label>
                </div>`;
            }
        }
        let available_slots = '';
        if(available_slots_count > 0){
            for (let i = 0; i < available_slots_count; i++) {
                available_slots = available_slots+`<div class="seat">
                    <input type="checkbox" class="select_seat" value="`+i+`" id="seat`+i+`"  name="booked_seats[]" />
                    <label for="seat`+i+`"></label>
                </div>`;
            }
        }
        let unknown_seats = '';
        if(unknown_seats_count > 0){
            for (let i = 0; i < unknown_seats_count; i++) {
                unknown_seats = unknown_seats+`<div class="seat">
                    <input type="checkbox" id="seat`+i+`" class="unknown-seat" disabled />
                    <label for="seat`+i+`"></label>
                </div>`;
            }
        }
        let waitlists = '';
        if(guests_booking > available_slots){
            waitlists = `
                <a href="javascript:Void(0);" class="waitlists-btn" data-bs-toggle="modal" data-bs-target="#add-guestlist"> You can add guest to waitlist</a>
            `;
        }

        let summary = `
            <div class="section-title mb-2">
                <h4>Select Number of Seats</h4>
                <span class="text-muted">(maximum `+guests_booking+` seats can be booked.)</span>
            </div>
            <div class="seat-booking">
            `
            +booked_slots+``
            +available_slots+``
            +unknown_seats+
            `
            </div>
            <div class="seatbooking-info mt-3">
                <p class="text-muted mb-3">Total Seats : `+available_slots_count+`</p>
                <div class="seats-info-inner">
                    <div class="seats-info-inner-box">
                        <span class="filed-seats"></span>
                        <p class="mb-0">Filled Slots</p>
                    </div>
                    <div class="seats-info-inner-box">
                        <span class="available-seats"></span>
                        <p class="mb-0">Available Slots</p>
                    </div>
                    <div class="seats-info-inner-box">
                        <span class="selected-seats"></span>
                        <p class="mb-0">Selected</p>
                    </div>
                    <div class="seats-info-inner-box">
                        <span class="unknown-seats"></span>
                        <p class="mb-0">Unknown Seats : `+unknown_seats_count+`</p>
                    </div>
                </div>
                `+waitlists+`
                <div class="mt-3">
                    <div class="section-title mb-2">
                        <h4>Comments for the chef</h4>
                    </div>
                    <textarea name="chef_comments" id="chef_comments" class="checkout-chef-comments" placeholder="Add your notes here....."></textarea>
                </div>
            </div>
        `;
        return summary;
    }

}
