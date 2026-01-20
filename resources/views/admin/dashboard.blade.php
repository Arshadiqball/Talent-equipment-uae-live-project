@extends('admin.template.layout')
@section('header')
<link href="{{ asset('') }}admin-assets/assets/css/support-chat.css" rel="stylesheet" type="text/css" />
<link href="{{ asset('') }}admin-assets/plugins/maps/vector/jvector/jquery-jvectormap-2.0.3.css" rel="stylesheet"
   type="text/css" />
<link href="{{ asset('') }}admin-assets/plugins/charts/chartist/chartist.css" rel="stylesheet" type="text/css">
<link href="{{ asset('') }}admin-assets/assets/css/default-dashboard/style.css" rel="stylesheet" type="text/css" />

@stop
@section('content')
<style>
   .home-section footer {
   bottom: auto !important;
   }

   @media(min-width:992px){
      .custom-pr{
         padding-right: 5px;
      }
      .custom-pl{
         padding-left: 5px;
      }
   }
</style>
<div class="row">
   <div class="col-xl-2 col-lg-3 col-sm-6 mb-30">
      <a href="{{ url('admin/customers') }}" class="icon-card height-100 text-center align-items-center" style="height:100%; display: flex; flex-direction: column; justify-content: center; align-items: center; gap: 10px;">
         <div class="icon purple m-0">
               <i class="bx bx-user"></i>
         </div>
         <div class="content m-0">
               <h6 class="mb-0">Customers</h6>
         </div>
      </a>
      <!-- End Icon Cart -->
   </div>

  

  
   
   <div class="col-xl-2 col-lg-3 col-sm-6 mb-30">
      <a href="{{ url('admin/products') }}" class="icon-card height-100 text-center align-items-center" style="height:100%; display: flex; flex-direction: column; justify-content: center; align-items: center; gap: 10px;">
         <div class="icon orange m-0">
               <i class="bx bx-box"></i>
         </div>
         <div class="content m-0">
               <h6 class="mb-0">Inventory</h6>
         </div>
      </a>
      <!-- End Icon Cart -->
   </div>
   <div class="col-xl-2 col-lg-3 col-sm-6 mb-30">
      <a href="{{ url('admin/orders') }}" class="icon-card height-100 text-center align-items-center" style="height:100%; display: flex; flex-direction: column; justify-content: center; align-items: center; gap: 10px;">
         <div class="icon purple m-0">
               <i class="bx bx-cart"></i>
         </div>
         <div class="content m-0">
               <h6 class="mb-0">Orders</h6>
         </div>
      </a>
      <!-- End Icon Cart -->
   </div>
</div>
<div class="row">
   <div class="col-xl-5 col-lg-6 mb-4 custom-pr">
      <div class="card h-100">
         <div class="card-body p-2">
            <canvas id="piechart" width="600" height="400"></canvas>
         </div>
      </div>
   </div>
   <div class="col-xl-7 col-lg-6 mb-4 custom-pl">
      <div class="card h-100">
         <div class="card-body p-2">
            <canvas id="chart" width="600" height="400"></canvas>
         </div>
      </div>
   </div>
