namespace proy.deudor;

@cds.persistence.exists
entity VW_DEUDORES_RESUMEN_2023 {
  key DEBITOR        : String(30);
      COMP_CODE      : String(20);
      DOC_CURRCY     : String(10);
      LOC_CURRCY     : String(10);
      NUM_DOCUMENTOS : Integer;
      TOTAL_DEBITO   : Decimal(15, 3);
      TOTAL_CREDITO  : Decimal(15, 3);
      SALDO_NETO     : Decimal(15, 3);
      ULTIMA_FECHA   : String(20);

      movimientos : Association to many VW_DEUDORES_MOV_2023
          on movimientos.DEBITOR = DEBITOR
         and movimientos.COMP_CODE = COMP_CODE;

      historico : Association to many VW_DEUDORES_HIST_2022
          on historico.DEBITOR = DEBITOR
         and historico.COMP_CODE = COMP_CODE;
}

@cds.persistence.exists
entity VW_DEUDORES_MOV_2023 {
  key MOV_ID      : Integer;

      DEBITOR     : String(30);
      COMP_CODE   : String(20);
      FISCPER     : String(20);
      GL_ACCOUNT  : String(30);
      DOC_DATE    : String(20);
      POSTNG_DATE : String(20);
      NETDUEDATE  : String(20);
      CLEAR_DATE  : String(20);
      DOC_CURRCY  : String(10);
      LOC_CURRCY  : String(10);
      AC_DOC_TYP  : String(20);
      DOCSTAT     : String(20);
      DEBIT_LC    : Decimal(15, 3);
      CREDIT_LC   : Decimal(15, 3);
      DEBIT_DC    : Decimal(15, 3);
      CREDIT_DC   : Decimal(15, 3);
}

@cds.persistence.exists
entity VW_DEUDORES_HIST_2022 {
  key HIST_ID    : Integer;

      DEBITOR    : String(30);
      COMP_CODE  : String(20);
      FISCPER    : String(20);
      GL_ACCOUNT : String(30);
      DOC_DATE   : String(20);
      DOC_CURRCY : String(10);
      LOC_CURRCY : String(10);
      DEBIT_LC   : Decimal(15, 3);
      CREDIT_LC  : Decimal(15, 3);
      DEBIT_DC   : Decimal(15, 3);
      CREDIT_DC  : Decimal(15, 3);
}