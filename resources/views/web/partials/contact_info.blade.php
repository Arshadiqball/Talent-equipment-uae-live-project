@php $settings = \App\Models\ContactUsSetting::get()->first(); @endphp	
<div class="row">
	<div class="info-column col-lg-12">
		<div class="icon-box">
			<div class="icon"><span class="fas fa-envelope"></span></div>
			<h3>Mail Information</h3>
			<ul>
				<li>{{$settings->email}}</li>
			</ul>
		</div>
	</div>
	<div class="info-column col-lg-12">
		<div class="icon-box">
			<div class="icon"><span class="fas fa-map-marker-alt"></span></div>
			<h3>Our Main Office Address</h3>
			<ul>
				<li>{{$settings->location}}</li>
			</ul>
		</div>
	</div>
	<div class="info-column col-lg-12">
		<div class="icon-box">
			<div class="icon"><span class="fas fa-phone"></span></div>
			<h3>Call Us Now</h3>
			<ul>
				<li>{{$settings->more_mobile_numbers}}</li>
			</ul>
		</div>
	</div>
</div>