</div>
{{-- <div class="row d-none">
   <div class="col-lg-12 mb-4">
      
      <div class="tab-content mt-5" id="pills-tabContent">
         <div class="tab-pane fade" id="pills-vendors" role="tabpanel" aria-labelledby="pills-vendors-tab">
            <div class="card custom-card">
               <div class="row align-items-center">
                  <div class="col-lg-6">
                     <div class="">
                        <div class="mb-2">
                           <h6 class="text-xl">Lorem Ipsum</h6>
                           <p class="text-xxs mb-0">Lorem Ipsum is simply dummy text of the printing and
                              typesetting industry.
                           </p>
                        </div>
                        <div class="mb-0">
                           <h6 class="text-xl">Lorem Ipsum</h6>
                           <p class="text-xxs mb-0">Lorem Ipsum is simply dummy text of the printing and
                              typesetting industry.
                           </p>
                        </div>
                     </div>
                  </div>
                  <div class="col-lg-6">
                     <div class="progress-circle">
                        <div role="progressbar" aria-valuenow="75" aria-valuemin="0" aria-valuemax="100"
                           style="--value: 75"></div>
                        <div role="progressbar" aria-valuenow="71" aria-valuemin="0" aria-valuemax="100"
                           style="--value: 71"></div>
                        <div role="progressbar" aria-valuenow="30" aria-valuemin="0" aria-valuemax="100"
                           style="--value: 30"></div>
                        <div role="progressbar" aria-valuenow="45" aria-valuemin="0" aria-valuemax="100"
                           style="--value: 45"></div>
                     </div>
                  </div>
               </div>
            </div>
         </div>
         <div class="tab-pane fade" id="pills-product" role="tabpanel" aria-labelledby="pills-product-tab">
            <div class="card custom-card">
               <div class="row align-items-center">
                  <div class="col-lg-6">
                     <div class="">
                        <div class="mb-2">
                           <h6 class="text-xl">Lorem Ipsum</h6>
                           <p class="text-xxs mb-0">Lorem Ipsum is simply dummy text of the printing and
                              typesetting industry.
                           </p>
                        </div>
                        <div class="mb-0">
                           <h6 class="text-xl">Lorem Ipsum</h6>
                           <p class="text-xxs mb-0">Lorem Ipsum is simply dummy text of the printing and
                              typesetting industry.
                           </p>
                        </div>
                     </div>
                  </div>
                  <div class="col-lg-6">
                     <div class="progress-circle">
                        <div role="progressbar" aria-valuenow="75" aria-valuemin="0" aria-valuemax="100"
                           style="--value: 75"></div>
                        <div role="progressbar" aria-valuenow="71" aria-valuemin="0" aria-valuemax="100"
                           style="--value: 71"></div>
                        <div role="progressbar" aria-valuenow="30" aria-valuemin="0" aria-valuemax="100"
                           style="--value: 30"></div>
                        <div role="progressbar" aria-valuenow="45" aria-valuemin="0" aria-valuemax="100"
                           style="--value: 45"></div>
                     </div>
                  </div>
               </div>
            </div>
         </div>
         <div class="tab-pane fade" id="pills-stores" role="tabpanel" aria-labelledby="pills-stores-tab">
            <div class="card custom-card">
               <div class="row align-items-center">
                  <div class="col-lg-6">
                     <div class="">
                        <div class="mb-2">
                           <h6 class="text-xl">Lorem Ipsum</h6>
                           <p class="text-xxs mb-0">Lorem Ipsum is simply dummy text of the printing and
                              typesetting industry.
                           </p>
                        </div>
                        <div class="mb-0">
                           <h6 class="text-xl">Lorem Ipsum</h6>
                           <p class="text-xxs mb-0">Lorem Ipsum is simply dummy text of the printing and
                              typesetting industry.
                           </p>
                        </div>
                     </div>
                  </div>
                  <div class="col-lg-6">
                     <div class="progress-circle">
                        <div role="progressbar" aria-valuenow="75" aria-valuemin="0" aria-valuemax="100"
                           style="--value: 75"></div>
                        <div role="progressbar" aria-valuenow="71" aria-valuemin="0" aria-valuemax="100"
                           style="--value: 71"></div>
                        <div role="progressbar" aria-valuenow="30" aria-valuemin="0" aria-valuemax="100"
                           style="--value: 30"></div>
                        <div role="progressbar" aria-valuenow="45" aria-valuemin="0" aria-valuemax="100"
                           style="--value: 45"></div>
                     </div>
                  </div>
               </div>
            </div>
         </div>
      </div>
   </div>
</div> --}}
{{-- <div class="row  mb-4">
   <div class="col-6">
      <div class="card custom-card">
         <div class="card-header "> <b style="color: black;">Latest Orders</b></div>
         <table class="table table-responsive recent-orders-table mb-0"
            style="max-height: 330px; overflow-y: scroll;">
            <thead>
               <tr>
                  <th scope="col" width="10%">Order ID</th>
                  <th scope="col" width="25%">Customer</th>
                  <th scope="col" width="25%">Order Date</th>
                  <th scope="col" width="15%">Total</th>
                  <th scope="col" width="15%">Status</th>
                  <th scope="col" width="10%">View</th>
               </tr>
            </thead>
            <tbody>
               @if($latest_orders->isEmpty())
               <tr>
                  <td colspan="6"> No Data</td>
               </tr>
               @endif
               @foreach ($latest_orders as $item)
               <tr>
                  <td><?php echo config('global.sale_order_prefix') . date(date('Ymd', strtotime($item->created_at))) . $item->order_id; ?></td>
                  <td>{{ $item->name ?? $item->customer_name }}</td>
                  <td>{{ web_date_in_timezone($item->booking_date, 'M d h:i A') }}</td>
                  <td>GBP {{ $item->grand_total }}</td>
                  <td><span class="badge badge-info"> {{ $item->status_text }}</span></td>
                  <td><a href="{{ url('admin/order_details/' . $item->order_id) }}"><span
                     class="badge badge-success"> Details</span></a></td>
               </tr>
               @endforeach
            </tbody>
         </table>
      </div>
   </div>
   <div class="col-6">
      <div class="card custom-card">
         <div class="card-header "> <b style="color: black;">Items Are Ready For Delivery</b></div>
         <table class="table table-responsive recent-orders-table mb-0"
            style="max-height: 330px; overflow-y: scroll;">
            <thead>
               <tr>
                  <th scope="col" width="10%">Order ID</th>
                  <th scope="col" width="40%">Product</th>
                  <th scope="col" width="25%">Order Date</th>
                  <th scope="col" width="15%">Total</th>
                  <th scope="col" width="10%">View</th>
               </tr>
            </thead>
            <tbody>
               @if($ready_for_delivery->isEmpty())
               <tr>
                  <td colspan="6"> No Data</td>
               </tr>
               @endif
               @foreach ($ready_for_delivery as $item)
               <tr>
                  <td><?php echo config('global.sale_order_prefix') . date(date('Ymd', strtotime($item->created_at))) . $item->order_id; ?></td>
                  <td>{{ $item->product_name }}</td>
                  <td>{{ web_date_in_timezone($item->booking_date, 'M d h:i A') }}</td>
                  <td>GBP {{ $item->total }}</td>
                  <td><a href="{{ url('admin/order_details/' . $item->order_id) }}"><span
                     class="badge badge-success"> Details</span></a></td>
               </tr>
               @endforeach
            </tbody>
         </table>
      </div>
   </div>
</div> --}}
{{-- <div class="row mb-4">
   <div class="col-lg-12">
      <div class="row">
         <div class="col-12">
            <div class="row">
               <div class="col-lg-6">
                  <div class="card custom-card">
                     <b style="color: black;">Order Product Statistics</b>
                     <div class="chart" style="position: relative; height: 35vh; overflow: hidden;">
                           @if(count($st_count) > 0)
                              <canvas id="orderschart"></canvas>
                           @else    
                              <div id="no-data">Nothing to display</div>
                           @endif
                     </div>
                  </div>
               </div>
              
            </div>
            <div class="row mt-4 d-none">
               <div class="col-lg-12">
                  <div class="card custom-card">
                     <div class="col-lg-12">
                        <b style="color: black;">Vendor Registration</b>
                        <ul class="nav justify-content-sm-end justify-content-center monthly-chart-tab nav-pills"
                           id="monthly-chart" role="tablist">
                           <li class="nav-item">
                              <a class="nav-link active" id="monthly-chart-weekly-tab" data-toggle="pill"
                                 href="#monthly-chart-weekly" role="tab"
                                 aria-controls="monthly-chart-weekly" aria-selected="true">Last 7 Days</a>
                           </li>
                           <li class="nav-item">
                              <a class="nav-link" id="monthly-chart-monthly-tab" data-toggle="pill"
                                 href="#monthly-chart-monthly" role="tab"
                                 aria-controls="monthly-chart-monthly" aria-selected="true">Monthly</a>
                           </li>
                           <li class="nav-item">
                              <a class="nav-link" id="monthly-chart-yearly-tab" data-toggle="pill"
                                 href="#monthly-chart-yearly" role="tab"
                                 aria-controls="monthly-chart-yearly" aria-selected="false">Yearly</a>
                           </li>
                        </ul>
                     </div>
                     <div class="tab-content" id="monthly-chartContent">
                        <div class="tab-pane fade show active" id="monthly-chart-weekly" role="tabpanel"
                           aria-labelledby="monthly-chart-weekly-tab">
                           <div class="v-pv-weekly" style="height: 300px; width: 100%; margin-top: 30px;">
                           </div>
                        </div>
                        <div class="tab-pane fade" id="monthly-chart-monthly" role="tabpanel"
                           aria-labelledby="monthly-chart-monthly-tab">
                           <div class="v-pv-monthly" style="height: 300px; width: 100%; margin-top: 30px;">
                           </div>
                        
                        </div>
                        <div class="tab-pane fade" id="monthly-chart-yearly" role="tabpanel"
                           aria-labelledby="monthly-chart-yearly-tab">
                           <div class="v-pv-yearly" style="height: 300px; width: 100%; margin-top: 30px;">
                           </div>
                          
                        </div>
                     </div>
                  </div>
               </div>
            </div>
            
         </div>
      </div>
   </div>
</div> --}}
</div>
@stop
@section('footer')
<script src="{{asset('')}}admin-assets/plugins/charts/chartist/chartist.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/Chart.js/3.9.1/chart.min.js"
   integrity="sha512-ElRFoEQdI5Ht6kZvyzXhYG9NqjtkmlkfYk0wr6wHxU9JEHakS7UJZNeml5ALk+8IKlU6jDgMabC3vkumRokgJA=="
   crossorigin="anonymous" referrerpolicy="no-referrer"></script>
