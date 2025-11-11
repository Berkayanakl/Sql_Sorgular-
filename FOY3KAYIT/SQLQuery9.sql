SELECT
    C.ad,
    C.soyad,
    B.birim_ad,         
    U.unvan_calisan,   
    I.ikramiye_ucret    
FROM
    calisanlar C
INNER JOIN birimler B ON C.calisan_birim_id = B.birim_id 
INNER JOIN ikramiye I ON C.calisan_id = I.ikramiye_calisan_id 
INNER JOIN unvan U ON C.calisan_id = U.unvan_calisan_id       
ORDER BY
    C.soyad, I.ikramiye_ucret DESC;