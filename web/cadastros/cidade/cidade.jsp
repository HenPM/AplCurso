<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@page contentType="text/html" pageEncoding="iso-8859-1"%>
<jsp:include page="/header.jsp"/>
<jsp:include page="/menu.jsp"/>
<jsp:include page="/topbar.jsp"/>



<div class="container-fluid">

    <!-- Page Heading -->
    <div class="d-sm-flex align-items-center justify-content-between mb-4">
        <h1 class="h3 mb-0 text-gray-800">Página Principal</h1>
    </div>
    
<h2>Estado</h2>
<div class="col-8 panel-body">
<table id="datatable" class="table table-striped table-bordered basic-datatable">
    <thead>
        <tr>
            <th aling="left">ID</th>
            <th aling="left">Cidade</th>
            <th aling="left">Estado</th>
            <th alinh="rigth"></th>
            <th alinh="rigth"></th>
            
       </tr>
        
    </thead>
    <tbody>
        <c:forEach var="cidade" items="${cidades}">
            
            <tr>
                <td aling="left">${cidade.id}</td>
                <td aling="left">${cidade.nome}</td>
                <td aling="left">${cidade.estado.siglaEstado}</td>
                <td aling="center">
                    <a href="${pageContext.request.contextPath}/CidadeExcluir?idcidade=${cidade.id}">
                      
                        <button class="btn btn-group-1g
                            <c:out value="${cidade.situacao == 'A' ? 'btn-danger' : 'btn-success'}"/>">
                            <c:out value="${cidade.situacao == 'A' ? 'Inativar': 'Ativar'}"/>
                        </button>
                    </a>
                </td>
                <td align="center">
                    <a href="${pageContext.request.contextPath}/CidadeCarregar?idCidade=${cidade.id}">
                        <button class="btn btn-group-1g btn-success"/>Alterar</button>
                    </a>
                </td>
            </tr>
        </c:forEach>
    </tbody>
    
    </table>
    <div align="center">
        <a href="${pageContext.request.contextPath}/CidadeNovo">Novo</a>
        <a href="index.jsp">Pagina Inicial</a>
    </div>
    
   <script>
        $(document).ready(function(){
            console.log('entrei ready');
            
            $('#datatable').DataTable({
                  "oLanguage":{
                      "sProcessing": "Processando...",
                      "sLengthMenu": "Mostrar_MENU_registros",
                      "sZeroRecords": "Nenhum registro encontrado.",
                      "sInfo": "Mostrar de_START_até_END_de_TOTAL_registros",
                      "sInfoEmpty": "Mostrando de 0 até 0 registros",
                      "sInfoFiltered": "",
                      "sInfoPostFix":"",
                      "sSearch":"Buscar:",
                      "sUrl":"",
                      
                     
                      "oPaginate":{
                          "sFirst":"Primeiro",
                          "sPrevious": "Anterior",
                          "sNext": "Seguinte",
                          "sLast": "Último"
                         
                      }
                  }
            });
        });
        
        
        
        
        
    </script>

    <%@include file="/footer.jsp" %>                     
            
            