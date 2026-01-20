import SubmitAction from "../utilities/SubmitAction.js";
import Validation from '../utilities/Validation.js';
import SendRequest from "../utilities/Axios.js";
import Notification from "../utilities/notification.js";

export default () => {

    const changePasswordForm = document.querySelector("#change-password-form");

    if (changePasswordForm) {
        changePasswordForm.addEventListener('submit', async function (e) {
            e.preventDefault();
            const current_password = this.current_password;
            const new_password = this.new_password;
            const confirm_password = this.confirm_password;
            const send_url = this.send_url.value;

            if (!Validation(current_password, new_password, confirm_password)) return false;

            if(new_password.value !== confirm_password.value){
                return Notification("New password and confirm password does not match");
            }
            if(new_password.value === current_password.value){
                return Notification("New password and current password should not be same");
            }

            try {
                SubmitAction(changePasswordForm, "TRUE");
                const SEND_URL = this.send_url.value;
                const Response = await SendRequest(
                    `${SEND_URL}`,
                    "POST",
                    new FormData(this)
                );
                if (Response.status.trim() === "success") {
                    $('#messagealert').html('Password Has Been Changed Successfully.');
                    $('#alertsuccess').modal('show');
                    //Notification("Password Has Been Changed Successfully.", "success");
                    this.reset();
                    return
                }
                if (Response.status.trim() !== "success") return Notification(Response.message);

            } catch (error) {
                console.log(error);
            } finally {
                setTimeout(() => {
                    SubmitAction(changePasswordForm, "FALSE");
                }, 500);
            }
        });
    }

}
