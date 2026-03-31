CREATE OR REPLACE PROCEDURE prc_LoadSampleData()
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO contract (number_contract, date_of_condusion_contract) VALUES 
    (101, '2023-09-01'), 
    (102, '2023-10-15');


    INSERT INTO listener (
        login_listener, password_listener, snils_listener, series_listener, 
        number_listener, birhtday_listener, firstname_listener, lastname_listener, 
        middlename_listener, contact_info_listener, city_listener
    ) VALUES 
    (1, 'pass123', 12345678901, 4611, 885247, '1995-05-20', 'Максим', 'Алексеев', 'Анатольевич', 79437338216, 'Москва'),
    (2, 'qwerty', 98765432100, 4612, 774125, '1998-11-10', 'Ирина', 'Иванова', 'Дмитриевна', 79837721511, 'Москва');

    INSERT INTO credentials (login_credentials, firstname_credentials, lastname_credentials, middlename_credentials) VALUES 
    (1, 'Максим', 'Алексеев', 'Анатольевич'),
    (2, 'Ирина', 'Иванова', 'Дмитриевна');

    INSERT INTO skills (unit_code_skills, qualification_skills) VALUES 
    (1, 'Техник программист'),
    (2, 'Специалист по ИС');

    INSERT INTO training (
        id_training, total_duration_of_treining, tuitio_fees_training, 
        format_training, number_contract_training, skills_training
    ) VALUES 
    (1, '2023-12-01', 75000, 'Очный', '101', 'Разработка ПО (C#)'),
    (2, '2024-02-15', 120000, 'Дистанционный', '102', 'Разработка ИС (SQL)');

    INSERT INTO skills_training (unit_code_skills, id_skills_training) VALUES 
    (1, 1),
    (2, 2);

    INSERT INTO training_lestener (id_training, login_listener) VALUES 
    (1, 1), (1, 2),
    (2, 1);

    INSERT INTO group_schudule (
        number_group_schudule, format_group_schudule, break_group_schedule, 
        cabinet_number_group_schudule, id_group_schedule
    ) VALUES 
    (10, 'Очный', '12:00:00', 'Аудитория 101', 1),
    (20, 'Дистанционный', '15:00:00', 'Zoom 5', 2);

    RAISE NOTICE 'Данные успешно загружены (КТ5: Этап 1)';
END;
$$;
INSERT INTO listener (
    login_listener, 
    password_listener, 
    snils_listener, 
    series_listener, 
    number_listener, 
    birhtday_listener, 
    got_by_listener,
    when_by_listener,
    firstname_listener, 
    middlename_listener, 
    lastname_listener, 
    contact_info_listener, 
    city_listener,
    street_listener,
    house_listener
) VALUES 
(
    1, 'pass123', 12345678901, 4611, 885247, '1995-05-20', 
    'УВД г. Москвы', '2010-06-15',
    'Максим', 'Анатольевич', 'Алексеев', 79437338216, 
    'Москва', 'ул. Ленина', 'д. 10'
),
(
    2, 'qwerty', 98765432100, 4612, 774125, '1998-11-10', 
    'УВД г. Москвы', '2014-12-01',
    'Ирина', 'Дмитриевна', 'Иванова', 79837721511, 
    'Москва', 'ул. Мира', 'д. 5'
);

CALL prc_LoadSampleData();