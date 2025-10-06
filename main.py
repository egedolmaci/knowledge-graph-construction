import re
import json
from docx import Document

# --- 1. DOCX YÜKLE ---
def load_docx(path):
    doc = Document(path)
    paragraphs = [p.text.strip() for p in doc.paragraphs if p.text.strip()]
    return paragraphs

# --- 2. SUT'A ÖZEL ENTITY LİSTELERİ ---
ILAC_LIST = ["Trastuzumab", "Rituksimab", "Pertuzumab", "Bevacizumab", "Cetuximab", 
             "Panitumumab", "Aflibercept", "Ramucirumab", "Atezolizumab", "Pembrolizumab"]

TEDAVI_LIST = ["hemodiyaliz", "periton diyalizi", "fizik tedavi", "rehabilitasyon",
               "kemoterapi", "radyoterapi", "IVF", "organ nakli", "kemik iliği nakli",
               "hiperbarik oksijen", "ESWL", "ESWT"]

BASAMAK_LIST = ["birinci basamak", "ikinci basamak", "üçüncü basamak"]

RAPOR_LIST = ["sağlık kurulu raporu", "uzman hekim raporu", "engellilik raporu",
              "maluliyet raporu", "kontrol raporu"]

UZMANLIK_LIST = ["tıbbi onkoloji", "kardiyoloji", "endokrinoloji", "nefroloji",
                 "göğüs hastalıkları", "fiziksel tıp ve rehabilitasyon", 
                 "ortopedi", "nöroloji", "psikiyatri"]

ODEME_LIST = ["katılım payı", "ilave ücret", "tanıya dayalı ödeme", "hizmet başı ödeme",
              "global bütçe", "götürü bedel"]

# --- 3. REGEX PATTERN'LER ---
SUT_CODE_REGEX = re.compile(r"P?\d{3,6}|EK-\d+/[A-ZÇĞİÖŞÜ]+")
MADDE_REGEX = re.compile(r"(\d+\.\d+\.?\d*\.?\d*)\s*madde")
SURE_REGEX = re.compile(r"(\d+)\s*(gün|ay|yıl|seans|saat|hafta)")
UCRET_REGEX = re.compile(r"(\d+\.?\d*)\s*(TL|Euro|USD|kuruş)")
ORAN_REGEX = re.compile(r"%\s*(\d+)")

# --- 4. GELİŞMİŞ ENTITY EXTRACTION ---
def extract_entities(text):
    entities = []
    text_lower = text.lower()
    
    # İlaçlar
    for ilac in ILAC_LIST:
        if ilac.lower() in text_lower:
            entities.append(("İlaç", ilac))
    
    # Tedaviler
    for tedavi in TEDAVI_LIST:
        if tedavi.lower() in text_lower:
            entities.append(("Tedavi", tedavi.capitalize()))
    
    # Basamaklar
    for basamak in BASAMAK_LIST:
        if basamak.lower() in text_lower:
            entities.append(("Basamak", basamak.capitalize()))
    
    # Raporlar
    for rapor in RAPOR_LIST:
        if rapor.lower() in text_lower:
            entities.append(("Rapor", rapor.capitalize()))
    
    # Uzmanlıklar
    for uzmanlik in UZMANLIK_LIST:
        if uzmanlik.lower() in text_lower:
            entities.append(("Uzmanlık", uzmanlik.capitalize()))
    
    # Ödeme yöntemleri
    for odeme in ODEME_LIST:
        if odeme.lower() in text_lower:
            entities.append(("Ödeme", odeme.capitalize()))
    
    # SUT kodları
    for code in SUT_CODE_REGEX.findall(text):
        entities.append(("SUT_Kodu", code))
    
    # Madde referansları
    for madde in MADDE_REGEX.findall(text):
        entities.append(("Madde", f"{madde} maddesi"))
    
    # Süreler
    for sure in SURE_REGEX.findall(text):
        entities.append(("Süre", f"{sure[0]} {sure[1]}"))
    
    # Ücretler
    for ucret in UCRET_REGEX.findall(text):
        entities.append(("Ücret", f"{ucret[0]} {ucret[1]}"))
    
    # Oranlar
    for oran in ORAN_REGEX.findall(text):
        entities.append(("Oran", f"%{oran}"))
    
    return entities

