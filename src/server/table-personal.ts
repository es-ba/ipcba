"use strict";
import { Context, TableDefinition } from "backend-plus";

export const personal = (context: Context): TableDefinition => {
  const puedeEditar = context.user.usu_rol === 'programador' || context.user.usu_rol === 'analista' || context.user.usu_rol === 'coordinador' || context.user.usu_rol === 'migracion';
  return {
    name: 'personal',
    tableName: 'personal',
    //title:'Personal',
    editable: puedeEditar,
    allow: {
      insert: puedeEditar,
      delete: false,
      update: puedeEditar,
    },
    fields: [
      { name: 'persona', typeName: 'text', dataLength:10, nullable: false, allow: { update: puedeEditar } },
      { name: 'labor', typeName: 'text', dataLength:1, nullable: false, allow: { update: puedeEditar } },
      { name: 'nombre', typeName: 'text', dataLength:100, isName: true, allow: { update: puedeEditar } },
      { name: 'apellido', typeName: 'text', dataLength:100, isName: true, allow: { update: puedeEditar } },
      { name: 'username', typeName: 'text', dataLength:100, allow: { update: puedeEditar } },
      { name: 'activo', typeName: 'text', dataLength:1, nullable: false, defaultValue: 'S', allow: { update: puedeEditar } },
      { name: 'super_labor', typeName: 'text', dataLength:1, defaultValue: 'N', allow: { update: puedeEditar } },
      { name: 'id_instalacion', typeName: 'integer', allow: { update: false } },
      { name: 'ipad', typeName: 'text', editable: false, allow: { update: false } },
    ],
    primaryKey: ['persona'],
    foreignKeys: [
      { references: 'instalaciones', fields: ['id_instalacion'] },
    ],
    constraints: [
      { constraintType: 'unique', consName: 'personal_username_uk', fields: ['username'] },
    ]
  };
}