<script src="https://cdn.jsdelivr.net/npm/chartjs-plugin-datalabels@2.0.0-rc"></script>
@stop
@section('script')
<script>
   var orderschartctx = document.getElementById("orderschart");
   var myChart = new Chart(orderschartctx, {
       type: 'doughnut',
       data: {
           labels: ['Pending', 'Accepted', 'Ready For Delivery', 'Dispatched', 'Delivered', 'Cancelled',
               'Return Pending', 'Returned', 'Return Rejected'
           ],
           datasets: [{
               label: '',
               data: [{{ $st_count['pending_count'] }}, {{ $st_count['accepted_count'] }},
                   {{ $st_count['ready_for_delivery_count'] }},
                   {{ $st_count['dispatched_count'] }}, {{ $st_count['delivered_count'] }},
                   {{ $st_count['cancelled_count'] }}, {{ $st_count['return_pending_count'] }},
                   {{ $st_count['returned_count'] }}, {{ $st_count['return_rejected_count'] }}
               ],
               backgroundColor: [
                   'rgba(202, 153, 67, 0.8)',
                   'rgba(0, 0, 0, 0.8)',
                   'rgba(235, 192, 94, 0.8)',
                   'rgba(73, 0, 0, 0.8)',
                   'rgba(156, 210, 57, 0.8)',
                   'rgba(99, 68, 94, 0.8)',
                   'rgba(189, 100, 24, 0.8)',
                   'rgba(45, 28, 85, 0.8)',
                   'rgba(55, 222, 1, 0.8)',
               ],
               borderColor: [
                   'rgba(202, 153, 67, 0.8)',
                   'rgba(0, 0, 0, 0.8)',
                   'rgba(235, 192, 94, 0.8)',
                   'rgba(73, 0, 0, 0.8)',
                   'rgba(156, 210, 57, 0.8)',
                   'rgba(99, 68, 94, 0.8)',
                   'rgba(189, 100, 24, 0.8)',
                   'rgba(45, 28, 85, 0.8)',
                   'rgba(55, 222, 1, 0.8)',
               ],
               borderWidth: 2
           }]
       },
       options: {
           cutout: 60,
           centerPercentage: 80,
           responsive: true,
           maintainAspectRatio: false,
           tooltips: {
               enabled: true
           },
           interaction: {
               intersect: false
           },
           plugins: {
               legend: {
                   display: true,
                   position: 'bottom',
   
                   labels: {
                       font: {
                           size: 10
                       },
                       boxWidth: 10
                   }
               }
           },
       }
   });

   var serviceCanvas = document.getElementById("piechart");

   var serviceData = {
      labels: [
         "Veterinary Services",
         "Grooming Services",
         "Boarding Services",
         "Day Care Reservations",
         "Doggy Playtime",
      ],
      datasets: [
         {
               data: [133.3, 86.2, 52.2, 51.2, 50.2],
               backgroundColor: [
                  "#9b51e0",
                  "#219653",
                  "#f2994a",
                  "#4a6cf7",
                  "#D72638"
               ]
         }],
         options: {
            legend: {
                  position: 'top',
                  display: true
              },
              scale: {
                    display: true,
                    ticks: {
                          beginAtZero: true,
                            }
                     },
              responsive:true,
              maintainAspectRatio: true,
         }
   };

   var pieChart = new Chart(serviceCanvas, {
   type: 'pie',
   data: serviceData
   });

   var ctx = document.getElementById("chart").getContext('2d');
