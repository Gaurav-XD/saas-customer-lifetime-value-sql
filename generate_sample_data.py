import mysql.connector
from datetime import datetime, timedelta
import random

# Connect to MySQL
conn = mysql.connector.connect(
    host="localhost",
    user="root",
    password="8084",  # ⚠️ Change this! 
    database="saas_clv_analysis",
    auth_plugin='mysql_native_password'
)
cursor = conn.cursor()

# Clear existing data
print("Clearing existing data...")
cursor.execute("SET FOREIGN_KEY_CHECKS = 0")
cursor.execute("TRUNCATE TABLE invoices")
cursor.execute("TRUNCATE TABLE subscriptions")
cursor.execute("TRUNCATE TABLE customers")
cursor.execute("SET FOREIGN_KEY_CHECKS = 1")
conn.commit()

# Configuration
NUM_CUSTOMERS = 100
TIERS = ['Starter', 'Professional', 'Enterprise']
TIER_MRR = {'Starter': 50, 'Professional': 150, 'Enterprise': 500}
INDUSTRIES = ['Technology', 'Finance', 'Healthcare', 'Retail', 'Manufacturing']
SIZES = ['Small', 'Medium', 'Large', 'Enterprise']
CHANNELS = ['Organic', 'Paid', 'Partner', 'Sales']
COUNTRIES = ['USA', 'Canada', 'UK', 'Germany', 'Australia']

print("Generating 100 customers with full history...")

# Generate customers
for i in range(1, NUM_CUSTOMERS + 1):
    cust_id = f"CUST{i:03d}"
    signup = datetime(2023, 1, 1) + timedelta(days=random.randint(0, 480))
    tier = random.choice(TIERS)
    churned = random.random() < 0.15
    churn_date = signup + timedelta(days=random.randint(90, 400)) if churned else None
    
    cursor.execute("""
        INSERT INTO customers (customer_id, company_name, industry, company_size, 
                             signup_date, signup_channel, initial_tier, country, 
                             is_active, churn_date)
        VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s)
    """, (
        cust_id, 
        f"Company {i}", 
        random.choice(INDUSTRIES),
        random.choice(SIZES),
        signup.date(),
        random.choice(CHANNELS),
        tier,
        random.choice(COUNTRIES),
        not churned,
        churn_date. date() if churn_date else None
    ))
    
    # Create subscription
    sub_id = f"SUB{i:03d}"
    mrr = TIER_MRR[tier] * (1 - random.randint(0, 20)/100)
    
    cursor.execute("""
        INSERT INTO subscriptions (subscription_id, customer_id, tier, start_date, 
                                 end_date, mrr, billing_frequency, seats, discount_percent)
        VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s)
    """, (
        sub_id,
        cust_id,
        tier,
        signup.date(),
        churn_date.date() if churn_date else None,
        mrr,
        random.choice(['Monthly', 'Annual']),
        random.randint(3, 50),
        random.choice([0, 5, 10, 15, 20])
    ))
    
    # Generate invoices (monthly for 12 months or until churn)
    current_date = signup
    end_date = churn_date if churn_date else datetime(2024, 12, 31)
    month_num = 0
    
    while current_date <= end_date and month_num < 18:
        inv_id = f"INV{i:03d}-{month_num:02d}"
        cursor.execute("""
            INSERT INTO invoices (invoice_id, customer_id, subscription_id, 
                                invoice_date, amount, invoice_type, payment_status)
            VALUES (%s, %s, %s, %s, %s, %s, %s)
        """, (
            inv_id,
            cust_id,
            sub_id,
            current_date. date(),
            mrr,
            'Subscription',
            'Paid'
        ))
        current_date = current_date + timedelta(days=30)
        month_num += 1
    
    if i % 10 == 0:
        print(f"✅ Generated {i} customers...")
        conn.commit()

conn.commit()
cursor.close()
conn.close()

print("🎉 Complete! 100 customers with invoice history generated.")