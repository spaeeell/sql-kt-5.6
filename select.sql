SELECT 
    l.lastname_listener || ' ' || l.firstname_listener AS "Слушатель",
    c.number_contract AS "№ Договора",
    t.format_training AS "Формат",
    t.tuitio_fees_training AS "Стоимость"
FROM listener l
JOIN training_lestener tl ON l.login_listener = tl.login_listener
JOIN training t ON tl.id_training = t.id_training
JOIN contract c ON t.number_contract_training::integer = c.number_contract;