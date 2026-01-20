import SubmitAction from "../utilities/SubmitAction.js";
import Validation from '../utilities/Validation.js';
import SendRequest from "../utilities/Axios.js";
import Notification from "../utilities/notification.js";
export default () => {
    const RegisterForm = document.querySelector(".user-register");
    if (RegisterForm) {
        RegisterForm.addEventListener('submit', async function(e){
            e.preventDefault();
            SubmitAction(RegisterForm, "TRUE");

            try{
                const first_name = this.first_name;
                const last_name = this.last_name;
                const email = this.email;
                const phoneNumber = this.phone;
                const password = this.password;
                const cpassword = this.conf_password;
                const user_id = this.user_id;

                let fileds_to_validate = [first_name, last_name, email, phoneNumber];

                if(!user_id)
                {
                    fileds_to_validate = [...fileds_to_validate, password, cpassword];
                }
                if (
                    Validation(...fileds_to_validate)
                ) {
                    if (!user_id && phoneNumber.value.length < 6 || phoneNumber.value.length > 12) {
                        return Notification(
                            "Phone number length should be 6-12 digits"
                        );
                    }
                    function isValid(input) {
                        var reg = /^[^%\s]{8,}/;
                        var reg2 = /[a-zA-Z]/;
                        var reg3 = /[0-9]/;
                        return reg.test(input) && reg2.test(input) && reg3.test(input);
                    }
                    if (!user_id && !isValid(password.value))
                        return Notification(
                            "Password must be alphanumeric and at least 6 characters long."
                        );

                    if (!user_id && password.value != cpassword.value)
                        return Notification(
                            "Password and Confirm Password is not matched"
                        );
                    const SEND_URL = this.send_url.value;
                    const Response = await SendRequest(
                        `${SEND_URL}`,
                        "POST",
                        new FormData(this)
                    );

                    if(Response.status == '1') {
                        // $('#messagealert').html(Response.message);
                        $('#userid').val(Response.user_id);
                        $('#otpModal').modal('show');
                        $('.otpinput').val('');
                        //Notification(Response.message,'success')
                        // return (window.location = Response.redirect_url);
                    }
                    else
                    {
                      $('#messagealert').html(Response.message);
                      $('#alertsuccess').modal('show');  
                    }

                    if(Response.status !== '1') return Notification(Response.message);

                }
            }catch(error){
                console.log(error);
            }finally{
                setTimeout(() => {
                    SubmitAction(RegisterForm, "FALSE");
                }, 500);
            }
        });
    }
}
