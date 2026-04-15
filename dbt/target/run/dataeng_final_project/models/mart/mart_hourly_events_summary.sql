
        
            delete from "DE_final_project"."main"."mart_hourly_events_summary"
            where (
                hr) in (
                select (hr)
                from "mart_hourly_events_summary__dbt_tmp20260415100010565383"
            );

        
    

    insert into "DE_final_project"."main"."mart_hourly_events_summary" ("hr", "event_ct")
    (
        select "hr", "event_ct"
        from "mart_hourly_events_summary__dbt_tmp20260415100010565383"
    )
  