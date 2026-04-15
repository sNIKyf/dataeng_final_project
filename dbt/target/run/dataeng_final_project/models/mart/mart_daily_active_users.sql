
        
            delete from "DE_final_project"."main"."mart_daily_active_users"
            where (
                activity_date) in (
                select (activity_date)
                from "mart_daily_active_users__dbt_tmp20260415100010478162"
            );

        
    

    insert into "DE_final_project"."main"."mart_daily_active_users" ("activity_date", "dau")
    (
        select "activity_date", "dau"
        from "mart_daily_active_users__dbt_tmp20260415100010478162"
    )
  