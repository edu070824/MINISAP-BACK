using {
  proy.deudor.VW_DEUDORES_RESUMEN_2023,
  proy.deudor.VW_DEUDORES_MOV_2023,
  proy.deudor.VW_DEUDORES_HIST_2022
} from '../db/schema';

@path: '/odata/v4/deudores'
service DeudoresService {

  @readonly
  entity DeudoresResumen as projection on VW_DEUDORES_RESUMEN_2023 {
    *,
    movimientos : redirected to DeudoresMov,
    historico   : redirected to DeudoresHist
  };

  @readonly
  entity DeudoresMov as projection on VW_DEUDORES_MOV_2023;

  @readonly
  entity DeudoresHist as projection on VW_DEUDORES_HIST_2022;

}