var InstagramToken = 'IGQVJWa2pyUWhNV0l0R2xTNlJEd3cwUURQMnlmbmw1ZAmdIRjF3ckF1c0xVdnA1YnV2TzFsbEJRWTFUWWhmZA0U3OWZAFVk43RjdTVGo5S3gzcGI3SVRtYnFNZAUhHVHQ4WTlDRTZAVVXRBZAnRMMFBzWl9ZAYgZDZD';
var feed = new Instafeed({
    accessToken: InstagramToken,
    template:  '<div class="col-md-3 col-xs-4 col-6" style="padding: 5px;"><a href="{{link}} {{media_type}}" class="insta_{{model.media_type}} item-link"><i class="icon"></i><img class="img-insta" style="width: 100%; object-fit: cover;" title="{{caption}}" src="{{image}}" /></a></div>',
    limit: 8
});
feed.run();