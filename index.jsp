<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mahakal Restaurant</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">  
<link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">

</head>

<body>

<header class="header sticky-top">
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow-sm">
        <div class="container">
            <a class="navbar-brand d-flex align-items-center fw-bold text-warning" href="#">
                <img src="https://cdn-icons-png.flaticon.com/512/1046/1046784.png" alt="Logo" class="nav-logo me-2">
                Mahakal Restaurant
            </a>

            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item">
                        <a class="nav-link custom-font" href="#">Home</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link custom-font" href="view_orders.jsp">View Order</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link custom-font" href="#ujjain-restaurants">Menu</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link custom-font" href="#order-delivery">Order Now</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link custom-font" href="#team-members">Team</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>
</header>

<section class="hero d-flex align-items-center">
    <div class="container">
        <div class="row align-items-center">
            <div class="col-lg-6 hero-content scroll-animate hidden-left">
                <h1 class="display-4 fw-bold text-white">Where Every Bite <br><span class="text-warning">Tells a Story</span></h1>
                <p class="text-light lead">From traditional favorites to modern delights, enjoy a dining experience made with love and passion.</p>
                <a href="#order-delivery" class="btn btn-warning btn-lg fw-bold mt-3 glow-btn">Order Now</a>
            </div>
            <div class="col-lg-6 hero-image text-center scroll-animate hidden-zoom">
                <img src="image/food.jpeg" onerror="this.src='https://images.unsplash.com/photo-1504674900247-0877df9cc836?q=80&w=1000&auto=format&fit=crop'" class="img-fluid rounded-circle shadow-lg spin-hover" alt="Delicious Food">
            </div>
        </div>
    </div>
</section>

<section class="services-box py-5 bg-light">
  <div class="container">
    <div class="row g-4 text-center">
      <div class="col-md-6 col-lg-3 scroll-animate hidden-up">
        <div class="service-card p-4 bg-white rounded shadow hover-lift">
          <i class="fa fa-user fa-3x text-warning mb-3"></i>
          <h4 class="fw-bold">Master Chefs</h4>
          <p class="text-muted">Our chefs bring authentic taste & passion to every dish.</p>
        </div>
      </div>
      <div class="col-md-6 col-lg-3 scroll-animate hidden-up delay-100">
        <div class="service-card p-4 bg-white rounded shadow hover-lift">
          <i class="fa fa-cutlery fa-3x text-danger mb-3"></i>
          <h4 class="fw-bold">Quality Food</h4>
          <p class="text-muted">Fresh ingredients, hygienically prepared for you.</p>
        </div>
      </div>
      <div class="col-md-6 col-lg-3 scroll-animate hidden-up delay-200">
        <div class="service-card p-4 bg-white rounded shadow hover-lift">
          <i class="fa fa-cart-plus fa-3x text-success mb-3"></i>
          <h4 class="fw-bold">Online Order</h4>
          <p class="text-muted">Order online and get hot food delivered to your door.</p>
        </div>
      </div>
      <div class="col-md-6 col-lg-3 scroll-animate hidden-up delay-300">
        <div class="service-card p-4 bg-white rounded shadow hover-lift">
          <i class="fa fa-headphones fa-3x text-info mb-3"></i>
          <h4 class="fw-bold">24/7 Service</h4>
          <p class="text-muted">We are available any time for your orders and support.</p>
        </div>
      </div>
    </div>
  </div>
</section>

<section id="about" class="about-section py-5">
  <div class="container">
    <div class="row align-items-center g-5">
      <div class="col-lg-6 scroll-animate hidden-left">
        <img src="" onerror="this.src='https://images.unsplash.com/photo-1559339352-11d035aa65de?q=80&w=1000&auto=format&fit=crop'" class="img-fluid rounded-4 shadow-lg hover-scale" alt="About Mahakal Restaurant">
      </div>
      <div class="col-lg-6 scroll-animate hidden-right">
        <h5 class="text-warning fw-bold text-uppercase">About Us</h5>
        <h1 class="fw-bold mb-3">Welcome to <span class="text-warning">Mahakal Restaurant</span></h1>
        <p class="text-muted">We serve delicious food made with fresh ingredients and passion. Our expert chefs bring authentic taste with a modern presentation.</p>
        <p class="text-muted">At Mahakal Restaurant, quality, hygiene, and customer satisfaction are our top priorities.</p>
        <a href="#ujjain-restaurants" class="btn btn-outline-warning px-4 mt-3">Explore Menu</a>
      </div>
    </div>
  </div>
</section>