var barChart = new Chart(ctx, {
  type: 'bar',
  data: {
    labels: ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'],
    datasets: [{
      label: 'Customers',
      data: [12, 19, 3, 17, 28, 24, 7, 15, 9, 6, 12, 7],
      backgroundColor: "rgba(242, 153, 74, 0.1)",
      borderColor: "#f2994a",
      hoverBackgroundColor: "rgba(242, 153, 74, 0.4)",
      hoverBorderColor: "rgba(242, 153, 74, 1)",
      borderWidth: 2,
      fill: true,
      borderRadius: 2,
      datalabels: {
                    display: false
                }
    }, {
      label: 'Inventory',
      data: [30, 29, 5, 5, 20, 3, 10, 15, 9, 6, 12, 7],
      backgroundColor: "rgba(33, 150, 83, 0.1)",
      borderColor: "#219653",
      hoverBackgroundColor: "rgba(33, 150, 83, 0.4)",
      hoverBorderColor: "rgba(33, 150, 83, 1)",
      borderWidth: 2,
      fill: true,
      borderRadius: 2,
      datalabels: {
                    display: false
                }
    }, {
      label: 'Orders',
      data: [30, 29, 5, 5, 20, 3, 10, 15, 9, 6, 12, 7],
      backgroundColor: "rgba(155, 81, 224, 0.1)",
      borderColor: "#9b51e0",
      hoverBackgroundColor: "rgba(155, 81, 224, 0.4)",
      hoverBorderColor: "rgba(155, 81, 224, 1)",
      borderWidth: 2,
      fill: true,
      borderRadius: 2,
      datalabels: {
                    display: false
                }
    }]
  },
  options: {
      scales: {
         y: {
            grid: {
               display: false
            }
         },
         x: {
            grid: {
               display: false
            }
         }
      }
	}
});

   
   
