
        
            delete from "DE_final_project"."main"."mart_monthly_recurring_revenue"
            where (
                timestmp) in (
                select (timestmp)
                from "mart_monthly_recurring_revenue__dbt_tmp20260415100010697461"
            );

        
    

    insert into "DE_final_project"."main"."mart_monthly_recurring_revenue" ("timestmp", "daily_rev", "txn_vol")
    (
        select "timestmp", "daily_rev", "txn_vol"
        from "mart_monthly_recurring_revenue__dbt_tmp20260415100010697461"
    )
  