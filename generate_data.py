import pandas as pd
from faker import Faker
import random
import os
from datetime import datetime, timedelta

# Initialize Faker
fake = Faker()
Faker.seed(42)  # For reproducibility

# Config
NUM_CUSTOMERS = 1000
NUM_ORDERS = 5000
START_DATE = datetime(2024, 1, 1)
END_DATE = datetime(2025, 12, 31)

# Ensure seeds directory exists
os.makedirs('seeds', exist_ok=True)

print("🚀 Generating Mock Data for Analytics Engineering Project...")

# 1. Generate Customers
print(f"   - Generating {NUM_CUSTOMERS} customers...")
customers = []
for _ in range(NUM_CUSTOMERS):
    customers.append({
        'customer_id': fake.uuid4(),
        'first_name': fake.first_name(),
        'last_name': fake.last_name(),
        'email': fake.email(),
        'city': fake.city(),
        'state': fake.state(),
        'country': 'USA',
        'signup_date': fake.date_between(start_date='-2y', end_date='today')
    })
df_customers = pd.DataFrame(customers)
df_customers.to_csv('seeds/raw_customers.csv', index=False)

# 2. Generate Orders
print(f"   - Generating {NUM_ORDERS} orders...")
orders = []
order_statuses = ['completed', 'completed', 'completed', 'returned', 'cancelled'] # Weighted

for _ in range(NUM_ORDERS):
    order_date = fake.date_time_between(start_date=START_DATE, end_date=END_DATE)
    
    # Introduce some "duplicates" for staging cleanup (updates to same order)
    order_id = fake.uuid4()
    cust_id = random.choice(customers)['customer_id']
    amount = round(random.uniform(20.0, 500.0), 2)
    
    # Base Record
    orders.append({
        'order_id': order_id,
        'customer_id': cust_id,
        'order_date': order_date,
        'status': random.choice(order_statuses),
        'total_amount': f"${amount}", # Simulating string currency
        'updated_at': order_date
    })

    # 5% chance of an update (duplicate row with later timestamp)
    if random.random() < 0.05:
        orders.append({
            'order_id': order_id,
            'customer_id': cust_id,
            'order_date': order_date,
            'status': 'returned', # Status changed
            'total_amount': f"${amount}",
            'updated_at': order_date + timedelta(hours=random.randint(1, 48))
        })

df_orders = pd.DataFrame(orders)
df_orders.to_csv('seeds/raw_orders.csv', index=False)

print("✅ Data Generation Complete. Check 'seeds/' folder.")
