import SubmitAction from "../utilities/SubmitAction.js";
import Validation from '../utilities/Validation.js';
import SendRequest from "../utilities/Axios.js";
import Notification from "../utilities/notification.js";
export default () => {

    const pc_checkout = document.querySelector("#pc_checkout_form");
    if (pc_checkout) {
        pc_checkout.addEventListener('submit', async function (e) {
            e.preventDefault();
            const email = this.email;

            if (!Validation(email)) return false;

            try {
                SubmitAction(pc_checkout, "TRUE");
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
                    Notification(Response.message,"error",2000);
                    $("#"+Response.open_model).modal("show");
                    return
                }
                if(Response.status){
                    $('#overlayer').fadeOut();
                    $('.content').fadeIn();
                    if(Response.ref_id){
                        $('#ref_id').val(Response.ref_id);
                    }else{
                        Notification('Complete the booking by adding the location.',"success",2000);
                        if(Response.booked == 0){
                            $('#invite_guest').html('see you order');
                        }
                        $('#invite_guest').attr('href',Response.route);
                        $('#calender_route').attr('href',Response.calender_route);
                        $('#order_number').html('#'+Response.order_number);
                        $('#lobooking_number').val(Response.order_number);
                        $('#add_booking_number').val(Response.order_number);

                    }
                    $("#"+Response.open_model).modal("show");
                    if(Response.form){
                        $(Response.form).submit();
                    }
                    this.reset();
                    return
                }
                if (Response.trim() === "Success") {
                    Notification(Response.message, "success",2000);
                    $("#purchase-thankyou").modal("show");
                    this.reset();
                    return
                }
                if (Response.trim() !== "Success") return Notification(Response,"error",2000);

            } catch (error) {
                // console.log(error);
            } finally {
                setTimeout(() => {
                    SubmitAction(pc_checkout, "FALSE");
                }, 500);
            }
        });
    }

    const pc_add_address_in_booking_form = document.querySelector("#pc_add_address_in_booking_form");
    if (pc_add_address_in_booking_form) {
        pc_add_address_in_booking_form.addEventListener('submit', async function (e) {
            e.preventDefault();
            if (!this.location.value){
                $('#location').focus();
                return Notification("Enter the location", "error",2000);
            };
            if (!this.address_id.value){
                $('#address_id').focus();
                return Notification("Select the address type", "error",2000);
            };
            if (!this.appartment_no.value){
                $('#appartment_no').focus();
                return Notification("Enter the appartment number", "error",2000);
            };
            if (!this.building_no.value){
                $('#building_no').focus();
                return Notification("Enter the building number", "error",2000);
            };
            if (!this.street_name.value){
                $('#street_name').focus();
                return Notification("Enter the street name", "error",2000);
            };

            try {
                SubmitAction(pc_add_address_in_booking_form, "TRUE");
                $('#overlayer').fadeIn();
                $('.content').fadeOut();
                const SEND_URL = this.send_url.value;
                const Response = await SendRequest(
                    `${SEND_URL}`,
                    "POST",
                    new FormData(this)
                );
                // console.log(Response)
                if(Response.status == 'Fail'){
                    $('#overlayer').fadeOut();
                    $('.content').fadeIn();
                    Notification(Response.message,"error",2000);
                    return
                }
                if(Response.status == 'Success'){
                    $('#overlayer').fadeOut();
                    $('.content').fadeIn();
                    $("#eventLocation").modal("hide");
                    $("#purchase-thankyou").modal("show");
                    Notification(Response.message, "success",2000);
                    this.reset();
                    return
                }
                if (Response.trim() === "Success") {
                    Notification(Response.message, "success",2000);
                    $("#purchase-thankyou").modal("show");
                    this.reset();
                    return
                }
                if (Response.trim() !== "Success") return Notification(Response,"error",2000);

            } catch (error) {
                // console.log(error);
            } finally {
                setTimeout(() => {
                    SubmitAction(pc_add_address_in_booking_form, "FALSE");
                }, 500);
            }
        });
    }
    const add_additional_info_in_booking = document.querySelector("#add_additional_info_in_booking");
    if (add_additional_info_in_booking) {
        add_additional_info_in_booking.addEventListener('submit', async function (e) {
            e.preventDefault();
           let addi =  $('.additinal:radio:checked').val();
            let others_text = $('#others_text').val();
            if (addi == 'OTHERS' && !others_text ){
                $('#others_text').focus();
                return Notification("Enter the others additional info", "error",2000);
            };
            if (addi == 'OTHERS' ){
                $('#additional_info').val(others_text);
            };

            // console.log(addi);
            try {
                SubmitAction(add_additional_info_in_booking, "TRUE");
                $('#overlayer').fadeIn();
                $('.content').fadeOut();
                const SEND_URL = this.send_url.value;
                const Response = await SendRequest(
                    `${SEND_URL}`,
                    "POST",
                    new FormData(this)
                );
                
                if(Response.status == 'Success'){
                    $('#overlayer').fadeOut();
                    $('.content').fadeIn();
                    $("#eventLocation").modal("hide");
                    $("#purchase-thankyou").modal("show");
                    Notification(Response.message, "success",2000);
                    this.reset();
                    return
                }
                if (Response.trim() === "Success") {
                    Notification(Response.message, "success",2000);
                    $("#purchase-thankyou").modal("show");
                    this.reset();
                    return
                }
                if (Response.trim() !== "Success") return Notification(Response,"error",2000);

            } catch (error) {
                // console.log(error);
            } finally {
                setTimeout(() => {
                    SubmitAction(add_additional_info_in_booking, "FALSE");
                }, 500);
            }
        });
    }

    $(document).on('click', ".pc-dietry-submit-btn", async function () {
        var c_dietaries = $('.c_dietaries:checkbox:checked').map(function() {
            return this.value;
        }).get();
        var c_allergens = $('.c_allergens:checkbox:checked').map(function() {
            return this.value;
        }).get();
        var c_confirm_dieteries = $('.c_confirm_dieteries:checkbox:checked').map(function() {
            return this.value;
        }).get();
            // console.log(c_dietaries,c_allergens,c_confirm_dieteries);

        if(c_dietaries.length == 0){
            $('.c_dietaries').focus();
            Notification('Please select dietary restrictions.',"error",2000);
            return;
        }
        if(c_allergens.length == 0){
            $('.c_allergens').focus();
            Notification('Please select allergens.',"error",2000);
            return;
        }
        if(c_confirm_dieteries.length == 0){
            $('.c_confirm_dieteries').focus();
            Notification('Please confirm Dietary and Allergens Restrictions.',"error",2000);
            return;
        }
        $('#adddietryrestrictions').modal('hide');
        $('.adddietryrestrictions').modal('hide');

        if($('#pc_page').val() != undefined){
            $('#guestCount').modal('show');
        }
    });
    

    $(document).on('click', "#pc_next", async function () {
        if(!$('#emirate_id').val()){
            Notification('Please select Emirate',"error",2000);
            return;
        }
        if(!$('#number_of_guest').val()){
            Notification('Please select no. of guests',"error",2000);
            return;
        }
        await loadPrivateChefDates();
        $('#home_filterChef').modal('hide')
        $('#home_addDateCont').modal('show')
        return
    });

    $(document).on('click', "#proceed", async function () {
        if(!$('#pc_date').val()){
            Notification('Please select date',"error",2000);
            return;
        }
        if(!$('#pc_start_time').val()){
            Notification('Please select start time',"error",2000);
            return;
        }
        await loadPrivateChef();
        $('#addDateTime').modal('hide')

    });
    $(document).on('click', ".flexible", async function () {
        await loadPrivateChef();
        $('#home_addDateCont').modal('hide')
        $('#addDateTime').modal('hide')
    });

    const loadPrivateChefDates = async () => {
        const emirate_id = $('#emirate_id').val();
        const number_of_guest = $('#number_of_guest').val();
        const SEND_URL = document.getElementById("get_chefs_dates") ? 
            document.getElementById("get_chefs_dates").value
                    +'?emirate_id='+emirate_id
                    +'&number_of_guest='+number_of_guest
                    +'&web=true'
            : '';
        if (emirate_id && number_of_guest) {
            $('#overlayer').fadeIn();
            $('.content').fadeOut();
            const Response = await SendRequest(`${SEND_URL}`, "GET", {});
            $('#overlayer').fadeOut();
            $('.content').fadeIn();
            // console.log(Response.data.Dates_only);
            if (Response.status == 'Success') {
                const fp = flatpickr(".flatpickr-inline", {
                    enable: Response.data.Dates_only,
                    dateFormat: "d-m-Y",
                    inline: true,
                    defaultDate: [],
                    minDate: "today"
                });
            }
        }
    };
    const loadPrivateChef = async () => {
        const emirate_id = $('#emirate_id').val();
        const number_of_guest = $('#number_of_guest').val();
        const pc_date = $('#pc_date').val();
        const pc_start_time = $('#pc_start_time').val();
        const hours_count = $('#hours_count').val();
        const SEND_URL = document.getElementById("get_private_chef_list") ? 
            document.getElementById("get_private_chef_list").value
                    +'?emirate_id='+emirate_id
                    +'&number_of_guest='+number_of_guest
                    +'&date='+pc_date
                    +'&start_time='+pc_start_time
                    +'&hours_count='+hours_count
            : '';
        if (emirate_id && number_of_guest) {
            $('#overlayer').fadeIn();
            $('.content').fadeOut();
            const Response = await SendRequest(`${SEND_URL}`, "GET", {});
            $('#overlayer').fadeOut();
            $('.content').fadeIn();
            if (Response.status) {
                $("#home_pc_cef").html(Response.html);
            }
        }
    };


    $(document).on('click', ".checkout_proceed_form", async function () {
        $("#keyItems").modal('show');
        $("#guestCount").modal('hide');
    });
    $(document).on('click', "#menu_proceed", async function () {
        if(!$('#pc_date').val()){
            Notification('Please select date',"error",2000);
            return;
        }
        if(!$('#pc_start_time').val()){
            Notification('Please select start time',"error",2000);
            return;
        }
        $('.submit_add_services').click();
        $('#overlayer').fadeIn();
        $('.content').fadeOut();
        // $('#addDateTime').modal('hide');

    });
    $(document).on('click', ".submit_add_services", async function () {

        if(!$('#pc_date').val()){
            $('#addDateTime').modal('show');
            return;
        }
        if(!$('#pc_start_time').val()){
            $('#addDateTime').modal('show');
            return;
        }
        $("#checkout_proceed_form").submit();
    });

    $(document).on('click', ".set_no_of_course", async function () {
        await loadCustomCourse();
        // $('#Custom-Cusine').modal('hide')
        // $('#adddietryrestrictions').modal('show')
    });

    const loadCustomCourse = async () => {
        const no_of_course = $('#no_of_course').val();
        const SEND_URL = document.getElementById("get_no_of_course") ? 
            document.getElementById("get_no_of_course").value
                    +'?no_of_course='+no_of_course
                    +'&web=true'
            : '';
        if (no_of_course) {
            // $('#overlayer').fadeIn();
            // $('.content').fadeOut();
            const Response = await SendRequest(`${SEND_URL}`, "GET", {});
            // $('#overlayer').fadeOut();
            // $('.content').fadeIn();
            // console.log(Response);
            if (Response.status == 'Success') {
                $('#custom_guest_html').html(Response.html);
            }
        }
    };

    
    

    $(document).on('click', ".pc_apply_code", async function () {
        $('.pc_apply_code_input').val($('.pc_promocode').val())
        if($('.pc_wallet_amount_inp').val('')){
            $('.pc_remove_wallet_ballance').click();
        }
        if(!$('.pc_promocode').val()){
            Notification("Please Enter Coupon.", "error");
            return
        }
        await generatePCSummary();
        if($('#summary_discount').html()){
            $('.pc_remove_code').removeClass('d-none');
            $('.pc_apply_code').addClass('d-none');
            $('.pc_promocode').attr('disabled',true);
            // Notification("Coupon has been applied", "success",2000);
            Notification("Promo Code Discount Has Been Successfully Calculated", "success",2000);
        }else{
            $('.pc_promocode').attr('disabled',false);
            $('.pc_remove_code').addClass('d-none');
            $('.pc_apply_code').removeClass('d-none');
            Notification("No Coupon Found", "error");
        }
    });
    $(document).on('click', ".pc_remove_code", async function () {
        $('.pc_remove_wallet_ballance').click();
        $('.pc_promocode').val('')
        $('.pc_promocode').attr('disabled',false);
        $('.pc_apply_code_input').val('')
        $('.pc_apply_code').removeClass('d-none');
        $('.pc_remove_code').addClass('d-none');
        // await generatePCSummary();

    });

    $(document).on('click', ".pc_add_wallet_ballance", async function () {
        let pc_wallet_amount = $('.pc_wallet_amount_inp').val();
        let pc_subtotal = $('#pc_summary_subtotal').data('price');
        if(!pc_wallet_amount){
            Notification("Please enter a value of available Wallet Tokens.", "error");
            return
        }
        // console.log(pc_subtotal , pc_wallet_amount)
        if(pc_subtotal < pc_wallet_amount){
        Notification("Please enter a value up to the total bill and/or available Wallet Tokens.", "error");
            return
        }
        $('.pc_checkout-wallet-amount').val(pc_wallet_amount)
        let pcResponse = await generatePCSummary();

        if(pcResponse.low_balance != undefined && pcResponse.low_balance ==1){
            $('.pc_wallet_amount_inp').attr('disabled',false);
            $('.pc_wallet_amount_inp').val('')
            $('.pc_checkout-wallet-amount').val('')
            $('.pc_add_wallet_ballance').removeClass('d-none');
            $('.pc_remove_wallet_ballance').addClass('d-none');
            Notification("Wallet Has Not Enough Funds", "error",2000);
        }else{
            $('.pc_remove_wallet_ballance').removeClass('d-none');
            $('.pc_add_wallet_ballance').addClass('d-none');
            $('.pc_wallet_amount_inp').attr('disabled',true);
        }

    });

    $(document).on('click', ".pc_remove_wallet_ballance", async function () {
        $('.pc_wallet_amount_inp').attr('disabled',false);
        $('.pc_wallet_amount_inp').val('')
        $('.pc_checkout-wallet-amount').val('')
        $('.pc_add_wallet_ballance').removeClass('d-none');
        $('.pc_remove_wallet_ballance').addClass('d-none');
        await generatePCSummary();

    });
        
    const generatePCSummary = async () => {

        const pc_promo_code = $('.pc_apply_code_input').val() ? $('.pc_apply_code_input').val() : '';
        var pc_wallet_balance = $('.pc_checkout-wallet-amount').val() ? $('.pc_checkout-wallet-amount').val() : 0;
        const SEND_URL = document.getElementById("get_summary_url") ? document.getElementById("get_summary_url").value+'?wallet_balance='+pc_wallet_balance+'&promo_code='+pc_promo_code : '';
        const pcResponse = await SendRequest(`${SEND_URL}`, "POST",  new FormData(document.querySelector("#pc_checkout_form")) );
        if (pcResponse) {
            $("#pc_checkout_summary").html(pcResponse);
        }
        if (pcResponse.status == 'Success') {
            $('#pc_checkout_summary').html(pcResponse.html);
        }
        return  pcResponse;
        
        // const checkout = document.querySelector(".checkout-form");
        // checkout.addEventListener('submit', async function (e) {
        //     e.preventDefault();

        // });

    };


    $(document).on('change', "#pc_address_id", async function () {
       let title = $('#pc_address_id option:selected').data('title');
       let address = $('#pc_address_id option:selected').data('address');
       let latitude = $('#pc_address_id option:selected').data('latitude');
       let longitude = $('#pc_address_id option:selected').data('longitude');
       let address_type = $('#pc_address_id option:selected').data('address_type');
       let appartment_no = $('#pc_address_id option:selected').data('appartment_no');
       let building_no = $('#pc_address_id option:selected').data('building_no');
       let street_name = $('#pc_address_id option:selected').data('street_name');
       let landmark = $('#pc_address_id option:selected').data('landmark');
        $('.landmark').hide();

        $('#address_type').val();
        $('#appartment_no').val();
        $('#building_no').val();
        $('#street_name').val();
        $('#landmark').val();
        // $('#location').val();
        // $('#lat').val();
        // $('#long').val();

        $('#address_type').val(address_type);
        $('#appartment_no').val(appartment_no);
        $('#building_no').val(building_no);
        $('#street_name').val(street_name);
        $('#landmark').val(landmark);
        if(address_type =='others'){
            $('.landmark').show();
        }
        $('#title').val(title);
        // $('#location').val(address);
        // $('#lat').val(latitude);
        // $('#long').val(longitude);
    });


    $(document).on('click', ".get_address", async function (e) {
        let id = $(this).data('id');
        await get_address(id);

    });
    $(document).on('change', ".address_type", async function (e) {
        let address_type = $(this).val();
        
        $('.landmark').hide();

        if(address_type =='others'){
            $('.landmark').show();
        }
        $('#title').val($('#landmark').val() ?? address_type);
        // $('#location').val(address);
        // $('#lat').val(latitude);
        // $('#long').val(longitude);
    });

     const get_address = async (id) => {
        const SEND_URL = document.getElementById("load_address_form") ? 
        document.getElementById("load_address_form").value
                +'?id='+id
                // +'&web=true'
        : '';
        $('#overlayer').fadeIn();
        $('.content').fadeOut();
        const Response = await SendRequest(`${SEND_URL}`, "get", {});
        $('#overlayer').fadeOut();
        $('.content').fadeIn();
        if (Response.status) {
            $('#address_form').html(Response.html);
            $('#addressmodal').modal('show');
        }

    };

