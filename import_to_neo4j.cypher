// SUT Knowledge Graph Import Script
// Clear existing data (optional)
// MATCH (n) DETACH DELETE n;

// Create nodes
MERGE (n:Basamak {name: 'Birinci basamak'});
MERGE (n:Basamak {name: 'Üçüncü basamak'});
MERGE (n:Tedavi {name: 'Rehabilitasyon'});
MERGE (n:Madde {name: '1.8.3 maddesi'});
MERGE (n:Tedavi {name: 'Organ nakli'});
MERGE (n:Madde {name: '2.6 maddesi'});
MERGE (n:Tedavi {name: 'Kemik iliği nakli'});
MERGE (n:Rapor {name: 'Sağlık kurulu raporu'});
MERGE (n:Sure {name: '15 gün'});
MERGE (n:Sure {name: '90 gün'});
MERGE (n:Entity {name: 'Eswl'});
MERGE (n:Rapor {name: 'Uzman hekim raporu'});
MERGE (n:Sure {name: '3 seans'});
MERGE (n:Tedavi {name: 'Hiperbarik oksijen'});
MERGE (n:Tedavi {name: 'Radyoterapi'});
MERGE (n:Sure {name: '5 seans'});
MERGE (n:Entity {name: 'Nefroloji'});
MERGE (n:Tedavi {name: 'Hemodiyaliz'});
MERGE (n:Tedavi {name: 'Periton diyalizi'});
MERGE (n:Entity {name: 'Hizmet başı ödeme'});
MERGE (n:Tedavi {name: 'Fizik tedavi'});
MERGE (n:Sure {name: '30 seans'});
MERGE (n:Sure {name: '60 seans'});
MERGE (n:Sure {name: '61 seans'});
MERGE (n:Tedavi {name: 'Fiziksel tıp ve rehabilitasyon'});
MERGE (n:Sure {name: '90 seans'});
MERGE (n:Entity {name: 'Ortopedi'});
MERGE (n:Entity {name: 'Eswt'});
MERGE (n:Entity {name: 'Ivf'});
MERGE (n:Sure {name: '30 gün'});
MERGE (n:Entity {name: 'Nöroloji'});
MERGE (n:Entity {name: 'Endokrinoloji'});
MERGE (n:Entity {name: 'Tıbbi onkoloji'});
MERGE (n:Basamak {name: 'Ikinci basamak'});
MERGE (n:Tedavi {name: 'Kemoterapi'});
MERGE (n:Entity {name: 'Göğüs hastalıkları'});
MERGE (n:Entity {name: 'Psikiyatri'});
MERGE (n:Sure {name: '5 gün'});
MERGE (n:Entity {name: 'Götürü bedel'});
MERGE (n:Entity {name: 'Kardiyoloji'});
MERGE (n:Sure {name: '7 gün'});
MERGE (n:Madde {name: '1.2 maddesi'});
MERGE (n:Sure {name: 'Katılım payı'});

