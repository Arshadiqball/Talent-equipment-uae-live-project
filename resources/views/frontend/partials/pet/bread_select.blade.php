

<select name="breed_id" id="breed_id" class="form-select js-example-basic-single custom-select _breed_id_ " data-placeholder="Select Breed">
	<option value="">Select Breed</option>
	@foreach($breads as $bread)
		<option value="{{$bread->id}}" {{isset($pet) && $pet->breed_id == $bread->id ? 'selected' : ''}}>{{$bread->name}}</option>
	@endforeach
</select>