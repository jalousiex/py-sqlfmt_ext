select Amount_BegYE                                                        ,
       EtlDate                                                             ,
       greatest(least(Amount_JFFS, Amount_endYE), 0) as Amount_assign      ,
       sum(greatest(least(Amount_JFFS, Amount_endYE), 0)) --
             over(partition by SRC, AccCompanyCode, AccDeptCode, VendorCode, Account_type --
                  order by PERIOD_ID desc)           as Amount_assign_after,
       first_value(Amount_DQYE)                                              --
                                                                             over(partition by SRC           ,
                                                                                               AccCompanyCode,
                                                                                               AccDeptCode   ,
                                                                                               VendorCode    ,
                                                                                               Account_type   --
                                                                                  order by PERIOD_ID desc)       as Amount_DQYE_first ,
                                                                             first_value(Amount_endYE) --
                                                                                   over(partition by SRC, AccCompanyCode, AccDeptCode, VendorCode, Account_type --
                                                                                        order by PERIOD_ID desc) as Amount_endYE_first
  from W_ADJ_BOTH
