@extends("admin.template.layout")

@section("header")
    <link rel="stylesheet" type="text/css" href="{{asset('')}}admin-assets/plugins/table/datatable/datatables.css">
    <link rel="stylesheet" type="text/css" href="{{asset('')}}admin-assets/plugins/table/datatable/custom_dt_customer.css">
@stop


@section("content")

<style>
    #example2_info{
        display: none
    }
</style>
<div class="card mb-5">
    @if(check_permission('service_quotes','Create'))
    
    @endif
    <div class="card-body">
        <div class="table-responsive">
            <form action="" method="get">
                <input type="hidden" value="{{$service}}" name="service">
                        <button type="submit" value="Export" name="excel" class="btn btn-warning mb-4 ml-2 btn-rounded">Export</button>
                        <a href="{{url('admin/report/service_quotes?service='.$service)}}" class="btn btn-primary mb-4 ml-2 btn-rounded">Clear</a>
                        </form>
        <table class="table table-condensed table-striped" id="example2">
            <thead>
                <tr>
                <th>#</th>
                @if($service == 5)
                <th>Booking No.</th>
                @else
                <th>Quote No.</th>
                @endif
                <th>Customer</th>
                <th>Phone</th>
                @if($service == 1)
                <th>Doctor</th>
                <th>Appointment Type</th>
                @endif
                 @if($service == 2)
                <th>Groomer</th>
                @endif
                <th>Status</th>
                <th>Created</th>
                
                </tr>
            </thead>
            <tbody>
                <?php $i=0; ?>
                @foreach($datamain as $datarow) 
                    <?php
                   $ordernumber = config('global.quote_prefix').date(date('Ymd', strtotime($datarow->created_at))).$datarow->id; 
                     $i++ ?>
                    <tr>
                        <td>{{$i}}</td>
                        <td>{{$ordernumber}}</td>
                        <td>
                            {{$datarow->customer}}
                        </td>
                        <td>
                            {{$datarow->dial_code}} {{$datarow->phone}}
                        </td>
                        @if($service == 1)
                         <td>{{$datarow->doctor->name??''}}r</td>
                         <td>{{$datarow->appointment_types->name??''}}r</td>
                       @endif
                       @if($service == 2)
                         <td>{{$datarow->groomer->name??''}}r</td>
                       @endif
                        <td>{{service_status($datarow->status)}}

                            @if($datarow->status == config('global.service_quote_sent'))
                            <br>
                            <small>Quote Price : {{$datarow->quote_price}}</small>
                            @endif
                            <br>
                            @if($datarow->service_id == 5)
                            <small>Booking  Price : {{config('global.default_currency_code')}} {{$datarow->grand_total}}</small>
                            @endif
                        </td>
                    
                       
                        <td>{{web_date_in_timezone($datarow->created_at,'d-M-Y h:i A')}}</td>
                      
                        
                    </tr>
                @endforeach
            </tbody>
        </table>
        </div>
    </div>
</div>
@stop

@section("script")
<script src="{{asset('')}}admin-assets/plugins/table/datatable/datatables.js"></script>
<script>
$('#example2').DataTable({
      "paging": true,
      "searching": true,
      "ordering": true,
      "info": true,
      "autoWidth": true,
      "responsive": true,
    });
    </script>
    <script>
        App.initFormView();
        $('body').off('submit', '#admin-form');
        $('body').on('submit', '#admin-form', function(e) {
            e.preventDefault();
            var $form = $(this);
            var formData = new FormData(this);
            $(".invalid-feedback").remove();

            App.loading(true);
            $form.find('button[type="submit"]')
                .text('Saving')
                .attr('disabled', true);

            $.ajax({
                type: "POST",
                enctype: 'multipart/form-data',
                url: $form.attr('action'),
                data: formData,
                processData: false,
                contentType: false,
                cache: false,
                dataType: 'json',
                timeout: 600000,
                success: function(res) {
                    App.loading(false);

                    if (res['status'] == 0) {
                        if (typeof res['errors'] !== 'undefined') {
                            var error_def = $.Deferred();
                            var error_index = 0;
                            jQuery.each(res['errors'], function(e_field, e_message) {
                                if (e_message != '') {
                                    $('[name="' + e_field + '"]').eq(0).addClass('is-invalid');
                                    $('<div class="invalid-feedback">' + e_message + '</div>')
                                        .insertAfter($('[name="' + e_field + '"]').eq(0));
                                    if (error_index == 0) {
                                        error_def.resolve();
                                    }
                                    error_index++;
                                }
                            });
                            error_def.done(function() {
                                var error = $form.find('.is-invalid').eq(0);
                                $('html, body').animate({
                                    scrollTop: (error.offset().top - 100),
                                }, 500);
                            });
                        } else {
                            var m = res['message'];
                            App.alert(m, 'Oops!');
                        }
                    } else {
                        App.alert(res['message']);
                        setTimeout(function() {
                            window.location.href = App.siteUrl('/admin/service_quotes');
                        }, 1500);
                    }

                    $form.find('button[type="submit"]')
                        .text('Save')
                        .attr('disabled', false);
                },
                error: function(e) {
                    App.loading(false);
                    $form.find('button[type="submit"]')
                        .text('Save')
                        .attr('disabled', false);
                    App.alert(e.responseText, 'Oops!');
                }
            });
        });


    </script>
@stop