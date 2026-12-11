set search_path = cvp, public;
create sequence if not exists conjuntomuestral_conjuntomuestral_seq owned by conjuntomuestral.conjuntomuestral;
grant select, usage on sequence conjuntomuestral_conjuntomuestral_seq to cvp_administrador;
