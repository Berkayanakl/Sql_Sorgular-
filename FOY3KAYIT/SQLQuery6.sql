SELECT
    B.birim_ad,
    COUNT(C.calisan_id) AS Calisan_Sayisi 
FROM
    birimler B
INNER JOIN
    calisanlar C ON B.birim_id = C.calisan_birim_id
GROUP BY
    B.birim_ad; 