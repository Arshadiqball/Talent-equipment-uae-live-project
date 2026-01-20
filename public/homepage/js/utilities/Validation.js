import Notification from "./notification.js";

function smoothScroll(Element) {
    Element.scrollIntoView({
        behavior: "smooth", block: "center"
    });
}

export default (...Params) => {
    for (const Item of Params) {
        if (!Item) continue;
        if (Item?.value.trim().length === 0) {
            try {
                Item.style.borderColor = "red";
            } catch (e) {
            }
            try {
                Item.style.backgroundColor = "#ff000024";
            } catch (e) {
            }
            try {
                smoothScroll(Item)
            } catch (e) {
            }
            if (Item.nextElementSibling?.tagName === "SPAN" && Item.nextElementSibling.classList.contains("error-message")) {
                Item.nextElementSibling.textContent = 'This Field Is Required.';
            }
            if (Item.name)
                return Notification(Item.name + " is required", "warning");
        } else {
            try {
            Item.style.backgroundColor = "transparent";
            Item.style.borderColor = "#edf0f2";
            } catch (e) {

            }
        }
    }
    return true;
};
