import SubmitAction from "../utilities/SubmitAction.js";
import Validation from '../utilities/Validation.js';
import SendRequest from "../utilities/Axios.js";
import Notification from "../utilities/notification.js";
export default () => {
    const adminLogin = document.querySelector(".user-login");
    if (adminLogin) {
        adminLogin.addEventListener('submit', async function(e){
            e.preventDefault();
            SubmitAction(adminLogin, "TRUE");
            try{
                const email = this.email;
                const password = this.password;

                if (Validation(email, password)) {
                    const SEND_URL = this.send_url.value;
                    const Response = await SendRequest(`${SEND_URL}`, "POST", new FormData(this));
                    if(Response.status === '1') {
                        $('#messagealert').html("Login Successfully");
                        $('#alertsuccess').modal('show');
                        //Notification('Login Successfully','success')
                        location.reload(true);
                    };
                    if(Response.status !== '1')
                    {
                        $('#messagealert').html(Response.message);
                        $('#alertsuccess').modal('show');
                         //return Notification(Response.message);
                    }
                }
            }catch(error){
                console.log(error);
            }finally{
                setTimeout(() => {
                    SubmitAction(adminLogin, "FALSE");
                }, 500);
            }
        });
    }
}