// Create relationships
MATCH (s {name: 'Birinci basamak'}), (o {name: 'Üçüncü basamak'})
CREATE (s)-[:SEVK_EDER {chunk_id: 'chunk_69'}]->(o);
MATCH (s {name: 'Rehabilitasyon'}), (o {name: '1.8.3 maddesi'})
CREATE (s)-[:MADDE_REF {chunk_id: 'chunk_269'}]->(o);
MATCH (s {name: 'Organ nakli'}), (o {name: '2.6 maddesi'})
CREATE (s)-[:MADDE_REF {chunk_id: 'chunk_559'}]->(o);
MATCH (s {name: 'Kemik iliği nakli'}), (o {name: 'Sağlık kurulu raporu'})
CREATE (s)-[:GEREKTİRİR {chunk_id: 'chunk_584'}]->(o);
MATCH (s {name: 'Kemik iliği nakli'}), (o {name: '15 gün'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_586'}]->(o);
MATCH (s {name: 'Kemik iliği nakli'}), (o {name: '90 gün'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_586'}]->(o);
MATCH (s {name: 'Eswl'}), (o {name: 'Uzman hekim raporu'})
CREATE (s)-[:GEREKTİRİR {chunk_id: 'chunk_597'}]->(o);
MATCH (s {name: 'Eswl'}), (o {name: '3 seans'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_597'}]->(o);
MATCH (s {name: 'Hiperbarik oksijen'}), (o {name: 'Sağlık kurulu raporu'})
CREATE (s)-[:GEREKTİRİR {chunk_id: 'chunk_605'}]->(o);
MATCH (s {name: 'Radyoterapi'}), (o {name: '5 seans'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_627'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Nefroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_648'}]->(o);
MATCH (s {name: 'Hemodiyaliz'}), (o {name: 'Uzman hekim raporu'})
CREATE (s)-[:GEREKTİRİR {chunk_id: 'chunk_661'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Nefroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_661'}]->(o);
MATCH (s {name: 'Periton diyalizi'}), (o {name: 'Hizmet başı ödeme'})
CREATE (s)-[:ÖDEME_YÖNTEMİ {chunk_id: 'chunk_669'}]->(o);
MATCH (s {name: 'Periton diyalizi'}), (o {name: 'Uzman hekim raporu'})
CREATE (s)-[:GEREKTİRİR {chunk_id: 'chunk_671'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Nefroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_671'}]->(o);
MATCH (s {name: 'Fizik tedavi'}), (o {name: '30 seans'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_687'}]->(o);
MATCH (s {name: 'Rehabilitasyon'}), (o {name: '30 seans'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_687'}]->(o);
MATCH (s {name: 'Fizik tedavi'}), (o {name: '30 seans'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_688'}]->(o);
MATCH (s {name: 'Rehabilitasyon'}), (o {name: '30 seans'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_688'}]->(o);
MATCH (s {name: 'Fizik tedavi'}), (o {name: '60 seans'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_690'}]->(o);
MATCH (s {name: 'Rehabilitasyon'}), (o {name: '60 seans'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_690'}]->(o);
MATCH (s {name: 'Fizik tedavi'}), (o {name: '60 seans'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_691'}]->(o);
MATCH (s {name: 'Rehabilitasyon'}), (o {name: '60 seans'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_691'}]->(o);
MATCH (s {name: 'Fizik tedavi'}), (o {name: 'Sağlık kurulu raporu'})
CREATE (s)-[:GEREKTİRİR {chunk_id: 'chunk_693'}]->(o);
MATCH (s {name: 'Rehabilitasyon'}), (o {name: 'Sağlık kurulu raporu'})
CREATE (s)-[:GEREKTİRİR {chunk_id: 'chunk_693'}]->(o);
MATCH (s {name: 'Fizik tedavi'}), (o {name: '30 seans'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_693'}]->(o);
MATCH (s {name: 'Rehabilitasyon'}), (o {name: '30 seans'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_693'}]->(o);
MATCH (s {name: 'Fizik tedavi'}), (o {name: '30 seans'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_698'}]->(o);
MATCH (s {name: 'Fizik tedavi'}), (o {name: '60 seans'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_698'}]->(o);
MATCH (s {name: 'Fizik tedavi'}), (o {name: '60 seans'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_698'}]->(o);
MATCH (s {name: 'Rehabilitasyon'}), (o {name: '30 seans'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_698'}]->(o);
MATCH (s {name: 'Rehabilitasyon'}), (o {name: '60 seans'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_698'}]->(o);
MATCH (s {name: 'Rehabilitasyon'}), (o {name: '60 seans'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_698'}]->(o);
MATCH (s {name: 'Fizik tedavi'}), (o {name: '30 seans'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_701'}]->(o);
MATCH (s {name: 'Fizik tedavi'}), (o {name: '60 seans'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_701'}]->(o);
MATCH (s {name: 'Rehabilitasyon'}), (o {name: '30 seans'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_701'}]->(o);
MATCH (s {name: 'Rehabilitasyon'}), (o {name: '60 seans'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_701'}]->(o);
MATCH (s {name: 'Fizik tedavi'}), (o {name: 'Sağlık kurulu raporu'})
CREATE (s)-[:GEREKTİRİR {chunk_id: 'chunk_702'}]->(o);
MATCH (s {name: 'Rehabilitasyon'}), (o {name: 'Sağlık kurulu raporu'})
CREATE (s)-[:GEREKTİRİR {chunk_id: 'chunk_702'}]->(o);
MATCH (s {name: 'Fizik tedavi'}), (o {name: '30 seans'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_702'}]->(o);
MATCH (s {name: 'Fizik tedavi'}), (o {name: '60 seans'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_702'}]->(o);
MATCH (s {name: 'Fizik tedavi'}), (o {name: '61 seans'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_702'}]->(o);
MATCH (s {name: 'Fizik tedavi'}), (o {name: '61 seans'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_702'}]->(o);
MATCH (s {name: 'Rehabilitasyon'}), (o {name: '30 seans'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_702'}]->(o);
MATCH (s {name: 'Rehabilitasyon'}), (o {name: '60 seans'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_702'}]->(o);
MATCH (s {name: 'Rehabilitasyon'}), (o {name: '61 seans'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_702'}]->(o);
MATCH (s {name: 'Rehabilitasyon'}), (o {name: '61 seans'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_702'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Fiziksel tıp ve rehabilitasyon'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_702'}]->(o);
MATCH (s {name: 'Fizik tedavi'}), (o {name: '15 gün'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_703'}]->(o);
MATCH (s {name: 'Rehabilitasyon'}), (o {name: '15 gün'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_703'}]->(o);
MATCH (s {name: 'Fizik tedavi'}), (o {name: 'Hizmet başı ödeme'})
CREATE (s)-[:ÖDEME_YÖNTEMİ {chunk_id: 'chunk_703'}]->(o);
MATCH (s {name: 'Rehabilitasyon'}), (o {name: 'Hizmet başı ödeme'})
CREATE (s)-[:ÖDEME_YÖNTEMİ {chunk_id: 'chunk_703'}]->(o);
MATCH (s {name: 'Fizik tedavi'}), (o {name: 'Sağlık kurulu raporu'})
CREATE (s)-[:GEREKTİRİR {chunk_id: 'chunk_708'}]->(o);
MATCH (s {name: 'Rehabilitasyon'}), (o {name: 'Sağlık kurulu raporu'})
CREATE (s)-[:GEREKTİRİR {chunk_id: 'chunk_708'}]->(o);
MATCH (s {name: 'Fizik tedavi'}), (o {name: '90 seans'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_708'}]->(o);
MATCH (s {name: 'Fizik tedavi'}), (o {name: '60 seans'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_708'}]->(o);
MATCH (s {name: 'Fizik tedavi'}), (o {name: '90 seans'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_708'}]->(o);
MATCH (s {name: 'Fizik tedavi'}), (o {name: '61 seans'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_708'}]->(o);
MATCH (s {name: 'Rehabilitasyon'}), (o {name: '90 seans'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_708'}]->(o);
MATCH (s {name: 'Rehabilitasyon'}), (o {name: '60 seans'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_708'}]->(o);
MATCH (s {name: 'Rehabilitasyon'}), (o {name: '90 seans'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_708'}]->(o);
MATCH (s {name: 'Rehabilitasyon'}), (o {name: '61 seans'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_708'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Fiziksel tıp ve rehabilitasyon'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_708'}]->(o);
MATCH (s {name: 'Fizik tedavi'}), (o {name: '30 seans'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_710'}]->(o);
MATCH (s {name: 'Rehabilitasyon'}), (o {name: '30 seans'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_710'}]->(o);
MATCH (s {name: 'Fizik tedavi'}), (o {name: 'Sağlık kurulu raporu'})
CREATE (s)-[:GEREKTİRİR {chunk_id: 'chunk_712'}]->(o);
MATCH (s {name: 'Rehabilitasyon'}), (o {name: 'Sağlık kurulu raporu'})
CREATE (s)-[:GEREKTİRİR {chunk_id: 'chunk_712'}]->(o);
MATCH (s {name: 'Fizik tedavi'}), (o {name: '30 seans'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_712'}]->(o);
MATCH (s {name: 'Fizik tedavi'}), (o {name: '30 seans'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_712'}]->(o);
MATCH (s {name: 'Rehabilitasyon'}), (o {name: '30 seans'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_712'}]->(o);
MATCH (s {name: 'Rehabilitasyon'}), (o {name: '30 seans'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_712'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Fiziksel tıp ve rehabilitasyon'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_712'}]->(o);
MATCH (s {name: 'Fizik tedavi'}), (o {name: '60 seans'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_716'}]->(o);
MATCH (s {name: 'Rehabilitasyon'}), (o {name: '60 seans'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_716'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Fiziksel tıp ve rehabilitasyon'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_722'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Ortopedi'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_722'}]->(o);
MATCH (s {name: 'Fizik tedavi'}), (o {name: '5 seans'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_724'}]->(o);
MATCH (s {name: 'Rehabilitasyon'}), (o {name: '5 seans'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_724'}]->(o);
MATCH (s {name: 'Eswt'}), (o {name: '5 seans'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_724'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Fiziksel tıp ve rehabilitasyon'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_728'}]->(o);
MATCH (s {name: 'Rehabilitasyon'}), (o {name: '30 seans'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_733'}]->(o);
MATCH (s {name: 'Fizik tedavi'}), (o {name: '30 seans'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_738'}]->(o);
MATCH (s {name: 'Fizik tedavi'}), (o {name: '60 seans'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_738'}]->(o);
MATCH (s {name: 'Rehabilitasyon'}), (o {name: '30 seans'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_738'}]->(o);
MATCH (s {name: 'Rehabilitasyon'}), (o {name: '60 seans'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_738'}]->(o);
MATCH (s {name: 'Ivf'}), (o {name: '30 gün'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_797'}]->(o);
MATCH (s {name: 'Ivf'}), (o {name: 'Sağlık kurulu raporu'})
CREATE (s)-[:GEREKTİRİR {chunk_id: 'chunk_799'}]->(o);
MATCH (s {name: 'Ivf'}), (o {name: 'Sağlık kurulu raporu'})
CREATE (s)-[:GEREKTİRİR {chunk_id: 'chunk_812'}]->(o);
MATCH (s {name: 'Ivf'}), (o {name: 'Sağlık kurulu raporu'})
CREATE (s)-[:GEREKTİRİR {chunk_id: 'chunk_821'}]->(o);
MATCH (s {name: 'Ivf'}), (o {name: 'Sağlık kurulu raporu'})
CREATE (s)-[:GEREKTİRİR {chunk_id: 'chunk_822'}]->(o);
MATCH (s {name: 'Ivf'}), (o {name: 'Sağlık kurulu raporu'})
CREATE (s)-[:GEREKTİRİR {chunk_id: 'chunk_842'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Fiziksel tıp ve rehabilitasyon'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_852'}]->(o);
MATCH (s {name: 'Rehabilitasyon'}), (o {name: 'Sağlık kurulu raporu'})
CREATE (s)-[:GEREKTİRİR {chunk_id: 'chunk_874'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Fiziksel tıp ve rehabilitasyon'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_874'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Ortopedi'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_874'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Nöroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_874'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_891'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_892'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_901'}]->(o);
MATCH (s {name: 'Organ nakli'}), (o {name: 'Sağlık kurulu raporu'})
CREATE (s)-[:GEREKTİRİR {chunk_id: 'chunk_937'}]->(o);
MATCH (s {name: 'Birinci basamak'}), (o {name: 'Ikinci basamak'})
CREATE (s)-[:SEVK_EDER {chunk_id: 'chunk_986'}]->(o);
MATCH (s {name: 'Kemoterapi'}), (o {name: 'Sağlık kurulu raporu'})
CREATE (s)-[:GEREKTİRİR {chunk_id: 'chunk_1029'}]->(o);
MATCH (s {name: 'Radyoterapi'}), (o {name: 'Sağlık kurulu raporu'})
CREATE (s)-[:GEREKTİRİR {chunk_id: 'chunk_1029'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Nefroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_1031'}]->(o);
MATCH (s {name: 'Birinci basamak'}), (o {name: 'Üçüncü basamak'})
CREATE (s)-[:SEVK_EDER {chunk_id: 'chunk_1088'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Fiziksel tıp ve rehabilitasyon'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_1160'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Ortopedi'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_1160'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Ortopedi'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_1265'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_1274'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Ortopedi'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_1352'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Ortopedi'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_1354'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Göğüs hastalıkları'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_1391'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Nöroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_1391'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Psikiyatri'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_1391'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Göğüs hastalıkları'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_1406'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Nöroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_1406'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Göğüs hastalıkları'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_1411'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Nöroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_1411'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Fiziksel tıp ve rehabilitasyon'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_1426'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Ortopedi'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_1426'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Nöroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_1426'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Fiziksel tıp ve rehabilitasyon'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_1431'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Ortopedi'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_1431'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Nöroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_1431'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Göğüs hastalıkları'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_1522'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Ortopedi'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_1552'}]->(o);
MATCH (s {name: 'Kemoterapi'}), (o {name: '5 gün'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_1745'}]->(o);
MATCH (s {name: 'Kemoterapi'}), (o {name: 'Götürü bedel'})
CREATE (s)-[:ÖDEME_YÖNTEMİ {chunk_id: 'chunk_1745'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Nefroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_1811'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Fiziksel tıp ve rehabilitasyon'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_1828'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Fiziksel tıp ve rehabilitasyon'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_1830'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Fiziksel tıp ve rehabilitasyon'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_1859'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Fiziksel tıp ve rehabilitasyon'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_1875'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Fiziksel tıp ve rehabilitasyon'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_1879'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Nefroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_1881'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Fiziksel tıp ve rehabilitasyon'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_1893'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Fiziksel tıp ve rehabilitasyon'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_1920'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Fiziksel tıp ve rehabilitasyon'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_1947'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Fiziksel tıp ve rehabilitasyon'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_1955'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Fiziksel tıp ve rehabilitasyon'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_1958'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Nefroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_1999'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Fiziksel tıp ve rehabilitasyon'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2032'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Fiziksel tıp ve rehabilitasyon'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2065'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Nöroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2075'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Psikiyatri'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2075'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Psikiyatri'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2076'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Nöroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2079'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Psikiyatri'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2079'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Nöroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2080'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Psikiyatri'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2080'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Psikiyatri'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2082'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Göğüs hastalıkları'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2089'}]->(o);
MATCH (s {name: 'Kemoterapi'}), (o {name: '5 gün'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_2097'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2097'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Nefroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2097'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Fiziksel tıp ve rehabilitasyon'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2100'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Nöroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2100'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Fiziksel tıp ve rehabilitasyon'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2101'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Ortopedi'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2101'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Nöroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2101'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2109'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2113'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2142'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2146'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2158'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2171'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Nefroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2171'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2174'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Kardiyoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2191'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Göğüs hastalıkları'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2191'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Nöroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2191'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Kardiyoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2191'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Göğüs hastalıkları'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2191'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Nöroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2191'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2203'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Nöroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2203'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2215'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2216'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Nöroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2216'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Nefroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2229'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Nefroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2243'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2262'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2329'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2348'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Nefroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2348'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Nöroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2348'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2372'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2379'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Nöroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2379'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2386'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Nöroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2386'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Kardiyoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2417'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Göğüs hastalıkları'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2417'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Psikiyatri'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2500'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2546'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2552'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Göğüs hastalıkları'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2552'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2554'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2555'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2558'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2560'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2563'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2565'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2566'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2570'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2571'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2573'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2585'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2586'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2587'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2612'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2613'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2628'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2629'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2632'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2634'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2637'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2638'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2647'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2649'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2651'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2653'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Göğüs hastalıkları'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2653'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2663'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2668'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Göğüs hastalıkları'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2668'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2669'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2671'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2672'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2675'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2676'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2681'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2683'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2685'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2687'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2715'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2723'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2726'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2732'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2736'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2737'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2739'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2740'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2741'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2742'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2746'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2755'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2759'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2760'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2785'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2788'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2792'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2794'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2798'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2806'}]->(o);
MATCH (s {name: 'Kemoterapi'}), (o {name: 'Sağlık kurulu raporu'})
CREATE (s)-[:GEREKTİRİR {chunk_id: 'chunk_2809'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2828'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2831'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2832'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2834'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2835'}]->(o);
MATCH (s {name: 'Kemoterapi'}), (o {name: 'Sağlık kurulu raporu'})
CREATE (s)-[:GEREKTİRİR {chunk_id: 'chunk_2838'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2838'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2847'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2854'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2855'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2857'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2858'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2859'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2861'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2868'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2870'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Göğüs hastalıkları'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2870'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2876'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2881'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Nefroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2885'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Nöroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2898'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Nöroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2903'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2962'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2964'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2973'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2974'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2979'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2987'}]->(o);
MATCH (s {name: 'Kemoterapi'}), (o {name: 'Sağlık kurulu raporu'})
CREATE (s)-[:GEREKTİRİR {chunk_id: 'chunk_2990'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2990'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_2993'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3000'}]->(o);
MATCH (s {name: 'Kemoterapi'}), (o {name: '7 gün'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_3006'}]->(o);
MATCH (s {name: 'Kemoterapi'}), (o {name: '7 gün'})
CREATE (s)-[:SÜRE_SINIRI {chunk_id: 'chunk_3007'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3039'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3044'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3052'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3053'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3061'}]->(o);
MATCH (s {name: 'Kemoterapi'}), (o {name: 'Sağlık kurulu raporu'})
CREATE (s)-[:GEREKTİRİR {chunk_id: 'chunk_3063'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3063'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3067'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Kardiyoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3074'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Kardiyoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3075'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Nöroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3075'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Kardiyoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3078'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Kardiyoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3083'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Kardiyoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3084'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Kardiyoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3095'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Kardiyoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3103'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Göğüs hastalıkları'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3103'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Nöroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3103'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Kardiyoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3113'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Göğüs hastalıkları'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3113'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Kardiyoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3123'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Kardiyoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3124'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3130'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3131'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Göğüs hastalıkları'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3139'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Nefroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3146'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3160'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Fiziksel tıp ve rehabilitasyon'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3160'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Ortopedi'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3160'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3162'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Fiziksel tıp ve rehabilitasyon'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3162'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Ortopedi'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3162'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3165'}]->(o);
MATCH (s {name: 'Rehabilitasyon'}), (o {name: 'Sağlık kurulu raporu'})
CREATE (s)-[:GEREKTİRİR {chunk_id: 'chunk_3169'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3169'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Fiziksel tıp ve rehabilitasyon'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3169'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Ortopedi'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3169'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3170'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Fiziksel tıp ve rehabilitasyon'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3170'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Ortopedi'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3170'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Fiziksel tıp ve rehabilitasyon'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3173'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Ortopedi'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3173'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3177'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3179'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3183'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Nöroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3189'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Nöroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3190'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Kardiyoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3193'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Göğüs hastalıkları'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3193'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Tıbbi onkoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3200'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Göğüs hastalıkları'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3233'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Göğüs hastalıkları'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3234'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Göğüs hastalıkları'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3242'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Göğüs hastalıkları'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3243'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Göğüs hastalıkları'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3251'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Göğüs hastalıkları'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3253'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Göğüs hastalıkları'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3255'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Kardiyoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3258'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Göğüs hastalıkları'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3258'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Göğüs hastalıkları'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3264'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Göğüs hastalıkları'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3278'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Göğüs hastalıkları'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3280'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Nöroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3288'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Nöroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3289'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Nöroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3290'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Nöroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3291'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Nöroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3293'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Kardiyoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3297'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Kardiyoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3372'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3372'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Nöroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3372'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Kardiyoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3374'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3374'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Nöroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3374'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Kardiyoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3377'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3377'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Kardiyoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3391'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3391'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Nöroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3391'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Kardiyoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3394'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Nöroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3394'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Kardiyoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3395'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Nöroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3395'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Kardiyoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3402'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Kardiyoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3409'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3409'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3410'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Fiziksel tıp ve rehabilitasyon'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3410'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Ortopedi'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3410'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Kardiyoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3427'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Göğüs hastalıkları'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3427'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Kardiyoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3439'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Göğüs hastalıkları'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3439'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Nefroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3495'}]->(o);
MATCH (s {name: 'Rehabilitasyon'}), (o {name: 'Sağlık kurulu raporu'})
CREATE (s)-[:GEREKTİRİR {chunk_id: 'chunk_3551'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3551'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Fiziksel tıp ve rehabilitasyon'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3551'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Ortopedi'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3551'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Nöroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3551'}]->(o);
MATCH (s {name: 'Rehabilitasyon'}), (o {name: 'Sağlık kurulu raporu'})
CREATE (s)-[:GEREKTİRİR {chunk_id: 'chunk_3552'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3552'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Nefroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3552'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Fiziksel tıp ve rehabilitasyon'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3552'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Ortopedi'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3552'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Nöroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3552'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3553'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Nöroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3553'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3555'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Fiziksel tıp ve rehabilitasyon'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3555'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Nöroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3555'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3556'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Fiziksel tıp ve rehabilitasyon'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3556'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Ortopedi'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3556'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Nöroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3556'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3558'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Fiziksel tıp ve rehabilitasyon'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3558'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Ortopedi'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3558'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Nöroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3558'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Ortopedi'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3560'}]->(o);
MATCH (s {name: 'Fizik tedavi'}), (o {name: 'Sağlık kurulu raporu'})
CREATE (s)-[:GEREKTİRİR {chunk_id: 'chunk_3562'}]->(o);
MATCH (s {name: 'Rehabilitasyon'}), (o {name: 'Sağlık kurulu raporu'})
CREATE (s)-[:GEREKTİRİR {chunk_id: 'chunk_3562'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Ortopedi'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3562'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Nöroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3562'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Nöroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3564'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Nöroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3565'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Nöroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3566'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Nöroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3568'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3571'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3577'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Kardiyoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3581'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3581'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Kardiyoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3583'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3583'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3585'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3587'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3592'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3596'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3598'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Nöroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3604'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Psikiyatri'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3604'}]->(o);
MATCH (s {name: 'Ivf'}), (o {name: '1.2 maddesi'})
CREATE (s)-[:MADDE_REF {chunk_id: 'chunk_3638'}]->(o);
MATCH (s {name: 'Ivf'}), (o {name: 'Sağlık kurulu raporu'})
CREATE (s)-[:GEREKTİRİR {chunk_id: 'chunk_3643'}]->(o);
MATCH (s {name: 'Ivf'}), (o {name: 'Katılım payı'})
CREATE (s)-[:ÖDEME_YÖNTEMİ {chunk_id: 'chunk_3645'}]->(o);
MATCH (s {name: 'Ivf'}), (o {name: 'Sağlık kurulu raporu'})
CREATE (s)-[:GEREKTİRİR {chunk_id: 'chunk_3648'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Nöroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3658'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Göğüs hastalıkları'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3663'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Göğüs hastalıkları'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3688'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Göğüs hastalıkları'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3694'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3704'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3706'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3711'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3715'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Nöroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3719'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Nöroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3722'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Ortopedi'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3732'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Nöroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3732'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Nöroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3740'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3744'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Nöroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3744'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Kardiyoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3748'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3748'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Nefroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3753'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3759'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3767'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3809'}]->(o);
MATCH (s {name: 'Kemik iliği nakli'}), (o {name: 'Sağlık kurulu raporu'})
CREATE (s)-[:GEREKTİRİR {chunk_id: 'chunk_3813'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Kardiyoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3819'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Nöroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3822'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3827'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Ortopedi'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3827'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3828'}]->(o);
MATCH (s {name: 'Uzman hekim raporu'}), (o {name: 'Ortopedi'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3828'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3834'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Nefroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3847'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Nöroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3850'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Kardiyoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3878'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Endokrinoloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3889'}]->(o);
MATCH (s {name: 'Sağlık kurulu raporu'}), (o {name: 'Nöroloji'})
CREATE (s)-[:UZMANLIK_GEREKTİRİR {chunk_id: 'chunk_3889'}]->(o);