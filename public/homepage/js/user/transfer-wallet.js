import SubmitAction from "../utilities/SubmitAction.js";
import Validation from '../utilities/Validation.js';
import SendRequest from "../utilities/Axios.js";
import Notification from "../utilities/notification.js";

export default () => {

    const walletTransferForm = document.querySelector("#wallet-transfer-form");

    if (walletTransferForm) {
        walletTransferForm.addEventListener('submit', async function (e) {
            e.preventDefault();
            const wallet_id = this.wallet_id;
            const amount = this.amount;

            if (!Validation(wallet_id, amount)) return false;

            try {
                SubmitAction(walletTransferForm, "TRUE");
                const SEND_URL = this.send_url.value;
                const Response = await SendRequest(
                    `${SEND_URL}`,
                    "POST",
                    new FormData(this)
                );
                if (Response.status === 1) {
                    Notification(Response.message, "success");

                    clevertap.event.push("Fund Transfer", {
                        "amount": amount,
                        "fcm_token": '',
                        "user_device_type":"website"
                    });

                   // window.location.reload();
                }
                if (Response.status !== 1) return Notification(Response.message);

            } catch (error) {
                console.log(error);
            } finally {
                setTimeout(() => {
                    SubmitAction(walletTransferForm, "FALSE");
                }, 500);
            }
        });
    }

}
