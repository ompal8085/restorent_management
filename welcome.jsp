<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Welcome | Mahakal Restaurant</title>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Font Awesome -->
<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">

<!-- Custom CSS -->
<link rel="stylesheet" href="<%=request.getContextPath()%>/css/welcome.css">
</head>

<body>

<div class="welcome-card">

  <!-- CURVED TEXT -->
  <div class="curve-text">
    <svg viewBox="0 0 600 240">
      <path id="curveDesktop"
            d="M50,190 A250,250 0 0,1 550,190"
            fill="transparent"/>
      <path id="curveMobile"
            d="M70,180 A220,220 0 0,1 530,180"
            fill="transparent"
            style="display:none"/>
      <text>
        <textPath id="textPath" href="#curveDesktop" startOffset="50%" text-anchor="middle">
          WELCOME TO MY RESTAURANT
        </textPath>
      </text>
    </svg>
  </div>

  <!-- CENTER TEXT -->
  <div class="restaurant">Mahakal Restaurant</div>

  <!-- ENTER BUTTON -->
  <a href="<%=request.getContextPath()%>/index.jsp" class="enter-btn">
    Enter Website
  </a>

  <!-- BOTTOM LEFT INFO -->
  <div class="bottom-info">
    <div class="name">Ompal Dhakad</div>
    <div><i class="fa fa-phone"></i> 8085147614</div>
  </div>

</div>

<!-- RESPONSIVE CURVE SCRIPT -->
<script>
function updateCurve(){
  const textPath = document.getElementById("textPath");
  const desktopCurve = document.getElementById("curveDesktop");
  const mobileCurve = document.getElementById("curveMobile");

  if(window.innerWidth < 576){
    desktopCurve.style.display = "none";
    mobileCurve.style.display = "block";
    textPath.setAttribute("href", "#curveMobile");
  } else {
    desktopCurve.style.display = "block";
    mobileCurve.style.display = "none";
    textPath.setAttribute("href", "#curveDesktop");
  }
}

updateCurve();
window.addEventListener("resize", updateCurve);
</script>

</body>
</html>
