import SubmitAction from "../utilities/SubmitAction.js";
import Validation from '../utilities/Validation.js';
import SendRequest from "../utilities/Axios.js";
import Notification from "../utilities/notification.js";

export default () => {

    const forgotPasswordForm_ = document.querySelector("#forgot-password-form_");
    if (forgotPasswordForm_) {
        forgotPasswordForm_.addEventListener('submit', async function (e) {
            e.preventDefault();
            const email = this.email;

            if (!Validation(email)) return false;

            try {
                SubmitAction(forgotPasswordForm_, "TRUE");
                const SEND_URL = this.send_url.value;
                const Response = await SendRequest(
                    `${SEND_URL}`,
                    "POST",
                    new FormData(this)
                );
                if (Response.status == '1') {
                    $('#messagealert').html(Response.message);
                    $('#alertsuccess').modal('show');
                    //Notification(Response.message,'success')
                     $("#forgotpass").modal("hide");
                     $("#forgotpass").removeClass("in");
                     $(".modal-backdrop").remove();
                     $("body").removeClass("modal-open");
                     $("body").css("padding-right", "");
                     $("#forgotpass").hide();
                     window.location.href = Response.oData.redirect_url;
                    return
                }
                else
                {
                    $("#forgotpass").modal('hide');
                    $('#messagealert').html(Response.message);
                    $('#alertsuccess').modal('show');
                }
                

            } catch (error) {
                console.log(error);
            } finally {
                setTimeout(() => {
                    SubmitAction(forgotPasswordForm_, "FALSE");
                }, 500);
            }
        });
    }

    // $(".back_btn").click(function(){
    //      let activeStep = $(".stepwizard-step.active").data('count');
    //      $(`#step-${activeStep}`).slideUp();
    //      $(`#step-${activeStep-1}`).slideDown();
    //       $(`.stepwizard-step[data-count='${activeStep}']`).find("a").removeClass("btn-primary");
    //       $(`.stepwizard-step[data-count='${activeStep-1}']`).find("a").addClass("btn-primary").removeClass('btn-success');
    // });
}