//    var vendorschartctx = document.getElementById("vendorschart");
//    var myChart = new Chart(vendorschart, {
//        type: 'doughnut',
//        data: {
//            labels: ['Daily', 'Week', 'Ready For Delivery', 'Dispatched', 'Delivered', 'Cancelled',
//                'Return Pending', 'Returned', 'Return Rejected'
//            ],
//            datasets: [{
//                label: '',
//                data: [{{ $st_count['pending_count'] }}, {{ $st_count['accepted_count'] }},
//                    {{ $st_count['ready_for_delivery_count'] }},
//                    {{ $st_count['dispatched_count'] }}, {{ $st_count['delivered_count'] }},
//                    {{ $st_count['cancelled_count'] }}, {{ $st_count['return_pending_count'] }},
//                    {{ $st_count['returned_count'] }}, {{ $st_count['return_rejected_count'] }}
//                ],
//                backgroundColor: [
//                    'rgba(202, 153, 67, 0.8)',
//                    'rgba(0, 0, 0, 0.8)',
//                    'rgba(235, 192, 94, 0.8)',
//                    'rgba(73, 0, 0, 0.8)',
//                    'rgba(156, 210, 57, 0.8)',
//                    'rgba(99, 68, 94, 0.8)',
//                    'rgba(189, 100, 24, 0.8)',
//                    'rgba(45, 28, 85, 0.8)',
//                    'rgba(55, 222, 1, 0.8)',
//                ],
//                borderColor: [
//                    'rgba(202, 153, 67, 0.8)',
//                    'rgba(0, 0, 0, 0.8)',
//                    'rgba(235, 192, 94, 0.8)',
//                    'rgba(73, 0, 0, 0.8)',
//                    'rgba(156, 210, 57, 0.8)',
//                    'rgba(99, 68, 94, 0.8)',
//                    'rgba(189, 100, 24, 0.8)',
//                    'rgba(45, 28, 85, 0.8)',
//                    'rgba(55, 222, 1, 0.8)',
//                ],
//                borderWidth: 2
//            }]
//        },
//        options: {
//            cutout: 60,
//            centerPercentage: 80,
//            responsive: true,
//            maintainAspectRatio: false,
//            tooltips: {
//                enabled: true
//            },
//            interaction: {
//                intersect: false
//            },
//            plugins: {
//                legend: {
//                    display: true,
//                    position: 'bottom',
   
