<%@ include file="../_layout/header.jspf" %>
<div class="d-flex justify-content-between align-items-center mb-3">
  <h2>Quản lý sản phẩm</h2>
  <a class="btn btn-primary" href="${pageContext.request.contextPath}/admin/product/new">Thêm sản phẩm</a>
</div>
<table class="table table-striped align-middle">
  <thead><tr><th>ID</th><th>Tên</th><th>Giá</th><th>Tồn</th><th class="text-end"></th></tr></thead>
  <tbody>
  <c:forEach items="${products}" var="p">
    <tr>
      <td>${p.id}</td><td>${p.name}</td><td>${p.price}</td><td>${p.stock}</td>
      <td class="text-end">
        <a class="btn btn-sm btn-outline-secondary" href="${pageContext.request.contextPath}/admin/product/edit?id=${p.id}">Sửa</a>
        <form class="d-inline" method="post" action="${pageContext.request.contextPath}/admin/product/delete">
          <input type="hidden" name="csrf_token" value="${csrf_token}"/>
          <input type="hidden" name="id" value="${p.id}">
          <button class="btn btn-sm btn-outline-danger" onclick="return confirm('Xoá?')">Xoá</button>
        </form>
      </td>
    </tr>
  </c:forEach>
  </tbody>
</table>
<%@ include file="../_layout/footer.jspf" %>
