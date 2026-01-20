<ul class="social">
    <li><span>Share:</span></li>
    <li>
        <a href="https://www.facebook.com/sharer/sharer.php?u={{route('home',['product_id'=>$product['product_id']])}}" class="facebook" target="_blank"><i class="bx bxl-facebook"></i></a>
    </li>
    <li>
        
        <a href="https://twitter.com/intent/tweet?text={{$product['product_name']}}&url={{route('home',['product_id'=>$product['product_id']])}}" class="twitter" target="_blank"><i class="bx bxl-twitter"></i></a>
    </li>
    <li>
        <a href="https://www.linkedin.com/shareArticle?mini=true&url={{urlencode(route('home',['product_id'=>$product['product_id']]))}}" class="linkedin" target="_blank"><i class="bx bxl-linkedin"></i></a>
    </li>

    <li>
        <a href="https://wa.me/?text={{urlencode(route('home',['product_id'=>$product['product_id']]))}}" class="whatsapp" target="_blank"><i class="bx bxl-whatsapp"></i></a>
    </li>
    <!-- <li>
        <a href="#" class="instagram" target="_blank"><i class="bx bxl-instagram"></i></a>
    </li> -->
</ul>   