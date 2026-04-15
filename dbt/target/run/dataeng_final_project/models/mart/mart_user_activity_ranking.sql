
        
            delete from "DE_final_project"."main"."mart_user_activity_ranking" as DBT_INCREMENTAL_TARGET
            using "mart_user_activity_ranking__dbt_tmp20260415100010630190"
            where (
                
                    "mart_user_activity_ranking__dbt_tmp20260415100010630190".user_id = DBT_INCREMENTAL_TARGET.user_id
                    and 
                
                    "mart_user_activity_ranking__dbt_tmp20260415100010630190".event_name = DBT_INCREMENTAL_TARGET.event_name
                    
                
                
            );
        
    

    insert into "DE_final_project"."main"."mart_user_activity_ranking" ("user_id", "event_name", "num_events", "rnk")
    (
        select "user_id", "event_name", "num_events", "rnk"
        from "mart_user_activity_ranking__dbt_tmp20260415100010630190"
    )
  