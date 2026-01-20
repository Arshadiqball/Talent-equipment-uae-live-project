import SubmitAction from "../utilities/SubmitAction.js";
import Validation from '../utilities/Validation.js';
import SendRequest from "../utilities/Axios.js";
import Notification from "../utilities/notification.js";

export default () => {

    const changeMobileNumber = document.querySelector("#change-mobile-number-form");

    if (changeMobileNumber) {
        let link = $('#link').val();
        changeMobileNumber.addEventListener('submit', async function (e) {
            e.preventDefault();
            const mobile = this.mobile;
            const dial_code = this.dial_code;

            if (!Validation(dial_code, mobile)) return false;

            try {
                SubmitAction(changeMobileNumber, "TRUE");
                const SEND_URL = this.send_url.value;
                const Response = await SendRequest(
                    `${SEND_URL}`,
                    "POST",
                    new FormData(this)
                );
                if (Response.status === 1) {
                    $('#messagealert').html(Response.message);
                    $('#alertsuccess').modal('show');
                    //Notification(Response.message, "success");
                    if(link){
                        window.location.href = link;
                    }else{
                        window.location.reload();
                    }
                    return
                }
                if (Response.status !== 1) return Notification(Response.message);

            } catch (error) {
                console.log(error);
            } finally {
                setTimeout(() => {
                    SubmitAction(changeMobileNumber, "FALSE");
                }, 500);
            }
        });
    }

}
