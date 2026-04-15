
        
            delete from "DE_final_project"."main"."mart_payment_trends"
            where (
                transaction_type) in (
                select (transaction_type)
                from "mart_payment_trends__dbt_tmp20260415100010750013"
            );

        
    

    insert into "DE_final_project"."main"."mart_payment_trends" ("transaction_type", "amount")
    (
        select "transaction_type", "amount"
        from "mart_payment_trends__dbt_tmp20260415100010750013"
    )
  