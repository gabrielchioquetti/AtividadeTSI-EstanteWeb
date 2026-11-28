<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sugestões recebidas</title>
</head>
<body>
    <#include "cabecalho.ftlh">

    <#if enviada?? && enviada>
        <p class="enviada">Sugestão enviada com sucesso!</p>
    </#if>

    <a href="/sugestoes/nova">Nova Sugestão</a>

    <h2>Sugestões recebidas:</h2>

    <form method="get" action="/sugestoes">
        <label for="nomeCliente">Nome do cliente:</label>
        <input type="text" id="nomeCliente" name="nomeCliente" placeholder="Digite o nome do cliente" value="${nomeCliente!}">
        <br>
        <label for="livroSugerido">Livro sugerido:</label>
        <input type="text" id="livroSugerido" name="livroSugerido" placeholder="Digite o título do livro" value="${livroSugerido!}">
        <br>
        <button type="submit">Buscar</button>
        <a href="/sugestoes">Limpar filtros</a>
    </form>

    <#assign buscaCliente = nomeCliente?? && nomeCliente?trim?has_content>
    <#assign buscaLivro = livroSugerido?? && livroSugerido?trim?has_content>

    <#if buscaCliente || buscaLivro>
        <p>Quantidade de sugestões encontradas: ${sugestoes?size}</p>
    <#else>
        <p>Total de sugestões recebidas: ${sugestoes?size}</p>
    </#if>

    <#if sugestoes?size == 0>

        <#if buscaCliente && buscaLivro>
            <p>Nenhuma sugestão encontrada para o cliente "${nomeCliente}" e o livro "${livroSugerido}".</p>
        <#elseif buscaCliente>
            <p>Nenhuma sugestão encontrada para o cliente "${nomeCliente}".</p>
        <#elseif buscaLivro>
            <p>Nenhuma sugestão encontrada para o livro "${livroSugerido}".</p>
        <#else>
            <p>Nenhuma sugestão recebida no momento.</p>
        </#if>

    <#else>
        <ul>
            <#list sugestoes as sugestao>
                <li>
                    Cliente: ${sugestao.nomeCliente},
                    Livro Sugerido: ${sugestao.livroSugerido}

                    <a href="/sugestoes/${sugestao.id?c}/editar">
                        Editar
                    </a>

                    <a href="/sugestoes/${sugestao.id?c}/excluir">
                        Excluir
                    </a>
                </li>
            </#list>
        </ul>
    </#if>

</body>
</html>