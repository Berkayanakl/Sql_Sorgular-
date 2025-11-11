SELECT
    C.ad,
    C.soyad,
    C.maas
FROM
    calisanlar C
INNER JOIN
    birimler B ON C.calisan_birim_id = B.birim_id
WHERE
    B.birim_ad IN ('Yazýlým', 'Donaným');