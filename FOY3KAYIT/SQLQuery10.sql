SELECT
    C.ad,
    C.soyad,
    U.unvan_calisan
FROM
    calisanlar C
INNER JOIN
    unvan U ON C.calisan_id = U.unvan_calisan_id
WHERE
    U.unvan_calisan IN ('Yönetici', 'Müdür');