import SubmitAction from "../utilities/SubmitAction.js";
import Validation from '../utilities/Validation.js';
import SendRequest from "../utilities/Axios.js";
import Notification from "../utilities/notification.js";

export default () => {
    const wishlist_form = document.querySelector("#wishlist_form");
    if (wishlist_form) {
        wishlist_form.addEventListener('submit', async function (e) {
            e.preventDefault();
           
            try {
                SubmitAction(wishlist_form, "TRUE");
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
                    if($('.added_to_wish').html() != undefined){
                        $('.added_to_wish').removeClass('bxs-heart')
                        $('.added_to_wish').removeClass('bx-heart');
                        if(Response.oData.liked == '1'){
                            $('.added_to_wish').addClass('bxs-heart');
                        }else{
                            $('.added_to_wish').addClass('bx-heart');
                        }
                    }else{
                        
                        window.location.href = like_url;
                        
                    }
                    // window.location.href = Response.url;
                    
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
                    SubmitAction(wishlist_form, "FALSE");
                }, 500);
            }
        });
    }
}
