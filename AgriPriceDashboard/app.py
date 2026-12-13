
import streamlit as st
import pandas as pd
from config import get_connection

st.set_page_config(
    page_title="AgriPrice Rwanda",
    page_icon="🌾",
    layout="wide"
)

st.title("🌾 AgriPrice Rwanda")
st.caption("Agricultural Price Information System")

# -------------------------------
# DATABASE FUNCTIONS
# -------------------------------

def fetch_data(query, params=None):
    conn = get_connection()

    try:
        cursor = conn.cursor()
        cursor.execute(query, params or {})

        columns = [col[0] for col in cursor.description]
        rows = cursor.fetchall()

        return pd.DataFrame(rows, columns=columns)

    finally:
        conn.close()


@st.cache_data(ttl=60)
def get_summary():
    return {
        "markets": fetch_data(
            "SELECT COUNT(*) AS TOTAL FROM MARKET"
        ).iloc[0]["TOTAL"],

        "products": fetch_data(
            "SELECT COUNT(*) AS TOTAL FROM PRODUCT"
        ).iloc[0]["TOTAL"],

        "records": fetch_data(
            "SELECT COUNT(*) AS TOTAL FROM PRODUCT_PRICE"
        ).iloc[0]["TOTAL"]
    }


@st.cache_data(ttl=60)
def get_product_summary():
    return fetch_data("""
        SELECT PRODUCT_NAME, UNIT,
               TOTAL_OBSERVATIONS,
               AVERAGE_PRICE,
               MINIMUM_PRICE,
               MAXIMUM_PRICE
        FROM VW_PRODUCT_PRICE_SUMMARY
        ORDER BY PRODUCT_NAME
    """)


@st.cache_data(ttl=60)
def get_products():
    df = fetch_data("""
        SELECT PRODUCT_NAME
        FROM VW_PRODUCT_PRICE_SUMMARY
        ORDER BY PRODUCT_NAME
    """)
    return df["PRODUCT_NAME"].tolist()


# -------------------------------
# SIDEBAR
# -------------------------------

st.sidebar.title("Navigation")

page = st.sidebar.radio(
    "Select a section",
    [
        "Overview",
        "Product Analysis",
        "Market Comparison",
        "Monthly Trends",
        "Price Records"
    ]
)

# -------------------------------
# OVERVIEW
# -------------------------------

try:
    summary = get_summary()

    if page == "Overview":

        st.header("Dashboard Overview")

        col1, col2, col3 = st.columns(3)

        col1.metric("Total Markets", f"{summary['markets']:,}")
        col2.metric("Total Products", f"{summary['products']:,}")
        col3.metric("Total Price Records", f"{summary['records']:,}")

        st.divider()

        st.subheader("Product Price Summary")

        product_data = get_product_summary()

        st.dataframe(
            product_data,
            use_container_width=True,
            hide_index=True
        )

        st.subheader("Average Price by Product")

        st.bar_chart(
            product_data,
            x="PRODUCT_NAME",
            y="AVERAGE_PRICE"
        )

    # -------------------------------
    # PRODUCT ANALYSIS
    # -------------------------------

    elif page == "Product Analysis":

        st.header("Product Price Analysis")

        product_data = get_product_summary()

        st.dataframe(
            product_data,
            use_container_width=True,
            hide_index=True
        )

        st.subheader("Average Prices")

        st.bar_chart(
            product_data,
            x="PRODUCT_NAME",
            y="AVERAGE_PRICE"
        )

    # -------------------------------
    # MARKET COMPARISON
    # -------------------------------

    elif page == "Market Comparison":

        st.header("Market Price Comparison")

        products = get_products()

        selected_product = st.selectbox(
            "Select a product",
            products
        )

        market_data = fetch_data("""
            SELECT MARKET_NAME,
                   AVG(OBSERVED_PRICE) AS AVERAGE_PRICE
            FROM VW_MONTHLY_PRODUCT_PRICES
            WHERE PRODUCT_NAME = :product_name
              AND OBSERVED_PRICE IS NOT NULL
            GROUP BY MARKET_NAME
            ORDER BY AVERAGE_PRICE
        """, {"product_name": selected_product})

        st.subheader(
            f"Average {selected_product} Prices Across Markets"
        )

        st.bar_chart(
            market_data,
            x="MARKET_NAME",
            y="AVERAGE_PRICE"
        )

        st.dataframe(
            market_data,
            use_container_width=True,
            hide_index=True
        )

    # -------------------------------
    # MONTHLY TRENDS
    # -------------------------------

    elif page == "Monthly Trends":

        st.header("Monthly Price Trends")

        products = get_products()

        selected_product = st.selectbox(
            "Select a product",
            products
        )

        monthly_data = fetch_data("""
            SELECT TRUNC(PRICE_DATE, 'MM') AS PRICE_MONTH,
                   AVG(OBSERVED_PRICE) AS AVERAGE_PRICE
            FROM VW_MONTHLY_PRODUCT_PRICES
            WHERE PRODUCT_NAME = :product_name
              AND OBSERVED_PRICE IS NOT NULL
            GROUP BY TRUNC(PRICE_DATE, 'MM')
            ORDER BY PRICE_MONTH
        """, {"product_name": selected_product})

        st.subheader(
            f"Monthly Average Prices: {selected_product}"
        )

        st.line_chart(
            monthly_data,
            x="PRICE_MONTH",
            y="AVERAGE_PRICE"
        )

        st.dataframe(
            monthly_data,
            use_container_width=True,
            hide_index=True
        )

    # -------------------------------
    # PRICE RECORDS
    # -------------------------------

    elif page == "Price Records":

        st.header("Price Records")

        products = get_products()

        selected_product = st.selectbox(
            "Filter by product",
            ["All Products"] + products
        )

        if selected_product == "All Products":

            records = fetch_data("""
                SELECT PRICE_DATE,
                       PROVINCE_NAME,
                       DISTRICT_NAME,
                       MARKET_NAME,
                       PRODUCT_NAME,
                       UNIT,
                       OBSERVED_PRICE,
                       CURRENCY
                FROM VW_MONTHLY_PRODUCT_PRICES
                ORDER BY PRICE_DATE DESC
                FETCH FIRST 500 ROWS ONLY
            """)

        else:

            records = fetch_data("""
                SELECT PRICE_DATE,
                       PROVINCE_NAME,
                       DISTRICT_NAME,
                       MARKET_NAME,
                       PRODUCT_NAME,
                       UNIT,
                       OBSERVED_PRICE,
                       CURRENCY
                FROM VW_MONTHLY_PRODUCT_PRICES
                WHERE PRODUCT_NAME = :product_name
                ORDER BY PRICE_DATE DESC
                FETCH FIRST 500 ROWS ONLY
            """, {"product_name": selected_product})

        st.caption(f"Displaying {len(records):,} records (maximum 500).")

        st.dataframe(
            records,
            use_container_width=True,
            hide_index=True
        )

    st.divider()

    st.caption(
        "AgriPrice Rwanda | Agricultural Price Information System"
    )

except Exception as e:
    st.error(f"Dashboard error: {e}")
