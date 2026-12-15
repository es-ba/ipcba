ALTER TABLE cvp.formulariosimportados SET SCHEMA mant;
ALTER FUNCTION cvp.hisc_formulariosimportados_trg() SET SCHEMA mant;

ALTER TABLE cvp.locks SET SCHEMA mant;

DROP TRIGGER IF EXISTS novespinf_abi_trg ON cvp.novespinf;
DROP TRIGGER IF EXISTS novespinf_modi_trg ON cvp.novespinf;
ALTER TABLE cvp.novespinf SET SCHEMA mant;
ALTER FUNCTION cvp.hisc_novespinf_trg SET SCHEMA mant;

DROP TRIGGER IF EXISTS novext_abi_trg ON cvp.novext;
DROP TRIGGER IF EXISTS novext_modi_trg ON cvp.novext;
ALTER TABLE cvp.novext SET SCHEMA mant;
ALTER FUNCTION cvp.hisc_novext_trg SET SCHEMA mant;

ALTER TABLE cvp.pasoatraves SET SCHEMA mant;
ALTER FUNCTION cvp.hisc_pasoatraves_trg SET SCHEMA mant;
ALTER FUNCTION cvp.pasoatraves_trg SET SCHEMA mant;

ALTER TABLE cvp.personalmigtemp SET SCHEMA mant;
ALTER FUNCTION cvp.hisc_personalmigtemp_trg() SET SCHEMA mant;

DROP TRIGGER IF EXISTS variedades_modi_trg ON cvp.variedades;
ALTER TABLE cvp.variedades SET SCHEMA mant;
ALTER FUNCTION cvp.hisc_variedades_trg SET SCHEMA mant;
