<%@ include file="../_layout/header.jspf" %>
<h2>Giỏ hàng</h2>
<c:set var="total" value="0"/>
<table class="table align-middle">
  <thead><tr><th>Sản phẩm</th><th style="width:180px">SL</th><th>Đơn giá</th><th>Tạm tính</th><th></th></tr></thead>
  <tbody>
  <c:forEach items="${sessionScope.cart}" var="e">
    <c:set var="item" value="${e.value}"/>
    <tr>
      <td>${item.product.name}</td>
      <td>
        <form method="post" action="${pageContext.request.contextPath}/cart" class="d-flex">
          <input type="hidden" name="csrf_token" value="${csrf_token}"/>
          <input type="hidden" name="action" value="update"/>
          <input class="form-control" style="width:100px" type="number" min="1" name="qty_${item.product.id}" value="${item.quantity}"/>
          <button class="btn btn-sm btn-outline-primary ms-2">Cập nhật</button>
        </form>
      </td>
      <td>${item.product.price}</td>
      <td>${item.subTotal}</td>
      <td>
        <form method="post" action="${pageContext.request.contextPath}/cart">
          <input type="hidden" name="csrf_token" value="${csrf_token}"/>
          <input type="hidden" name="action" value="remove"/>
          <input type="hidden" name="id" value="${item.product.id}"/>
          <button class="btn btn-sm btn-outline-danger">Xoá</button>
        </form>
      </td>
    </tr>
    <c:set var="total" value="${total + item.subTotal}"/>
  </c:forEach>
  </tbody>
</table>
<div class="text-end">
  <h4>Tổng: <span class="text-danger">${total} đ</span></h4>
  <a class="btn btn-success" href="${pageContext.request.contextPath}/checkout">Thanh toán</a>
</div>
<%@ include file="../_layout/footer.jspf" %>
