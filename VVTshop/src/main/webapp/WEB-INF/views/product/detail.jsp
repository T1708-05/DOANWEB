<%@ include file="../_layout/header.jspf" %>
<div class="row">
  <div class="col-md-6">
    <img class="img-fluid rounded" src="${pageContext.request.contextPath}/${p.imageUrl}" alt="${p.name}">
  </div>
  <div class="col-md-6">
    <h2>${p.name}</h2>
    <p class="lead text-danger">${p.price} đ</p>
    <p>${p.description}</p>
    <form method="post" action="${pageContext.request.contextPath}/cart">
      <input type="hidden" name="csrf_token" value="${csrf_token}"/>
      <input type="hidden" name="action" value="add"/>
      <input type="hidden" name="slug" value="${p.slug}"/>
      <div class="input-group mb-3" style="max-width:280px;">
        <input class="form-control" type="number" name="qty" value="1" min="1"/>
        <button class="btn btn-primary">Thêm giỏ hàng</button>
      </div>
    </form>
  </div>
</div>
<%@ include file="../_layout/footer.jspf" %>
