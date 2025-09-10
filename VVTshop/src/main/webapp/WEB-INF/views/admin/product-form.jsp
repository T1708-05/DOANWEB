<%@ include file="../_layout/header.jspf" %>
<h2>${empty param.id ? 'Thêm' : 'Sửa'} sản phẩm</h2>
<form method="post" action="${pageContext.request.contextPath}/admin/product/${empty param.id ? 'new' : 'edit'}">
  <input type="hidden" name="csrf_token" value="${csrf_token}"/>
  <input type="hidden" name="id" value="${param.id}">
  <div class="row g-3">
    <div class="col-md-6"><label class="form-label">Tên</label><input class="form-control" name="name" value="${p.name}" required></div>
    <div class="col-md-3"><label class="form-label">Slug</label><input class="form-control" name="slug" value="${p.slug}" required></div>
    <div class="col-md-3"><label class="form-label">Danh mục</label>
      <select class="form-select" name="category_id">
        <c:forEach items="${categories}" var="c">
          <option value="${c.id}" ${p.categoryId==c.id?'selected':''}>${c.name}</option>
        </c:forEach>
      </select>
    </div>
    <div class="col-md-3"><label class="form-label">Giá</label><input class="form-control" name="price" type="number" step="0.01" value="${p.price}" required></div>
    <div class="col-md-3"><label class="form-label">Tồn kho</label><input class="form-control" name="stock" type="number" value="${p.stock}" required></div>
    <div class="col-12"><label class="form-label">Ảnh (path)</label><input class="form-control" name="image_url" value="${p.imageUrl}"></div>
    <div class="col-12"><label class="form-label">Mô tả</label><textarea class="form-control" name="description" rows="4">${p.description}</textarea></div>
    <div class="col-12"><button class="btn btn-primary">Lưu</button></div>
  </div>
</form>
<%@ include file="../_layout/footer.jspf" %>
