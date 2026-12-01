# Ատլաս · Աշխարհի 50 երկիր

Java 17, JSP, JDBC և MySQL նախագիծ։ Սեղմիր դրոշին, որպեսզի բացվի երկրի անունը, լուսանկարները և հիմնական տեղեկությունները։

## Գործարկել Windows-ում

1. MySQL 8-ը միացրու և Workbench-ում աշխատեցրու `schema.sql`-ը։ Այն ստեղծում է առանձին `world_atlas` բազա։
2. Նախ գործարկիր `mvn clean package` (անհրաժեշտ է Maven և JDK 17)։ Այնուհետև `target/atlas.war`-ը պատճենիր Apache Tomcat 10.1-ի `webapps` պանակում։ Tomcat-ի պանակում բացիր PowerShell և գործարկիր հետևյալ հրամանները՝ փոխելով MySQL-ի տվյալները քո միացման տվյալներով։

```powershell
$env:ATLAS_DB_URL = 'jdbc:mysql://localhost:3306/world_atlas'
$env:ATLAS_DB_USER = 'root'
$env:ATLAS_DB_PASSWORD = 'քո գաղտնաբառը'
.\bin\catalina.bat run
```

3. Chrome-ում բացիր `http://localhost:8080/atlas/`։ Կանգնեցնելու համար սեղմիր Ctrl+C։

## IntelliJ IDEA

Բացիր `pom.xml`-ը որպես Maven նախագիծ։ Ընտրիր JDK 17 կամ ավելի նոր։ Եթե Tomcat-ը աշխատեցնում ես IntelliJ-ի Run Configuration-ով, ընտրիր Tomcat 10.1, Deployment-ում ավելացրու Atlas-ի WAR արտեֆակտը, իսկ Startup/Connection-ում լրացրու վերևի երեք environment variable-ները։ Chrome-ի հասցեում օգտագործիր Deployment-ի Application context-ը։

Կոդը փոխելուց հետո պատրաստի WAR հավաքելու հրամանը `mvn clean package` է։ Ստացված ֆայլը `target/atlas.war`-ն է։

## Ինչ ցուցադրել

- Ընտրիր **Ասիա** և **Բնակչության՝ մեծից փոքր**։ MySQL-ում գործածվում են `WHERE` և `ORDER BY`։
- Բացիր Ճապոնիայի դրոշը և դիտիր երկրի տվյալներն ու նկարները։ `country_photos` աղյուսակում մի երկրի համար կարող են լինել մի քանի նկար։
- Բացիր **Աշխարհը թվերով**։ MySQL-ը `GROUP BY` և `COUNT(*)`-ով հաշվում է ուղեցույցի երկրներն ըստ մայրցամաքի։ Մայրցամաքի քարտի վրա սեղմելով նույն զտիչին ես վերադառնում։

Բնակչությունը World Bank-ի 2024 թ. տվյալներից է։ Տարածքները, լեզուների և արժույթների կոդերը՝ Countries տվյալաշարից։ Դրոշները՝ Flagcdn-ից։ Երկրների լուսանկարների աղբյուրները նշված են հենց դրանց մակագրությունների հղումներում։ Գլխավոր լուսանկարը՝ Unsplash-ից։

- https://data.worldbank.org/indicator/SP.POP.TOTL
- https://github.com/mledoze/countries
- https://flagcdn.com/
- https://images.unsplash.com/photo-1464822759023-fed622ff2c3b
