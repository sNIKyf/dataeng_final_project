import streamlit as st
import pandas as pd
import duckdb


st.set_page_config(page_title="SaaS Executive Dashboard", layout="wide", page_icon="📈")
st.title("📈 SaaS Executive Dashboard")
st.markdown("Live insights connected directly to DuckDB & dbt")
st.divider()


@st.cache_data(ttl=60)
def load_data():
    conn = duckdb.connect('data/DE_final_project.duckdb', read_only=True)
    
    dau = conn.execute("SELECT * FROM mart_daily_active_users").df()
    ltv = conn.execute("SELECT * FROM mart_user_lifetime_value").df()
    funnel = conn.execute("SELECT * FROM mart_subscription_funnel").df()
    payments = conn.execute("SELECT * FROM mart_payment_trends").df()
    mrr = conn.execute("SELECT * FROM mart_monthly_recurring_revenue").df()
    roi = conn.execute("SELECT * FROM mart_marketing_roi").df()
    hourly = conn.execute("SELECT * FROM mart_hourly_events_summary").df()
    
    mrr[mrr.columns[0]] = pd.to_datetime(mrr[mrr.columns[0]])
    mrr = mrr.sort_values(by=mrr.columns[0])
    
    conn.close()
    return dau, ltv, funnel, payments, mrr, roi, hourly

try:
    dau, ltv, funnel, payments, mrr, roi, hourly = load_data()

    st.subheader("Key Performance Indicators")
    kpi1, kpi2, kpi3, kpi4 = st.columns(4)
    
    with kpi1:
        current_mrr = mrr.iloc[-1, 1] if not mrr.empty else 0
        st.metric("Current MRR", f"${current_mrr:,.2f}")
    
    with kpi2:
        total_roi = roi.iloc[:, 3].sum() if not roi.empty and len(roi.columns) > 3 else 0
        st.metric("Total Marketing ROI", f"${total_roi:,.2f}")
        
    with kpi3:
        avg_ltv = ltv.iloc[:, 2].mean() if not ltv.empty and len(ltv.columns) > 2 else 0
        st.metric("Average LTV", f"${avg_ltv:,.2f}")
        
    with kpi4:
        active_subs = funnel[funnel.iloc[:, 0].astype(str).str.contains('active', case=False)].iloc[:, 1].sum() if not funnel.empty else 0
        st.metric("Active Subscriptions", f"{active_subs:,}")

    st.markdown("<br>", unsafe_allow_html=True)


    tab1, tab2, tab3 = st.tabs(["💰 Revenue & Marketing", "👥 User Activity", "💳 Subscriptions & Payments"])

    with tab1: 
        col1, col2 = st.columns(2)
        with col1:
            st.markdown("**Monthly Recurring Revenue (MRR) Growth**")
            st.line_chart(mrr.set_index(mrr.columns[0])[mrr.columns[1]], color="#1881C8")
            
        with col2:
            st.markdown("**Marketing Spend vs. Generated Revenue**")
            st.area_chart(roi.set_index(roi.columns[0])[[roi.columns[1], roi.columns[2]]])

    with tab2: 
        col1, col2 = st.columns(2)
        with col1:
            st.markdown("**Daily Active Users (DAU)**")
            dau_sorted = dau.sort_values(by=dau.columns[0])
            st.bar_chart(dau_sorted.set_index(dau_sorted.columns[0]), color="#28B463")
            
        with col2:
            st.markdown("**Hourly System Events**")
            hourly_sorted = hourly.sort_values(by=hourly.columns[0])
            st.line_chart(hourly_sorted.set_index(hourly_sorted.columns[0]), color="#E74C3C")

    with tab3: 
        col1, col2 = st.columns(2)
        with col1:
            st.markdown("**Subscription Status Funnel**")
            st.bar_chart(funnel.set_index(funnel.columns[0]), color="#8E44AD")
            
        with col2:
            st.markdown("**Payment Trends (Initial vs Renewal)**")
            st.bar_chart(payments.set_index(payments.columns[0]), color="#F39C12")

except duckdb.CatalogException as e:
    st.error(f"⚠️ Could not find a specific table in DuckDB. \n\nError details: {e}")
except Exception as e:
    st.error(f"⚠️ An error occurred: {e}")