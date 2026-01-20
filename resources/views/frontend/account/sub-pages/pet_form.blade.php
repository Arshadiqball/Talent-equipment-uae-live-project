<div class="title-flex mb-4">
    <h2>Add Pets</h2>
    <a href="{{route('user.my_pets')}}" class="back_btn"><i class="bx bx-chevron-left"></i>Back to My Pets</a>
</div>
<div class="add-your-pets-sec">
    <div class="container">
            <input type="hidden" value="{{ route('user.get_breed') }}" id="get_breed_url" name="get_breed_url">
         <form method="POST" class="form-pet" id="pet_form">
            @csrf
            <input type="hidden" value="{{ route('user.update_pet') }}" id="send_url" name="send_url">
            <input type="hidden" value="{{$pet->id}}" id="id" name="id">
            <div class="row">
                <div class="col-lg-12 col-md-12">
                    <div class="billing-details">
                        <div class="row">
                            <div class="col-lg-12 col-sm-12">
                                <div class="avatar-upload mx-auto">
                                    <div class="avatar-edit">
                                        <input type="file" id="imageUpload" name="image" accept=".png, .jpg, .jpeg" />
                                        <label for="imageUpload">
                                            <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 512 512">
                                                <path
                                                    d="M288 109.3V352c0 17.7-14.3 32-32 32s-32-14.3-32-32V109.3l-73.4 73.4c-12.5 12.5-32.8 12.5-45.3 0s-12.5-32.8 0-45.3l128-128c12.5-12.5 32.8-12.5 45.3 0l128 128c12.5 12.5 12.5 32.8 0 45.3s-32.8 12.5-45.3 0L288 109.3zM64 352H192c0 35.3 28.7 64 64 64s64-28.7 64-64H448c35.3 0 64 28.7 64 64v32c0 35.3-28.7 64-64 64H64c-35.3 0-64-28.7-64-64V416c0-35.3 28.7-64 64-64zM432 456a24 24 0 1 0 0-48 24 24 0 1 0 0 48z"
                                                />
                                            </svg>
                                        </label>
                                    </div>
                                    <div class="avatar-preview">
                                        <div id="imagePreview" style="background-image: url('{{$pet->image}}');"></div>
                                    </div>
                                </div>
                            </div>
                            <div class="col-lg-6 col-md-12">
                                <div class="form-group">
                                    <label>Enter Pet's Name</label>
                                    <div class="input-group">
                                        <input type="text" class="form-control" name="name" value="{{$pet->name}}" placeholder="Enter Pet's Name" required  />
                                    </div>
                                </div>
                            </div>
                            <div class="col-lg-6 col-md-12">
                                <div class="form-group custom-form-select">
                                    <label>Species</label>
                                    <!-- <input type="text" class="form-control"> -->
                                    <select name="species" id="species" class="form-select js-example-basic-single custom-select" data-placeholder="Select Species"  required>
                                        <option value="">Select Species</option>
                                        @foreach($species as $specie)
                                        <option value="{{$specie->id}}" {{$pet->species == $specie->id ? 'selected' : ''}}>{{$specie->name}}</option>
                                        @endforeach
                                    </select>
                                </div>
                            </div>
                            <div class="col-lg-6 col-md-12">
                                <div class="form-group custom-form-select">
                                    <label>Breed</label>
                                    <span class="_breed_id">
                                        @include('frontend.partials.pet.bread_select')
                                    </span >
                                </div>
                            </div>
                            <div class="col-lg-6 col-md-12">
                                <div class="form-group custom-form-select">
                                    <label>Sex</label>
                                    <!-- <input type="text" class="form-control"> -->
                                    <select name="sex" class="form-select js-example-basic-single custom-select" data-placeholder="Select Gender" required >
                                        <option value="">Select Sex</option>
                                        <option value="1" {{$pet->sex == 1 ? 'selected' : ''}}>Male</option>
                                        <option value="2" {{$pet->sex == 2 ? 'selected' : ''}}>Female</option>
                                        <option value="4" {{$pet->sex == 4 ? 'selected' : ''}}>Spayed Female</option>
                                        <option value="3" {{$pet->sex == 3 ? 'selected' : ''}}>Neutered Male</option>
                                    </select>
                                </div>
                            </div>
                            <div class="col-lg-6 col-md-12">
                                <div class="form-group custom-form-select">
                                    <label>Size</label>
                                    <!-- <input type="text" class="form-control"> -->
                                    <select name="size" class="form-select js-example-basic-single custom-select" data-placeholder="Select Gender" required >
                                        <option value="">Select</option>
                                        @foreach($size as $value)
                                        <option value="{{$value->id}}" {{$pet->size == $value->id ? 'selected' : ''}}>{{$value->name}}</option>
                                        @endforeach
                                    </select>
                                </div>
                            </div>
                            <div class="col-lg-6 col-md-12">
                                <div class="form-group">
                                    <div class="input-group date">
                                        <label for="datepicker">
                                            Birthdate
                                            <input type="text" id="datepicker" name="dob" value="{{$pet->dob ? date('d-m-Y',strtotime($pet->dob)) : ''}}" autocomplete="off" class="form-control date-picker" placeholder="dd-mm-yyyy"  required />
                                        </label>
                                    </div>
                                </div>
                            </div>
                            <div class="col-lg-6 col-md-12">
                                <div class="form-group">
                                    <label>Weight</label>
                                    <input type="number" name="weight" value="{{$pet->weight}}" class="form-control" placeholder="Enter weight Here" required />
                                </div>
                            </div>
                            <!-- <div class="col-lg-12 col-md-12">
                                <div class="form-group">
                                    <label>Food</label>
                                    <input type="text" name="food" value="{{$pet->food}}"  class="form-control" placeholder="Enter Food Details Here " />
                                </div>
                            </div> -->
                            <div class="col-lg-12 col-md-12">
                                <div class="form-group">
                                    <label>Add Additional Note Here</label>
                                    <textarea class="form-control" name="additional_notes" cols="30" rows="6" placeholder="Enter your note here.">{{$pet->additional_notes}}</textarea>
                                </div>
                            </div>
                        </div>
                        <button type="submit" class="default-btn mt-4"><span>Submit</span></button>
                        <!-- <a href="success.html" class="default-btn mt-4"><span>Submit</span></a> -->
                    </div>
                </div>
               
            </div>
        </form>
    </div>
</div>
