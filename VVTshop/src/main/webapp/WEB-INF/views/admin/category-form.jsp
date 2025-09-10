<%@ include file="../_layout/header.jspf" %>
<h2>${empty param.id ? 'Thêm' : 'Sửa'} danh mục</h2>
<form method="post" action="${pageContext.request.contextPath}/admin/category/${empty param.id ? 'new' : 'edit'}">
  <input type="hidden" name="csrf_token" value="${csrf_token}"/>
  <input type="hidden" name="id" value="${param.id}">
  <div class="row g-3">
    <div class="col-md-6"><label class="form-label">Tên</label><input class="form-control" name="name" value="${c.name}" required></div>
    <div class="col-md-6"><label class="form-label">Slug</label><input class="form-control" name="slug" value="${c.slug}" required></div>
    <div class="col-12"><button class="btn btn-primary">Lưu</button></div>
  </div>
</form>
<%@ include file="../_layout/footer.jspf" %>
