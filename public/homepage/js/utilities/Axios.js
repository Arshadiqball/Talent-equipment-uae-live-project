export default async (url, method, data) => {
    const ResponseData = await axios({
        url: url,
        method: method,
        data: data,
        headers: {"X-CSRF-TOKEN": $('meta[name="csrf-token"]').attr("content")},
    });
    console.log(url, method, data);
    return ResponseData.data;
}