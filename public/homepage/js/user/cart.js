import SubmitAction from "../utilities/SubmitAction.js";
import Validation from '../utilities/Validation.js';
import SendRequest from "../utilities/Axios.js";
import Notification from "../utilities/notification.js";

export default () => {

    const add_to_cart_form = document.querySelector("#add_to_cart_form");
    if (add_to_cart_form) {
        add_to_cart_form.addEventListener('submit', async function (e) {
            e.preventDefault();
           
            let max_qty = $('.max_qty').val();
            let qty_selection_input = $('.qty_selection_input').val();
            if(parseInt(qty_selection_input) > parseInt(max_qty)){
                Notification("Selected quantity is not avaiable", "error");
                return
            }

            try {
                SubmitAction(add_to_cart_form, "TRUE");
                $('#overlayer').fadeIn();
                $('.content').fadeOut();
                const SEND_URL = this.send_url.value;
                const Response = await SendRequest(
                    `${SEND_URL}`,
                    "POST",
                    new FormData(this)
                );
                if(Response.status == '1'){
                     // await  cart_count();
                     $('.cart_count').addClass('d-none');
                    if (Response.oData.cart_count > 0) {
                        $('.cart_count').removeClass('d-none');
                        $('.cart_count').html(Response.oData.cart_count);
                    }
                    $('#overlayer').fadeOut();
                    $('.content').fadeIn();
                    //Notification(Response.message,"success",2000);
                    
                    this.reset();
                    return
                }
                if(Response.message != undefined){
                    $('#overlayer').fadeOut();
                    $('.content').fadeIn();
                    Notification(Response.message,"error",2000);
                }
                
            } catch (error) {
                console.log(error);
            } finally {
                setTimeout(() => {
                    SubmitAction(add_to_cart_form, "FALSE");
                }, 500);
            }
        });
    }

    const checkout_form = document.querySelector("#checkout_form");
    if (checkout_form) {
        checkout_form.addEventListener('submit', async function (e) {
            e.preventDefault();
           
            // let max_qty = $('.max_qty').val();
            // let qty_selection_input = $('.qty_selection_input').val();
            // if(parseInt(qty_selection_input) > parseInt(max_qty)){
            //     Notification("Selected quantity is not avaiable", "error");
            //     return
            // }

            try {
                SubmitAction(checkout_form, "TRUE");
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
                    if(Response.oData.url) {
                        window.location.href = Response.oData.url;
                        this.reset();
                        return
                    } 
                    
                } else {
                    $('#messagealert').html(Response.message);
                      $('#alertsuccess').modal('show');  
                }
                if(Response.message != undefined){
                    $('#overlayer').fadeOut();
                    $('.content').fadeIn();
                    Notification(Response.message,"error",2000);
                }
                
            } catch (error) {
                console.log(error);
            } finally {
                setTimeout(() => {
                    SubmitAction(checkout_form, "FALSE");
                }, 500);
            }
        });
    }

    const loadVariantsDetails = async () => {
        var selected_variant = $('.click_variants:radio:checked').data('var_id');
        console.log(selected_variant);
        var product_id = $('#product_id').val();
        $('#product_variant_id').val(selected_variant);
        if(product_id){
            const SEND_URL = document.getElementById("products_variants_details") ? document.getElementById("products_variants_details").value+'?product_variant_id='+selected_variant+'&product_id='+product_id : '';
            if (selected_variant && SEND_URL) {
                const Response = await SendRequest(`${SEND_URL}`, "GET", {});
                if (Response) {
                    // let respo_html = create_slots_section(Response.filled_slots,Response.available_slots,Response.unknown_seats,Response.guests_booking)
                    $(".product_price").html(Response.product_price);
                    $(".qty_selection").html(Response.qty_selection);
                    $(".product_info").html(Response.product_info);
                    counter('#input-counter_1');
                    // $('.qty_selection_input_').attr('max',Response.product.stock_quantity);
                    // $('#input-counter_1').each(function() {
                    //     var spinner = jQuery(this),
                    //     input = spinner.find('input[type="text"]'),
                    //     btnUp = spinner.find('.plus-btn'),
                    //     btnDown = spinner.find('.minus-btn'),
                    //     min = input.attr('min'),
                    //     max = input.attr('max');
                    //     console.log(max);
                    //     btnUp.on('click', function() {
                    //         var oldValue = parseFloat(input.val());
                    //         if (oldValue >= max) {
                    //             var newVal = oldValue;
                    //         } else {
                    //             var newVal = oldValue + 1;
                    //         }
                    //         spinner.find("input").val(newVal);
                    //         spinner.find("input").trigger("change");
                    //     });
                    //     btnDown.on('click', function() {
                    //         var oldValue = parseFloat(input.val());
                    //         if (oldValue <= min) {
                    //             var newVal = oldValue;
                    //         } else {
                    //             var newVal = oldValue - 1;
                    //         }
                    //         spinner.find("input").val(newVal);
                    //         spinner.find("input").trigger("change");
                    //     });
                    // });
                }
            }
        }
    };
    function counter(cla = '.input-counter'){
        $(cla).each(function() {
            var spinner = jQuery(this),
            input = spinner.find('input[type="text"]'),
            btnUp = spinner.find('.plus-btn'),
            btnDown = spinner.find('.minus-btn'),
            min = input.attr('min'),
            max = input.attr('max');
            btnUp.on('click', function() {
                var oldValue = parseFloat(input.val());
                if (oldValue >= max) {
                    var newVal = oldValue;
                } else {
                    var newVal = oldValue + 1;
                }
                spinner.find("input").val(newVal);
                spinner.find("input").trigger("change");
            });
            btnDown.on('click', function() {
                var oldValue = parseFloat(input.val());
                if (oldValue <= min) {
                    var newVal = oldValue;
                } else {
                    var newVal = oldValue - 1;
                }
                spinner.find("input").val(newVal);
                spinner.find("input").trigger("change");
            });
        });
    }
    // const generateSummary = async () => {
    //     var selected_seats = $('.select_seat:checkbox:checked').map(function() {
    //         return this.value;
    //     }).get();

    //     var waiting_seat = $('.waiting_seat:checkbox:checked').map(function() {
    //         return this.value;
    //     }).get();

    //     let max_booking = $('#max_booking').val() ? parseInt($('#max_booking').val()) : 0;

    //     let selected_count =  (selected_seats.length  + waiting_seat.length);
    //     console.log(selected_count , max_booking);
    //     if(selected_count > max_booking ){
    //         Notification('You cannot select more than '+max_booking+' seats.',"error",2000);
    //         $(this).prop("checked", false)
    //         return
    //     }

    //     for (let i = 0; i < selected_seats.length; i++) {
    //         console.log(selected_seats);
    //     }
    //     const promo_code = $('.apply_code_input').val() ? $('.apply_code_input').val() : '';
    //     const date_selected = $('#date_selected').val();
    //     var wallet_balance = $('.checkout-wallet-amount').val() ? $('.checkout-wallet-amount').val() : 0;
    //     if (selected_seats) {
    //         const SEND_URL = document.getElementById("get_summary_url") ? document.getElementById("get_summary_url").value+'?date='+date_selected+'&count='+selected_seats.length+'&wallet_balance='+wallet_balance+'&promo_code='+promo_code : '';
    //         const Response = await SendRequest(`${SEND_URL}`, "GET", {});
    //         if (Response) {
    //             $("#checkout_summary").html(Response);
    //         }
    //     }

    // };

    $(document).on('click', ".click_variants", async function () {
        await loadVariantsDetails();
        // await generateSummary();
    });

    // const updateCart = async () => {
    //     var selected_variant = $('.click_variants:radio:checked').data('var_id');
    //     var product_id = $('#product_id').val();
    //     let quantity = $('.qty_selection_input').val();
    //     if(product_id){
    //         $('#add_to_cart_form').submit();
    //         const SEND_URL = document.getElementById("add_to_cart_url") ? document.getElementById("add_to_cart_url").value+'?product_variant_id='+selected_variant+'&product_id='+product_id+'&quantity='+quantity : '';
    //         if (selected_variant && SEND_URL) {
    //             const Response = await SendRequest(`${SEND_URL}`, "get", {});
    //             if (Response) {
    //                 console.log(Response);
                   
    //             }
    //         }
    //     }
    // };
    $(document).on('click', ".updatecart", async function () {

        let cart_id = $(this).data('cart_id');
        let type = $(this).data('type');
        let quantity = $('.qty_selection_input-'+cart_id).val();
        let max_qty = $(this).data('max');
        console.log(cart_id,type)
        if(parseInt(quantity) >= parseInt(max_qty)){
            Notification("Selected quantity is not avaiable","error",2000);
            return
        }
        
        const SEND_URL = document.getElementById("update_cart_url") ? document.getElementById("update_cart_url").value+'?cart_id='+cart_id+'&type='+type : '';
            if (cart_id && SEND_URL) {
                const Response = await SendRequest(`${SEND_URL}`, "get", {});
                if (Response) {
                    if(Response.status == '1'){
                        Notification(Response.message,'success',2000);
                    }else{
                        Notification(Response.message,"error",2000);
                    }
                    $('#cart_items').html(Response.cart_items);
                    $('#cart_summary').html(Response.cart_summary);
                   
                }
            }
    });

    $(document).on('click', ".deletecart", async function () {

        let cart_id = $(this).data('cart_id');
        const SEND_URL = document.getElementById("remove_cart_url") ? document.getElementById("remove_cart_url").value+'?cart_id='+cart_id : '';
            if (cart_id && SEND_URL) {
                const Response = await SendRequest(`${SEND_URL}`, "get", {});
                if (Response) {
                     await  cart_count();
                     $('#messagealert').html("Item has been removed");
                    $('#alertsuccess').modal('show');
                    //Notification("Item has been removed");
                    $('.cart_avaiable').removeClass('d-none');
                    $('.empty_cart').addClass('d-none');

                    if(Response.oData.cart_count == 0){
                        $('.cart_avaiable').addClass('d-none');
                        $('.empty_cart').removeClass('d-none');
                        $('#cart_summary').addClass('d-none');
                    }

                    $('#cart_items').html(Response.cart_items);
                    $('#cart_summary').html(Response.cart_summary);
                   
                }
            }
    });
    const cart_count = async () => {
        const SEND_URL = document.getElementById("cart_count_url") ? document.getElementById("cart_count_url").value : '';
        if (SEND_URL) {
            const Response = await SendRequest(`${SEND_URL}`, "get", {});
            $('.cart_count').addClass('d-none');
            if (Response.status && Response.oData > 0) {
                $('.cart_count').removeClass('d-none');
                $('.cart_count').html(Response.oData);
            }
        }
    }
    cart_count();

    $(document).on('click', ".apply_code", async function () {
        $('.apply_code_input').val($('.promocode').val())
        $('.remove_wallet_ballance').click();
        if(!$('.promocode').val()){
            Notification("Please Enter Coupon.", "error");
            return
        }
        await generateSummary();
        if($('#summary_discount').html()){
            $('.remove_code').removeClass('d-none');
            $('.apply_code').addClass('d-none');
            $('.promocode').attr('disabled',true);
            // Notification("Coupon has been applied", "success",2000);
            Notification("Promo Code Discount Has Been Successfully Calculated", "success",2000);
        }else{
            $('.promocode').attr('disabled',false);
            $('.remove_code').addClass('d-none');
            $('.apply_code').removeClass('d-none');
            Notification("No Coupon Found", "error");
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
            Notification('You cannot select more than '+max_booking+' seats.',"error",2000);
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
            Notification('You cannot select more than '+max_booking+' seats.',"error",2000);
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
        Notification("Please enter a value up to the total bill and/or available Wallet Tokens.", "error");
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
            Notification('Please enter first name.',"error",2000);
            return;
        }
        if(!g_last_name){
            $('#g_last_name').focus();
            Notification('Please enter last name.',"error",2000);
            return;
        }
        if(!g_mobile){
            $('#g_mobile').focus();
            Notification('Please enter mobile number.',"error",2000);
            return;
        }
        if(!g_email){
            $('#g_email').focus();
            Notification('Please enter email.',"error",2000);
            return;
        }

        if (isEmailValid(g_email) == false) {
            $('#g_email').focus();
            Notification('Please enter a valid email address.',"error",2000);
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
            Notification('Please select dietary restrictions.',"error",2000);
            return;
        }
        if(c_allergens.length == 0){
            $('.c_allergens'+$(this).data('id')).focus();
            Notification('Please select allergens.',"error",2000);
            return;
        }
        if(c_confirm_dieteries.length == 0){
            $('.c_confirm_dieteries').focus();
            Notification('Please confirm Dietary and Allergens Restrictions.',"error",2000);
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
