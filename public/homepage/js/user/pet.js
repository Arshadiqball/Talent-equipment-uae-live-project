import SubmitAction from "../utilities/SubmitAction.js";
import Validation from '../utilities/Validation.js';
import SendRequest from "../utilities/Axios.js";
import Notification from "../utilities/notification.js";

export default () => {

    const add_update_pet = document.querySelector("#pet_form");
    if (add_update_pet) {
        add_update_pet.addEventListener('submit', async function (e) {
            e.preventDefault();
           
           const bread_id = this.bread_id;

            if (!Validation(bread_id)) return false;
            try {
                SubmitAction(add_update_pet, "TRUE");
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
                    SubmitAction(add_update_pet, "FALSE");
                }, 500);
            }
        });
    }
    const delete_pet = document.querySelector("#pet_delete_form");
    if (delete_pet) {
        delete_pet.addEventListener('submit', async function (e) {
            e.preventDefault();
           
           const id = this.id;

            if (!Validation(id)) return false;
            try {
                SubmitAction(delete_pet, "TRUE");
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
                    SubmitAction(delete_pet, "FALSE");
                }, 500);
            }
        });
    }
    const pet_share_form = document.querySelector("#pet_share_form");
    if (pet_share_form) {
        pet_share_form.addEventListener('submit', async function (e) {
            e.preventDefault();
           
           const email = this.email;

            if (!Validation(email)) return false;
            try {
                SubmitAction(pet_share_form, "TRUE");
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
                    SubmitAction(pet_share_form, "FALSE");
                }, 500);
            }
        });
    }
    $(document).on('click', ".delete_pet_icon", async function () {
        let send_url = $(this).data('del');
        let id = $(this).data('id');
        let shared = $(this).data('shared');
        $('#pet_del_id').val(id);
        $('#pet_shared').val(shared);
        $('.confirm_delete_button').attr('form','pet_delete_form');
        $('#alertmodal').modal('show');
    });
    $(document).on('click', ".share_pet_icon", async function () {
        let id = $(this).data('id');
        $('#pet_share_id').val(id);
        $('.confirm_share_button').attr('form','pet_share_form');
        $('#shareModal').modal('show');
    });

    $(document).on('change', "#species", async function () {
        await get_breed()
        
    });

    const get_breed = async () => {
        let species = $('#species').val();
        const SEND_URL = document.getElementById("get_breed_url") ? document.getElementById("get_breed_url").value+'?species='+species : '';
        if (species && SEND_URL) {
            const Response = await SendRequest(`${SEND_URL}`, "get", {});
                $('._breed_id').html('');
            if (Response) {
                console.log(Response);
                $('._breed_id').html(Response);
                $('._breed_id').trigger('change');
                $('._breed_id_').niceSelect();
            }
        }
    }


}