<section id="ujjain-restaurants" class="py-5 bg-light">
  <div class="container">
    <div class="text-center mb-5 scroll-animate hidden-up">
      <h5 class="text-uppercase text-warning fw-bold">Our Network</h5>
      <h1 class="fw-bold">Restaurants in Ujjain</h1>
      <div class="separator mx-auto"></div>
    </div>
    
    <div class="row g-4">
      <div class="col-lg-4 col-md-6 scroll-animate hidden-up">
        <div class="ujjain-card position-relative overflow-hidden rounded shadow">
          <img src="image/mahakalrestorent.jpeg" onerror="this.src='https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?q=80&w=1000'" class="w-100 h-100 object-fit-cover">
          <div class="overlay d-flex flex-column justify-content-center align-items-center text-center text-white p-3">
            <h4>Mahakal Restaurant</h4>
            <p>Pure Veg Family Restaurant</p>
            <button class="btn btn-warning btn-sm fw-bold" onclick="openFoodMenu('mahakal')">View Menu</button>
          </div>
        </div>
      </div>
      
      <div class="col-lg-4 col-md-6 scroll-animate hidden-up delay-100">
        <div class="ujjain-card position-relative overflow-hidden rounded shadow">
          <img src="image/apnasweets.jpeg" onerror="this.src='https://images.unsplash.com/photo-1559339352-11d035aa65de?q=80&w=1000'" class="w-100 h-100 object-fit-cover">
          <div class="overlay d-flex flex-column justify-content-center align-items-center text-center text-white p-3">
            <h4>Apna Sweets</h4>
            <p>Sweets & Snacks</p>
            <button class="btn btn-warning btn-sm fw-bold" onclick="openFoodMenu('apna')">View Menu</button>
          </div>
        </div>
      </div>

      <div class="col-lg-4 col-md-6 scroll-animate hidden-up delay-200">
        <div class="ujjain-card position-relative overflow-hidden rounded shadow">
          <img src="https://plus.unsplash.com/premium_photo-1661883237884-263e8de8869b?fm=jpg&q=60&w=3000&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D" onerror="this.src='https://images.unsplash.com/photo-1585937421612-70a008356f36?q=80&w=1000'" class="w-100 h-100 object-fit-cover">
          <div class="overlay d-flex flex-column justify-content-center align-items-center text-center text-white p-3">
            <h4>Shree Govindam</h4>
            <p>North Indian Thali</p>
            <button class="btn btn-warning btn-sm fw-bold" onclick="openFoodMenu('govindham')">View Menu</button>
          </div>
        </div>
      </div>
    </div>
  </div>
</section>

<div id="foodMenuOverlay" class="d-none justify-content-center align-items-center position-fixed top-0 start-0 w-100 h-100 bg-dark bg-opacity-75" style="z-index: 2000;">
    <span class="close-btn position-absolute top-0 end-0 m-4 text-white display-4" style="cursor: pointer;" onclick="closeFoodMenu()">&times;</span>
    <img id="foodMenuImg" src="" class="img-fluid rounded shadow-lg" style="max-height: 90vh; max-width: 90vw;">
</div>

<section id="order-delivery" class="py-5">
  <div class="container">
    <div class="row align-items-center g-5">
      <div class="col-lg-6 scroll-animate hidden-left">
        <h5 class="text-uppercase text-warning fw-bold">Order & Delivery</h5>
        <h1 class="fw-bold mb-4">Quick & Easy Food Delivery</h1>
        <p class="mb-4 text-muted">Enjoy your favorite meals at home. Order online and get hot & fresh food delivered to your doorstep.</p>
        <ul class="list-unstyled">
          <li class="mb-2"><i class="fa fa-check-circle text-success me-2"></i> Fast delivery in Ujjain</li>
          <li class="mb-2"><i class="fa fa-check-circle text-success me-2"></i> Hygienic & fresh food</li>
          <li class="mb-2"><i class="fa fa-check-circle text-success me-2"></i> Easy online ordering</li>
        </ul>
      </div>
      <div class="col-lg-6 scroll-animate hidden-right">
        <div class="order-form p-4 rounded shadow bg-white border-top border-warning border-5">
          <h4 class="text-center mb-4 fw-bold">Place Your Order</h4>
          <form action="order" method="post">
            <div class="row g-3">
              <div class="col-md-6">
                  <input type="text" name="name" class="form-control bg-light" placeholder="Your Name" required>
              </div>
              <div class="col-md-6">
                  <input type="number" name="phone" class="form-control bg-light" placeholder="Phone Number" required>
              </div>
              <div class="col-12">
                  <textarea name="address" class="form-control bg-light" rows="3" placeholder="Delivery Address" required></textarea>
              </div>
              <div class="col-12">
                  <input type="text" id="foodItem" name="foodItem" class="form-control bg-light" placeholder="Food Items (e.g. Thali, Paneer)" required>
              </div>
              <div class="col-12">
                  <button type="submit" class="btn btn-warning w-100 fw-bold hover-lift">Place Order Now</button>
              </div>
            </div>
          </form>
        </div>
      </div>
    </div>
  </div>
</section>

