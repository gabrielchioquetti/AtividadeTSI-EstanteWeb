<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Lista de Livros</title>
</head>
<body>
    <#include "cabecalho.ftlh">

    <#if usuarioLogado??>
        <a href="/livros/novo">Novo Livro</a>
    </#if>

    <h2>Acervo EstanteWeb: </h2>

    <form method="get" action="/livros/html">
        <label for="termo">Título:</label>
        <input type="text" id="termo" name="termo" placeholder="Digite o título" value="${termo!}">
        <br>
        <label for="autor">Autor:</label>
        <input type="text" id="autor" name="autor" placeholder="Digite o autor" value="${autor!}">
        <br>
        <button type="submit">Buscar</button>
        <a href="/livros/html">Limpar filtros</a>
    </form>

    <#assign buscaTitulo = termo?? && termo?trim?has_content>
    <#assign buscaAutor = autor?? && autor?trim?has_content>

    <#if buscaTitulo || buscaAutor>
        <p>Quantidade de livros encontrados: ${livros?size}</p>
    <#else>
        <p>Total de livros no acervo: ${livros?size}</p>
    </#if>

    <#if livros?size == 0>

        <#if buscaTitulo && buscaAutor>
            <p>Nenhum livro encontrado para o título "${termo}" e o autor "${autor}".</p>
        <#elseif buscaTitulo>
            <p>Nenhum livro encontrado para o título "${termo}".</p>
        <#elseif buscaAutor>
            <p>Nenhum livro encontrado para o autor "${autor}".</p>
        <#else>
            <p>Nenhum livro no acervo no momento.</p>
        </#if>

    <#else>
        <ul>
            <#list livros as livro>
                <li>
                    ${livro.titulo}, de ${livro.autor}
                    e valor R$ ${livro.preco}

                    (<a href="/livros/${livro.id?c}">Ver detalhes</a>)

                    <form
                        method="post"
                        action="/livros/${livro.id?c}/excluir"
                        style="display: inline;"
                        onsubmit="return confirm('Deseja realmente excluir este livro?');">

                        <button type="submit">Excluir</button>
                    </form>
                </li>
            </#list>
        </ul>
    </#if>

</body>
</html>