# --- 5. SUT'A ÖZEL RELATION EXTRACTION ---
def extract_relations(text, entities):
    triples = []
    text_lower = text.lower()
    
    # Entity'leri türlerine göre grupla
    entity_dict = {}
    for ent_type, ent_value in entities:
        if ent_type not in entity_dict:
            entity_dict[ent_type] = []
        entity_dict[ent_type].append(ent_value)
    
    # SEVK ilişkileri
    if "sevk" in text_lower:
        basamaklar = entity_dict.get("Basamak", [])
        if len(basamaklar) >= 2:
            triples.append((basamaklar[0], "SEVK_EDER", basamaklar[1]))
    
    # GEREKTİRİR ilişkileri
    if any(word in text_lower for word in ["gerekli", "gerekir", "şartıyla", "istinaden"]):
        for tedavi in entity_dict.get("Tedavi", []):
            for rapor in entity_dict.get("Rapor", []):
                triples.append((tedavi, "GEREKTİRİR", rapor))
    
    # SÜRE_SINIRI ilişkileri
    for tedavi in entity_dict.get("Tedavi", []):
        for sure in entity_dict.get("Süre", []):
            if "seans" in sure or "gün" in sure:
                triples.append((tedavi, "SÜRE_SINIRI", sure))
    
    # ÖDEME_YÖNTEMİ ilişkileri
    for tedavi in entity_dict.get("Tedavi", []):
        for odeme in entity_dict.get("Ödeme", []):
            triples.append((tedavi, "ÖDEME_YÖNTEMİ", odeme))
    
    # ÜCRET ilişkileri
    if "katılım payı" in text_lower or "ücret" in text_lower:
        for basamak in entity_dict.get("Basamak", []):
            for ucret in entity_dict.get("Ücret", []):
                triples.append((basamak, "KATILIM_PAYI", ucret))
    
    # UZMANLIK_GEREKTİRİR ilişkileri
    for rapor in entity_dict.get("Rapor", []):
        for uzmanlik in entity_dict.get("Uzmanlık", []):
            if "uzman" in text_lower:
                triples.append((rapor, "UZMANLIK_GEREKTİRİR", uzmanlik))
    
    # MADDE_REF ilişkileri
    for tedavi in entity_dict.get("Tedavi", []):
        for madde in entity_dict.get("Madde", []):
            triples.append((tedavi, "MADDE_REF", madde))
    
    return triples

# --- 6. CHUNK-TRIPLE BAĞLANTISI İÇİN METADATA ---
def process_docx_with_chunks(path, out_json="sut_triples.json"):
    paragraphs = load_docx(path)
    
    all_triples = []
    chunk_metadata = []
    
    for idx, para in enumerate(paragraphs):
        if len(para) < 20:  # Çok kısa paragrafları atla
            continue
            
        chunk_id = f"chunk_{idx}"
        entities = extract_entities(para)
        triples = extract_relations(para, entities)
        
        # Her triple için chunk bilgisini sakla
        for s, p, o in triples:
            triple_obj = {
                "id": f"triple_{len(all_triples)}",
                "subject": s,
                "predicate": p,
                "object": o,
                "chunk_id": chunk_id,
                "source_text": para[:200] + "..." if len(para) > 200 else para
            }
            all_triples.append(triple_obj)
        
        # Chunk metadata
        chunk_metadata.append({
            "chunk_id": chunk_id,
            "text": para,
            "entities": entities,
            "triple_count": len(triples)
        })
    
    # Sonuçları kaydet
    output = {
        "triples": all_triples,
        "chunks": chunk_metadata,
        "stats": {
            "total_triples": len(all_triples),
            "total_chunks": len(chunk_metadata),
            "unique_subjects": len(set(t["subject"] for t in all_triples)),
            "unique_predicates": len(set(t["predicate"] for t in all_triples)),
            "unique_objects": len(set(t["object"] for t in all_triples))
        }
    }
    
    with open(out_json, "w", encoding="utf-8") as f:
        json.dump(output, f, ensure_ascii=False, indent=2)
    
    print(f"✓ {len(all_triples)} triple çıkarıldı")
    print(f"✓ {len(chunk_metadata)} chunk işlendi")
    print(f"✓ Sonuçlar {out_json} dosyasına kaydedildi")
    
    return output

