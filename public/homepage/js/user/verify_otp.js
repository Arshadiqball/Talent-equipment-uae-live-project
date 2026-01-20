import SubmitAction from "../utilities/SubmitAction.js";
import Validation from '../utilities/Validation.js';
import SendRequest from "../utilities/Axios.js";
import Notification from "../utilities/notification.js";

export default () => {
    const OtpForm = document.querySelector("#otp-form");
    if (OtpForm) {
        OtpForm.addEventListener('submit', async function (e) {
            e.preventDefault();
            SubmitAction(OtpForm, "TRUE");

            try {
                const first = this.first;
                const second = this.second;
                const third = this.third;
                const fourth = this.fourth;

                if (
                    Validation(
                        first,
                        second,
                        third,
                        fourth,
                    )
                ) {

                    const SEND_URL = this.send_url.value;
                    const Response = await SendRequest(
                        `${SEND_URL}`,
                        "POST",
                        new FormData(this)
                    );
                    if(Response.message != undefined){
                        if(Response.status == '1') {
                            $('#messagealert').html("Registration success");
                            $('#alertsuccess').modal('show');
                            if(Response.redirect_url != undefined){
                                return (window.location = Response.redirect_url);
                            }
                            return;
                        }
                        else
                        {
                            $('#messagealert').html('Invalid OTP');
                            $('#alertsuccess').modal('show');
                        
                        };
                        

                    }
                    if (Response.success === 1) {
                        $('#messagealert').html(Response.msg);
                        $('#alertsuccess').modal('show');
                        if (Response.type === "reset") {
                            
                            return (window.location = Response.red_url);
                        } else {
                            $('#success-modal').modal('show');
                        }
                    }
                   
                    //if (Response.success !== 1) return Notification(Response.msg);
                }
            } catch (error) {
                console.log(error);
            } finally {
                setTimeout(() => {
                    SubmitAction(OtpForm, "FALSE");
                }, 500);
            }
        });
    }
}
