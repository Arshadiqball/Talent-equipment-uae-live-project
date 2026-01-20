import LOGIN_USER from "./user/login.js"
import REGISTER_USER from "./user/register.js"
// import EDIT_PROFILE from "./chef/edit-profile.js"
// import ChangePassword from "./chef/change-password.js";
import verifyOtp from "./user/verify_otp.js";
// import ORDERDETAILDIETARIES from "./order-detail-dietaries.js";
import FORGOTPASSWORD from "./user/forgot_password.js";
import CHECKOUT from "./user/checkout.js";
// import PChome from "./user/pc_home.js";
import CART from "./user/cart.js";
import PET from "./user/pet.js";

import ChangePassword from "./user/change-password.js";
import ResetPassword from "./user/reset-password.js";
import ChangeMobileNumber from "./user/change-mobile-number.js";
import TransferWallet from "./user/transfer-wallet.js";
import DOGGYPLAYTIME from "./user/doggy_play_time.js";
import SERVICES from "./user/services.js";
import ADDRESS from "./user/address.js";
import WISHLIST from "./user/wishlist.js"
import EditProfile from "./user/edit-profile.js";
import CONTACT from "./user/contact.js";


LOGIN_USER();
REGISTER_USER();
verifyOtp();
ChangePassword();
ResetPassword();
// PChome();

ChangeMobileNumber();
TransferWallet();
// EDIT_PROFILE();
// ChangePassword();
// ORDERDETAILDIETARIES();
FORGOTPASSWORD();
CHECKOUT();
CART();
PET();
DOGGYPLAYTIME();
SERVICES();
ADDRESS();
WISHLIST();
EditProfile();
CONTACT();