const user_add_address = document.querySelector("#user_add_address");
    if (user_add_address) {
        user_add_address.addEventListener('submit', async function (e) {
            e.preventDefault();
            $('#address').val($('#location').val());
            if (!this.location.value){
                $('#location').focus();
                return Notification("Enter the location", "error",2000);
            };
            
            if (!this.appartment_no.value){
                $('#appartment_no').focus();
                return Notification("Enter the appartment number", "error",2000);
            };
            if (!this.building.value){
                $('#building_no').focus();
                return Notification("Enter the building number", "error",2000);
            };
            if (!this.street.value){
                $('#street_name').focus();
                return Notification("Enter the street name", "error",2000);
            };

            try {
                SubmitAction(user_add_address, "TRUE");
                $('#overlayer').fadeIn();
                $('.content').fadeOut();
                const SEND_URL = this.send_url.value;
                const Response = await SendRequest(
                    `${SEND_URL}`,
                    "POST",
                    new FormData(this)
                );
                // console.log(Response)
                if(Response.status == 'Fail'){
                    $('#overlayer').fadeOut();
                    $('.content').fadeIn();
                    Notification(Response.message,"error",2000);
                    return
                }
                if(Response.status == 'Success'){
                    $('#overlayer').fadeOut();
                    $('.content').fadeIn();
                    Notification(Response.message, "success",2000);
                    this.reset();
                    window.location.reload();
                    return
                }
                
                if (Response.trim() !== "Success") return Notification(Response,"error",2000);

            } catch (error) {
                // console.log(error);
            } finally {
                setTimeout(() => {
                    SubmitAction(user_add_address, "FALSE");
                }, 500);
            }
        });
    }
    
    



}
