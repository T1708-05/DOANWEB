<%@ include file="_layout/header.jspf" %>
<!-- Carousel banners -->
<div id="hero" class="carousel slide mb-4" data-bs-ride="carousel">
  <div class="carousel-inner rounded-3 overflow-hidden shadow">
    <div class="carousel-item active"><img class="d-block w-100" src="${pageContext.request.contextPath}/assets/img/banner1.png" alt="banner1"></div>
    <div class="carousel-item"><img class="d-block w-100" src="${pageContext.request.contextPath}/assets/img/banner2.png" alt="banner2"></div>
    <div class="carousel-item"><img class="d-block w-100" src="${pageContext.request.contextPath}/assets/img/banner3.png" alt="banner3"></div>
  </div>
  <button class="carousel-control-prev" type="button" data-bs-target="#hero" data-bs-slide="prev"><span class="carousel-control-prev-icon"></span></button>
  <button class="carousel-control-next" type="button" data-bs-target="#hero" data-bs-slide="next"><span class="carousel-control-next-icon"></span></button>
</div>

<h2 class="mb-3">Sản phẩm mới</h2>
<div class="row g-3">
  <c:forEach items="${products}" var="p">
    <div class="col-6 col-md-3">
      <div class="card h-100">
        <img class="card-img-top" src="${pageContext.request.contextPath}/${empty p.imageUrl ? 'assets/img/placeholder.png' : p.imageUrl}" alt="${p.name}">
        <div class="card-body d-flex flex-column">
          <h6 class="card-title">${p.name}</h6>
          <p class="mt-auto fw-bold text-danger">${p.price} đ</p>
          <a class="btn btn-primary w-100" href="${pageContext.request.contextPath}/product?slug=${p.slug}">Xem</a>
        </div>
      </div>
    </div>
  </c:forEach>
</div>
<%@ include file="_layout/footer.jspf" %>
