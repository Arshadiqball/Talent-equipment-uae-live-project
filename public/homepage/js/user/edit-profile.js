import SubmitAction from "../utilities/SubmitAction.js";
import Validation from '../utilities/Validation.js';
import SendRequest from "../utilities/Axios.js";
import Notification from "../utilities/notification.js";

export default () => {
    const profile_form = document.querySelector("#profile_form");
    if (profile_form) {
        profile_form.addEventListener('submit', async function (e) {
            e.preventDefault();
           
            try {
                SubmitAction(profile_form, "TRUE");
                $('#overlayer').fadeIn();
                $('.content').fadeOut();
                const SEND_URL = this.send_url.value;
                const Response = await SendRequest(
                    `${SEND_URL}`,
                    "POST",
                    new FormData(this)
                );
                if(Response.status == '1'){
                    $('#messagealert').html(Response.message);
                    $('#alertsuccess').modal('show');
                    //Notification(Response.message,"success",2000);
                    if($('#change_mobile').val()){
                        $('#profile_form').addClass('d-none');
                        $('.otp_change_div').removeClass('d-none');
                    }else{
                        // window.location.reload();
                        // this.reset();
                    }
                    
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
                    SubmitAction(profile_form, "FALSE");
                }, 500);
            }
        });
    }
    const otp_change_form = document.querySelector("#otp_change_form");
    if (otp_change_form) {
        otp_change_form.addEventListener('submit', async function (e) {
            e.preventDefault();
           
            try {
                SubmitAction(otp_change_form, "TRUE");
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
                    window.location.reload();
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
                    SubmitAction(otp_change_form, "FALSE");
                }, 500);
            }
        });
    }
}
