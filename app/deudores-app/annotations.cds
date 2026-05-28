using DeudoresService as service from '../../srv/deudores-service';

// ============================================================
// LIST REPORT - Tabla principal de deudores
// ============================================================
annotate service.DeudoresResumen with @(

  // Campos disponibles para filtrar
  UI.SelectionFields: [
    DEBITOR,
    COMP_CODE,
    SALDO_NETO
  ],

  // Columnas de la tabla del List Report
  UI.LineItem: [
    { $Type: 'UI.DataField', Value: DEBITOR,        Label: 'Deudor'         },
    { $Type: 'UI.DataField', Value: COMP_CODE,      Label: 'Sociedad'       },
    { $Type: 'UI.DataField', Value: NUM_DOCUMENTOS, Label: 'Nº Documentos'  },
    { $Type: 'UI.DataField', Value: TOTAL_DEBITO,   Label: 'Total Débito'   },
    { $Type: 'UI.DataField', Value: TOTAL_CREDITO,  Label: 'Total Crédito'  },
    { $Type: 'UI.DataField', Value: SALDO_NETO,     Label: 'Saldo Neto',    @UI.Importance: #High },
    { $Type: 'UI.DataField', Value: DOC_CURRCY,     Label: 'Moneda Doc.'    },
    { $Type: 'UI.DataField', Value: LOC_CURRCY,     Label: 'Moneda Local'   },
    { $Type: 'UI.DataField', Value: ULTIMA_FECHA,   Label: 'Última Fecha'   }
  ],

  // ============================================================
  // OBJECT PAGE - Detalle del deudor
  // ============================================================

  // Título de la Object Page
  UI.HeaderInfo: {
    TypeName       : 'Deudor',
    TypeNamePlural : 'Deudores',
    Title          : { Value: DEBITOR },
    Description    : { Value: COMP_CODE }
  },

  // Datos clave en el header (en una fila destacada)
  UI.HeaderFacets: [
    {
      $Type        : 'UI.ReferenceFacet',
      Target       : '@UI.FieldGroup#ResumenHeader',
      Label        : 'Resumen'
    }
  ],

  // Grupo de campos del resumen
  UI.FieldGroup #ResumenHeader: {
    Data: [
      { $Type: 'UI.DataField', Value: NUM_DOCUMENTOS, Label: 'Nº Documentos' },
      { $Type: 'UI.DataField', Value: TOTAL_DEBITO,   Label: 'Total Débito'  },
      { $Type: 'UI.DataField', Value: TOTAL_CREDITO,  Label: 'Total Crédito' },
      { $Type: 'UI.DataField', Value: SALDO_NETO,     Label: 'Saldo Neto'    },
      { $Type: 'UI.DataField', Value: ULTIMA_FECHA,   Label: 'Última Fecha'  }
    ]
  },

  // Secciones de la Object Page (las "pestañas" debajo del header)
  UI.Facets: [
    {
      $Type        : 'UI.ReferenceFacet',
      ID           : 'MovimientosFacet',
      Label        : 'Movimientos 2023',
      Target       : 'movimientos/@UI.LineItem'
    },
    {
      $Type        : 'UI.ReferenceFacet',
      ID           : 'HistoricoFacet',
      Label        : 'Histórico 2022',
      Target       : 'historico/@UI.LineItem'
    }
  ]

);

// ============================================================
// MOVIMIENTOS 2023 - Tabla embebida en Object Page
// ============================================================
annotate service.DeudoresMov with @(
  UI.LineItem: [
    { $Type: 'UI.DataField', Value: FISCPER,     Label: 'Período'      },
    { $Type: 'UI.DataField', Value: DOC_DATE,    Label: 'Fecha Doc.'   },
    { $Type: 'UI.DataField', Value: POSTNG_DATE, Label: 'Contab.'      },
    { $Type: 'UI.DataField', Value: NETDUEDATE,  Label: 'Vencimiento'  },
    { $Type: 'UI.DataField', Value: GL_ACCOUNT,  Label: 'Cuenta'       },
    { $Type: 'UI.DataField', Value: DEBIT_LC,    Label: 'Débito'       },
    { $Type: 'UI.DataField', Value: CREDIT_LC,   Label: 'Crédito'      },
    { $Type: 'UI.DataField', Value: DOC_CURRCY,  Label: 'Moneda'       },
    { $Type: 'UI.DataField', Value: AC_DOC_TYP,  Label: 'Tipo Doc.'    },
    { $Type: 'UI.DataField', Value: DOCSTAT,     Label: 'Estado'       }
  ]
);

// ============================================================
// HISTÓRICO 2022 - Tabla embebida en Object Page
// ============================================================
annotate service.DeudoresHist with @(
  UI.LineItem: [
    { $Type: 'UI.DataField', Value: FISCPER,    Label: 'Período'    },
    { $Type: 'UI.DataField', Value: DOC_DATE,   Label: 'Fecha Doc.' },
    { $Type: 'UI.DataField', Value: GL_ACCOUNT, Label: 'Cuenta'     },
    { $Type: 'UI.DataField', Value: DEBIT_LC,   Label: 'Débito'     },
    { $Type: 'UI.DataField', Value: CREDIT_LC,  Label: 'Crédito'    },
    { $Type: 'UI.DataField', Value: DOC_CURRCY, Label: 'Moneda'     }
  ]
);
