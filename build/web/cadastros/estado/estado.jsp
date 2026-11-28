<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@page contentType="text/html" pageEncoding="iso-8859-1"%>
<jsp:include page="/header.jsp"/>
<jsp:include page="/menu.jsp"/>

<h2>Estado</h2>

<table id="datatable" class="display">
    <thead>
        <tr>
            <th aling="left">ID</th>
            <th aling="left">Nome</th>
            <th aling="left">Sigla</th>
            <th alinh="rigth"></th>
            <th alinh="rigth"></th>
            
       </tr>
        
    </thead>
    <tbody>
        <c:forEach var="estado" items="${estado}">
            
            <tr>
                <td aling="left">${estado.idEstado}</td>
                <td aling="left">${estado.nomeEstado}</td>
                <td aling="left">${estado.siglaEstado}</td>
                <td aling="center">
            
            
        <a href="
           ${pageContext.request.contextPath}/EstadoExcluir?idEstado=${estado.idEstado}">
            Excluir</a></td>
            <td alig="center">
                <a href="${pageContext.request.contextPath}/EstadoCarregar?idEstado=${estado.idEstado}">
                   Alterar </a></td>
     </tr> 
        </c:forEach>
        
        
        
    </tbody>
    
  </table>
<div align="center">
    <a href="${pageContext.request.contextPath}/EstadoNovo">Novo</a>
    <a href="index.jsp">Voltar à Página Inicial</a>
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