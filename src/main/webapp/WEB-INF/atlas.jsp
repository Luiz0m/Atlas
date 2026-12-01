<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:url var="home" value="/countries"/>
<c:url var="stylesheet" value="/assets/atlas.css"/>
<c:url var="stats" value="/countries"><c:param name="view" value="stats"/></c:url>
<!doctype html>
<html lang="hy">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title><c:out value="${empty country ? 'Ատլաս' : country.name}"/> | Աշխարհի երկրները</title>
  <link rel="stylesheet" href="${stylesheet}">
</head>
<body>
<header class="header">
  <div class="container nav">
    <a class="brand" href="${home}"><span aria-hidden="true">✦</span> Ատլաս</a>
    <nav aria-label="Հիմնական մենյու">
      <a href="${home}" ${view eq 'catalog' ? 'aria-current="page"' : ''}>Երկրներ</a>
      <a href="${stats}" ${view eq 'stats' ? 'aria-current="page"' : ''}>Աշխարհը թվերով</a>
    </nav>
  </div>
</header>
<main class="container">
<c:choose>
  <c:when test="${not empty error}">
    <p class="empty" role="alert"><c:out value="${error}"/></p>
    <a class="button" href="${home}">Վերադառնալ երկրներին</a>
  </c:when>
  <c:when test="${view eq 'country'}">
    <a class="back" href="${home}">Բոլոր երկրները</a>
    <section class="country-heading">
      <c:url var="flag" value="/assets/flags/${country.code}.png"/>
      <img class="small-flag" src="${flag}" alt="" width="65" height="44">
      <div><p class="eyebrow"><c:out value="${country.continent}"/></p>
      <h1><c:out value="${country.name}"/></h1></div>
    </section>
    <div class="country-layout">
      <section class="gallery" aria-label="Երկրի լուսանկարներ">
        <c:forEach var="photo" items="${photos}">
          <c:url var="image" value="/assets/photos/${photo.file_name}"/>
          <figure>
            <img src="${image}" alt="<c:out value='${photo.caption}'/>">
            <figcaption><a href="<c:out value='${photo.source_url}'/>"><c:out value="${photo.caption}"/></a></figcaption>
          </figure>
        </c:forEach>
      </section>
      <aside class="facts">
        <h2>Երկրի տվյալները</h2>
        <dl>
          <div><dt>Մայրաքաղաք</dt><dd><c:out value="${country.capital}"/></dd></div>
          <div><dt>Լեզուներ</dt><dd><c:out value="${country.languages}"/></dd></div>
          <div><dt>Արժույթ</dt><dd><c:out value="${country.currency}"/></dd></div>
          <div><dt>Բնակչություն (2024)</dt><dd><fmt:formatNumber value="${country.population}"/></dd></div>
          <div><dt>Տարածք</dt><dd><fmt:formatNumber value="${country.area}"/> կմ²</dd></div>
        </dl>
      </aside>
    </div>
  </c:when>
  <c:when test="${view eq 'stats'}">
    <section class="section-header">
      <h1>Աշխարհը թվերով</h1>
      <p>Ուղեցույցում ընդգրկված երկրների քանակը՝ ըստ մայրցամաքի։</p>
    </section>
    <ul class="stat-grid">
      <c:forEach var="row" items="${counts}">
        <c:url var="filtered" value="/countries"><c:param name="continent" value="${row.continent}"/></c:url>
        <li><a href="${filtered}#catalog"><strong>${row.total}</strong><span><c:out value="${row.continent}"/></span></a></li>
      </c:forEach>
    </ul>
  </c:when>
  <c:otherwise>
    <section class="hero">
      <div>
        <h1>Աշխարհը<br>դրոշներով</h1>
        <p>Ընտրիր դրոշը և բացահայտիր երկիրը՝ լուսանկարներով ու հիմնական տվյալներով։</p>
        <a class="button" href="#catalog">Դիտել երկրները</a>
      </div>
    </section>
    <section id="catalog" class="catalog">
      <h2>Բացահայտիր երկրները</h2>
      <form action="${home}#catalog" method="get" class="filters">
        <label>Ըստ մայրցամաքի
          <select name="continent">
            <option value="">Բոլոր մայրցամաքները</option>
            <c:forEach var="item" items="${continents}">
              <option value="${item}" ${item eq continent ? 'selected' : ''}>${item}</option>
            </c:forEach>
          </select>
        </label>
        <label>Դասավորել ըստ
          <select name="sort">
            <option value="name" ${sort eq 'name' ? 'selected' : ''}>Անվան</option>
            <option value="population" ${sort eq 'population' ? 'selected' : ''}>Բնակչության՝ մեծից փոքր</option>
            <option value="area" ${sort eq 'area' ? 'selected' : ''}>Տարածքի՝ մեծից փոքր</option>
          </select>
        </label>
        <button type="submit">Կիրառել</button>
      </form>
      <p class="result-count">${countries.size()} երկիր</p>
      <c:if test="${empty countries}"><p class="empty">Տվյալ մայրցամաքում երկիր չի գտնվել։</p></c:if>
      <ul class="flag-grid">
        <c:forEach var="item" items="${countries}">
          <c:url var="details" value="/countries"><c:param name="code" value="${item.code}"/></c:url>
          <c:url var="flag" value="/assets/flags/${item.code}.png"/>
          <li><a href="${details}" aria-label="Բացել երկրի էջը՝ <c:out value='${item.name}'/>">
            <img src="${flag}" alt="" width="160" height="106" loading="lazy">
          </a></li>
        </c:forEach>
      </ul>
    </section>
  </c:otherwise>
</c:choose>
</main>
<footer><div class="container"><a class="brand" href="${home}"><span aria-hidden="true">✦</span> Ատլաս</a><span>Աշխարհի 50 երկրների ուղեցույց</span></div></footer>
</body>
</html>
