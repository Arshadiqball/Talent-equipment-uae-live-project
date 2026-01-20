import SubmitAction from "../utilities/SubmitAction.js";
import Validation from '../utilities/Validation.js';
import SendRequest from "../utilities/Axios.js";
import Notification from "../utilities/notification.js";

export default () => {

    const resetPasswordForm = document.querySelector("#reset-password-form");

    if (resetPasswordForm) {
        resetPasswordForm.addEventListener('submit', async function (e) {
            e.preventDefault();
            const password = this.password;
            const confirm_password = this.confirm_password;

            if (!Validation(password, confirm_password)) return false;
            
            try {
                SubmitAction(resetPasswordForm, "TRUE");
                const SEND_URL = this.send_url.value;
                const Response = await SendRequest(
                    `${SEND_URL}`,
                    "POST",
                    new FormData(this)
                );
                if (Response.status == 1) {
                    $('#messagealert').html('Password Changed successfully!');
                    $('#alertsuccess').modal('show');  
                    window.location.href = logout_url;
                }
                else
                {
                     $('#messagealert').html(Response.message);
                     $('#alertsuccess').modal('show');  
                }
              

            } catch (error) {
                console.log(error);
            } finally {
                setTimeout(() => {
                    SubmitAction(resetPasswordForm, "FALSE");
                }, 500);
            }
        });
    }

}
