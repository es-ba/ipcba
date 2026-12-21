set search_path = ccc;
set role cvpowner;

-- la definición de la tabla tiene clave primaria y la base no la tenía
do $$
begin
    if not exists (select 1 from pg_constraint where conrelid = 'ccc.gruemp'::regclass and contype = 'p') then
        alter table ccc.gruemp add constraint gruemp_pkey
            primary key (agrupacion_b1112, grupo_b1112, agrupacion_b21, grupo_b21, agrupacion, grupo);
    end if;
end;
$$;
