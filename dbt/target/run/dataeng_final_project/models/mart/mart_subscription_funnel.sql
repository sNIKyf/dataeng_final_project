
        
            delete from "DE_final_project"."main"."mart_subscription_funnel"
            where (
                status) in (
                select (status)
                from "mart_subscription_funnel__dbt_tmp20260415100010804897"
            );

        
    

    insert into "DE_final_project"."main"."mart_subscription_funnel" ("status", "subs_count")
    (
        select "status", "subs_count"
        from "mart_subscription_funnel__dbt_tmp20260415100010804897"
    )
  