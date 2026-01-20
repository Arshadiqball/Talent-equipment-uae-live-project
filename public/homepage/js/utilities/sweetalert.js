export default (CB, text = "You won't be able to revert this!", confirmButtonText = "Yes, delete it!") => {
    Swal.fire({
        title: "Are you sure?",
        text: text,
        icon: "warning",
        buttonsStyling: true,
        showCancelButton: true,
        customClass: {
            confirmButton: "btn btn-outline-primary",
            cancelButton: "btn btn-outline-accent btn-rounded",
        },
        backdrop: `rgb(0 0 0 / 80%)`,
        confirmButtonText: confirmButtonText,
    }).then((result) => {
        if (result.isConfirmed) {
            CB();
            // Swal.fire("Deleted!", "Record Has Been Deleted", "success");
        }
    });
}