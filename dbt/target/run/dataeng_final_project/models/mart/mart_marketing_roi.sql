
        
            delete from "DE_final_project"."main"."mart_marketing_roi"
            where (
                date) in (
                select (date)
                from "mart_marketing_roi__dbt_tmp20260415100011139179"
            );

        
    

    insert into "DE_final_project"."main"."mart_marketing_roi" ("date", "tot_spend", "rev", "profit")
    (
        select "date", "tot_spend", "rev", "profit"
        from "mart_marketing_roi__dbt_tmp20260415100011139179"
    )
  