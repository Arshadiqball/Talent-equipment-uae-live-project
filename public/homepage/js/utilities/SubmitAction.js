const isAdminPage = location.href.match("/admin/");
const SubmitType = isAdminPage ? "ADMIN" : "THEME";

export default (Form, Action) => {
    if(Form){
    const Submit = Form.querySelector('button[type="submit"]');
    if (SubmitType == "ADMIN") {
        if (Action == "TRUE") {
            document.querySelector(".loader")?.classList.remove("d-none");
        } else {
            document.querySelector(".loader")?.classList.add("d-none");
        }
    } else {
        if (Action == "TRUE") {
            document.querySelector(".loader")?.classList.remove("d-none");
        } else {
            document.querySelector(".loader")?.classList.add("d-none");
        }
    }
    }
    else{
        if (Action == "TRUE") {
            document.querySelector(".loader")?.classList.remove("d-none");

        } else {
            document.querySelector(".loader")?.classList.add("d-none");
        }
    }
};
