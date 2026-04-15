
        
            delete from "DE_final_project"."main"."mart_user_lifetime_value"
            where (
                user_id) in (
                select (user_id)
                from "mart_user_lifetime_value__dbt_tmp20260415100010862047"
            );

        
    

    insert into "DE_final_project"."main"."mart_user_lifetime_value" ("user_id", "signup_time", "total_ltv")
    (
        select "user_id", "signup_time", "total_ltv"
        from "mart_user_lifetime_value__dbt_tmp20260415100010862047"
    )
  