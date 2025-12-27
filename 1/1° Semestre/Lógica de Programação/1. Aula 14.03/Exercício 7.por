programa {
  funcao inicio() {
    
  real HorasSemanais, ValeAlimnetacao, AuxilioTransporte, DescontoINSS, DescontoIR, SalarioMensal, SalarioLiquido, SalarioBruto

  escreva ("::CALCULE AS INFORMAÇÕES SALÁRIAIS:: \n")
  escreva ("Digite a quantidade de horas semanais leccionadas: \n")
  leia (HorasSemanais)

  SalarioMensal = HorasSemanais * 25 * 4 
  ValeAlimnetacao = SalarioMensal * 0.1
  AuxilioTransporte = SalarioMensal * 0.06
  SalarioBruto = SalarioMensal + ValeAlimnetacao + AuxilioTransporte
  DescontoINSS = SalarioMensal * 0.03
  DescontoIR = SalarioMensal * 0.04
  SalarioLiquido = SalarioBruto - DescontoINSS - DescontoIR

  escreva ("\nSalário mensal: \n", SalarioMensal, " reais.")
  escreva ("\nSalário bruto: \n", SalarioBruto, " reais.")
  escreva ("\nSalário líquido: \n", SalarioLiquido, " reais.")

  }
}
