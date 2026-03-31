CREATE OR REPLACE PROCEDURE prc_ClearAllTables()
LANGUAGE plpgsql
AS $$
BEGIN
    DELETE FROM group_schudule;
    DELETE FROM training_lestener;
    DELETE FROM skills_training;
    
    DELETE FROM credentials;
    DELETE FROM training;
    
    DELETE FROM skills;
    DELETE FROM listener;
    DELETE FROM contract;

    RAISE NOTICE 'Все таблицы базы очищены (Этап 2)';
END;
$$;