//                    labels: {
//                        font: {
//                            size: 10
//                        },
//                        boxWidth: 10
//                    }
//                }
//            },
//        }
//    });
</script>
<script>
   var data1 = {
       labels: <?php print_r(json_encode(array_values($last_7_days_name))) ?>,
       series: [
   
   
           <?php print_r(json_encode(array_values($weeklyVendr))) ?>,
       ]
   };
   
   var options = {
       seriesBarDistance: 10,
       axisY: {
           labelInterpolationFnc: function(value) {
               return value + '';
           },
           onlyInteger: true,
       }
   };
   
   var responsiveOptions = [
       ['screen and (max-width: 575px)', {
           seriesBarDistance: 5,
           axisX: {
               labelInterpolationFnc: function(value) {
                   return value[0];
               }
           }
       }]
   ];
   new Chartist.Bar('.v-pv-weekly', data1, options, responsiveOptions);
   $('.monthly-chart-tab li a').on('shown.bs.tab', function(event) {   
       var responsiveOptionsMonthly = [
           ['screen and (max-width: 575px)', {
               axisX: {
                   labelInterpolationFnc: function(value) {
                       return value[0];
                   }
               }
           }]
       ];
   
       new Chartist.Line('.v-pv-monthly', {
           labels: ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov',
               'Dec'],
           series: [
               <?php print_r(json_encode(array_values($monthlyVendr))) ?>,
           ]
       }, {
           fullWidth: true,
           axisY: {
               onlyInteger: true,
               offset: 20,
               labelInterpolationFnc: function(value) {
                   return value + '';
               },
           }
       }, responsiveOptionsMonthly);
   
   
       var responsiveOptionsYearly = [
           ['screen and (max-width: 575px)', {
               axisX: {
                   labelInterpolationFnc: function(value) {
                       return value[2] + value[3];
                   }
               }
           }]
       ];
   
       new Chartist.Line('.v-pv-yearly', {
           labels: [2016, 2017, 2018, 2019, 2020, 2021, 2022],
           series: [
            <?php print_r(json_encode(array_values($yearlyVendr))) ?>,
           ]
       }, {
           low: 0,
           showArea: true,
           axisY: {
               onlyInteger: true,
               offset: 20,
               labelInterpolationFnc: function(value) {
                   return value + '';
               },
           }
       }, responsiveOptionsYearly);
   
   })
   
 
</script>
@stop