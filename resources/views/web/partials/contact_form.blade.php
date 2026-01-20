<form method="POST" class="for" id="contactForm" data-parsley-validate="true">
        @csrf
        <input type="hidden" value="{{ route('submit_contact') }}" id="send_url" name="send_url">
		<div class="row clearfix">                                    
			<div class="col-md-12 form-group">
				<input type="text" name="name" id="name" placeholder="Your Full Name*" required="">
				<i class="fas fa-user"></i>
			</div>

			<div class="col-md-12 form-group">
				<input type="email" name="email" id="email" placeholder="Your Emai*" required="">
				<i class="fas fa-envelope"></i>
			</div>
			
			<div class="col-md-12 form-group">
				
				<input type="text" maxlength="12" oninput="this.value=this.value.replace(/[^0-9]/g,'');" class="form-control" id="phone" name="mobile"  placeholder="Phone Number*" required="">
				<i class="fas fa-phone"></i>
			</div>
			<div class="col-md-12 form-group">
				<select class="selectpicker">
					<option value="1">Select a Service</option>
					<option value="1">Select a Service</option>
					<option value="1">Select a Service</option>
				</select>
				<i class="fas fa-cog"></i>
			</div>
			
			<div class="col-md-12 form-group">
				<textarea name="message" id="message" rows="10" placeholder="Your Message..."></textarea>
			</div>
			
		

			<div class="col-md-12 form-group">
				<button class="theme-btn btn-style-one" type="submit" name="submit-form"><span class="btn-title">Contact Us</span></button>
			</div>
		</div>
	</form>