<section id="team-members" class="py-5 bg-light">
  <div class="container text-center">
    
    <h5 class="text-uppercase text-warning fw-bold scroll-animate hidden-up">Team Members</h5>
    <h1 class="fw-bold mb-5 scroll-animate hidden-up">Our Master Chefs</h1>
    
    <div class="row g-4">
      
      <div class="col-lg-3 col-md-6 scroll-animate hidden-up delay-100">
        <div class="chef-card bg-white rounded shadow hover-lift">
          <img src="https://tse4.mm.bing.net/th?id=OIP.RRoJ1m2r_4ynGzsVEByTGQHaE8&pid=Api&P=0&h=220" class="img-fluid" alt="Chef Rahul">
          <h5 class="fw-bold">Rahul Sharma</h5>
          <p class="text-muted small">Head Chef</p>
          <div class="text-warning">
             <i class="fa fa-star"></i><i class="fa fa-star"></i><i class="fa fa-star"></i><i class="fa fa-star"></i><i class="fa fa-star-half-o"></i>
          </div>
        </div>
      </div>

      <div class="col-lg-3 col-md-6 scroll-animate hidden-up delay-200">
        <div class="chef-card bg-white rounded shadow hover-lift">
          <img src="https://www.totaljobs.com/advice/wp-content/uploads/Sous-Chef-job-description_5719402.jpg" class="img-fluid" alt="Chef Ankit">
          <h5 class="fw-bold">Ankit Verma</h5>
          <p class="text-muted small">Sous Chef</p>
          <div class="text-warning">
             <i class="fa fa-star"></i><i class="fa fa-star"></i><i class="fa fa-star"></i><i class="fa fa-star"></i>
          </div>
        </div>
      </div>

      <div class="col-lg-3 col-md-6 scroll-animate hidden-up delay-300">
        <div class="chef-card bg-white rounded shadow hover-lift">
           <img src="https://img.freepik.com/premium-photo/sonfident-male-chef-with-cooked-food-kitchen_13339-265379.jpg" class="img-fluid" alt="Chef Vikram">
          <h5 class="fw-bold">Vikram Singh</h5>
          <p class="text-muted small">Tandoor Specialist</p>
          <div class="text-warning">
             <i class="fa fa-star"></i><i class="fa fa-star"></i><i class="fa fa-star"></i><i class="fa fa-star"></i><i class="fa fa-star"></i>
          </div>
        </div>
      </div>

      <div class="col-lg-3 col-md-6 scroll-animate hidden-up delay-100"> <div class="chef-card bg-white rounded shadow hover-lift">
          <img src="https://img.freepik.com/free-photo/chef-cooking-kitchen-while-wearing-professional-attire_23-2151208326.jpg?semt=ais_hybrid&w=740&q=80" class="img-fluid" alt="Chef Sneha">
          <h5 class="fw-bold">Sneha Patel</h5>
          <p class="text-muted small">Pastry Chef</p>
          <div class="text-warning">
             <i class="fa fa-star"></i><i class="fa fa-star"></i><i class="fa fa-star"></i><i class="fa fa-star"></i>
          </div>
        </div>
      </div>
      
    </div>
  </div>
</section>

<footer id="footer" class="bg-dark text-white py-5">
  <div class="container">
    <div class="row gy-4">
      <div class="col-lg-4 col-md-6">
        <h3 class="text-warning fw-bold">Mahakal Restaurant</h3>
        <p class="small text-white-50">Delicious food, quality service and a warm dining experience in Ujjain.</p>
        <ul class="list-unstyled text-white-50">
          <li><i class="fa fa-map-marker me-2 text-warning"></i> Dewas Gate Bus Stop, Ujjain</li>
          <li><i class="fa fa-phone me-2 text-warning"></i> +91 8085147614</li>
          <li><i class="fa fa-envelope me-2 text-warning"></i>ompaldhakad193@gmail.com</li>
        </ul>
      </div>
      <div class="col-lg-4 col-md-6">
        <h4 class="text-warning">Opening Hours</h4>
        <p class="small text-white-50 mb-1">Mon  Sat: 08:00 AM  09:00 PM</p>
        <p class="small text-white-50">Sunday: 08:00 AM  11:00 AM</p>
      </div>
      <div class="col-lg-4 col-md-12">
        <h4 class="text-warning">Follow Us</h4>
        <div class="d-flex gap-3 mt-3">
          <a href="#" class="text-white fs-4 hover-scale"><i class="fa fa-facebook"></i></a>
          <a href="#" class="text-white fs-4 hover-scale"><i class="fa fa-instagram"></i></a>
          <a href="#" class="text-white fs-4 hover-scale"><i class="fa fa-twitter"></i></a>
        </div>
      </div>
    </div>
    <hr class="border-secondary my-4">
    <div class="text-center text-white-50 small">
      <p class="mb-0">Â© 2026 <strong>Mahakal Restaurant</strong>. All Rights Reserved.</p>
    </div>
  </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script src="<%= request.getContextPath() %>/js/script.js"></script>


</body>
</html>