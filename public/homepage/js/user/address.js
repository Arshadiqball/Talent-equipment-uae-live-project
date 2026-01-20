import SubmitAction from "../utilities/SubmitAction.js";
import Validation from '../utilities/Validation.js';
import SendRequest from "../utilities/Axios.js";
import Notification from "../utilities/notification.js";

export default () => {

    const add_update_address = document.querySelector("#address_form");
    if (add_update_address) {
        add_update_address.addEventListener('submit', async function (e) {
            e.preventDefault();
            try {
                SubmitAction(add_update_address, "TRUE");
                $('#overlayer').fadeIn();
                $('.content').fadeOut();
                const SEND_URL = this.send_url.value;
                const Response = await SendRequest(
                    `${SEND_URL}`,
                    "POST",
                    new FormData(this)
                );
                if(Response.status == '1'){
                    $('#overlayer').fadeOut();
                    $('.content').fadeIn();
                    $('#messagealert').html(Response.message);
                    $('#alertsuccess').modal('show');
                    //Notification(Response.message,"success",2000);
                    if($('#current_route').val() == 'checkout'){
                        $('.check_addresses').html(Response.addresses_view)
                        $('#addaddressmodal').modal('hide');
                    }else{
                        window.setTimeout(function() {
                        window.location.href = Response.url;
                       }, 1500);
                    }
                    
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
                    SubmitAction(add_update_address, "FALSE");
                }, 500);
            }
        });
    }
    const delete_address = document.querySelector("#address_delete_form");
    if (delete_address) {
        delete_address.addEventListener('submit', async function (e) {
            e.preventDefault();
           
           const id = this.id;

            if (!Validation(id)) return false;
            try {
                SubmitAction(delete_address, "TRUE");
                $('#overlayer').fadeIn();
                $('.content').fadeOut();
                const SEND_URL = this.send_url.value;
                const Response = await SendRequest(
                    `${SEND_URL}`,
                    "POST",
                    new FormData(this)
                );
                if(Response.status == '1'){
                    $('#overlayer').fadeOut();
                    $('.content').fadeIn();
                    $('#alertmodal').modal('hide');
                    $('#messagealert').html(Response.message);
                    $('#alertsuccess').modal('show');
                    //Notification(Response.message,"success",2000);
                    window.setTimeout(function() {
                        window.location.reload();
                       }, 1000);
                    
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
                    SubmitAction(delete_address, "FALSE");
                }, 500);
            }
        });
    }
    const set_default_form = document.querySelector("#set_default_form");
    if (set_default_form) {
        set_default_form.addEventListener('submit', async function (e) {
            e.preventDefault();
           
           
            try {
                SubmitAction(set_default_form, "TRUE");
                $('#overlayer').fadeIn();
                $('.content').fadeOut();
                const SEND_URL = this.send_url.value;
                const Response = await SendRequest(
                    `${SEND_URL}`,
                    "POST",
                    new FormData(this)
                );
                if(Response.status == '1'){
                    $('#overlayer').fadeOut();
                    $('.content').fadeIn();
                    $('#shareModal').modal('hide');
                    $('#messagealert').html(Response.message);
                    $('#alertsuccess').modal('show');
                    //Notification(Response.message,"success",2000);
                    window.location.href = Response.url;
                    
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
                    SubmitAction(set_default_form, "FALSE");
                }, 500);
            }
        });
    }
    $(document).on('click', ".delete_address_icon", async function () {
        let send_url = $(this).data('del');
        let id = $(this).data('id');
        $('#address_del_id').val(id);
        $('.confirm_delete_button').attr('form','address_delete_form');
        $('#alertmodal').modal('show');
    });
    $(document).on('click', ".set_default_icon", async function () {
        let id = $(this).data('id');
        console.log(id);
        $('#set_default_id').val(id);
        $('.confirm_button').attr('form','set_default_form');
        $('#confirmModal').modal('show');
    });


}