# --- 7. NEO4J İÇİN CYPHER SCRIPT OLUŞTUR ---
def generate_neo4j_import(json_file, cypher_file="import_to_neo4j.cypher"):
    with open(json_file, 'r', encoding='utf-8') as f:
        data = json.load(f)
    
    triples = data["triples"]
    
    cypher_commands = []
    cypher_commands.append("// SUT Knowledge Graph Import Script")
    cypher_commands.append("// Clear existing data (optional)")
    cypher_commands.append("// MATCH (n) DETACH DELETE n;")
    cypher_commands.append("")
    
    # Unique node'ları topla
    nodes = {}
    for t in triples:
        # Subject node
        if t["subject"] not in nodes:
            node_type = determine_node_type(t["subject"])
            nodes[t["subject"]] = node_type
        
        # Object node
        if t["object"] not in nodes:
            node_type = determine_node_type(t["object"])
            nodes[t["object"]] = node_type
    
    # Node'ları oluştur
    cypher_commands.append("// Create nodes")
    for node_name, node_type in nodes.items():
        safe_name = node_name.replace("'", "\\'")
        cypher = f"MERGE (n:{node_type} {{name: '{safe_name}'}});"
        cypher_commands.append(cypher)
    
    cypher_commands.append("")
    cypher_commands.append("// Create relationships")
    
    # Relationship'leri oluştur
    for t in triples:
        safe_subject = t["subject"].replace("'", "\\'")
        safe_object = t["object"].replace("'", "\\'")
        safe_predicate = t["predicate"].replace(" ", "_")
        
        cypher = f"""MATCH (s {{name: '{safe_subject}'}}), (o {{name: '{safe_object}'}})
CREATE (s)-[:{safe_predicate} {{chunk_id: '{t["chunk_id"]}'}}]->(o);"""
        cypher_commands.append(cypher)
    
    # Cypher dosyasına yaz
    with open(cypher_file, "w", encoding="utf-8") as f:
        f.write("\n".join(cypher_commands))
    
    print(f"✓ Neo4j import script {cypher_file} oluşturuldu")
    print(f"✓ {len(nodes)} node, {len(triples)} relationship")
    
    return cypher_file

def determine_node_type(text):
    """Entity'nin tipini belirle"""
    text_lower = text.lower()
    
    if any(ilac.lower() in text_lower for ilac in ILAC_LIST):
        return "Ilac"
    elif any(tedavi in text_lower for tedavi in TEDAVI_LIST):
        return "Tedavi"
    elif "basamak" in text_lower:
        return "Basamak"
    elif "rapor" in text_lower:
        return "Rapor"
    elif "madde" in text_lower:
        return "Madde"
    elif "TL" in text or "Euro" in text:
        return "Ucret"
    elif "gün" in text or "ay" in text or "seans" in text:
        return "Sure"
    else:
        return "Entity"

# --- 8. ANA ÇALIŞTIRMA ---
if __name__ == "__main__":
    # 1. Triple'ları çıkar ve JSON'a kaydet
    print("1. SUT belgesinden triple'lar çıkarılıyor...")
    result = process_docx_with_chunks("SUT.docx", "sut_triples.json")
    
    # 2. Neo4j import script'i oluştur
    print("\n2. Neo4j Cypher import script oluşturuluyor...")
    cypher_file = generate_neo4j_import("sut_triples.json")
    
    print("\n✅ İşlem tamamlandı!")
    print("\nSonraki adımlar:")
    print("1. Neo4j Desktop'ı açın")
    print("2. Yeni bir database oluşturun ve başlatın")
    print(f"3. {cypher_file} dosyasındaki komutları Neo4j Browser'da çalıştırın")
    print("4. Test sorgusu: MATCH (n) RETURN n LIMIT 25")