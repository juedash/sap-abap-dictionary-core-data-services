@AbapCatalog: {
    viewEnhancementCategory: [#PROJECTION_LIST],
    extensibility.dataSources: [ 'Employee' ],
    extensibility.elementSuffix: 'ZEM'
}
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Employee (Query)'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity Z618_C_EmployeeQueryP
  with parameters
    p_target_curr : /dmo/currency_code,
    
    p_date        : abap.dats
  as select from Z618_R_EMPLOYEE as Employee
{
  key EmployeeId,
      FirstName,
      LastName,
      DepartmentId,
      _Department.Description                                                                 as DepartmentDescription,


      case EmployeeId
        when  _Department.HeadId then 'H'
        when _Department.AssistantId then 'A'
        else ' '
      end                                                                                     as EmployeeRole,

      
      @Semantics.amount.currencyCode: 'CurrencyCode'
      currency_conversion( amount             => AnnualSalary,
                           source_currency    => CurrencyCode,
                           target_currency    => $projection.CurrencyCode,
                           exchange_rate_date => $parameters.p_date
                         )                                                                    as AnnualSalaryConverted,


      
      @Semantics.amount.currencyCode: 'CurrencyCode'
      cast( $projection.AnnualSalaryConverted as abap.fltp )
      / 12.0                                                                                  as MonthlySalaryConverted,
      $parameters.p_target_curr                                                               as CurrencyCode,
      concat_with_space(_Department._Assistant.FirstName, _Department._Assistant.LastName, 1) as AssistantName,
      _Department._Head.FirstName                                                             as DeptHead,
      division( dats_days_between( EntryDate,
                                   $parameters.p_date ),
                365,
                1 )                                                                           as CompanyAffiliation,

      /* Associations */
      _Department
}
