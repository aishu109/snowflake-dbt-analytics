import argparse
from decimal import Decimal
import duckdb
p=argparse.ArgumentParser()
p.add_argument('--updated',action='store_true')
a=p.parse_args()
with duckdb.connect('retail.duckdb',read_only=True) as conn:
    assert conn.execute('select count(*) from analytics.fct_orders').fetchone()[0] == (5 if a.updated else 4)
    assert conn.execute("select amount from analytics.fct_orders where order_id='O1'").fetchone()[0] == Decimal('120.00')
    expected = Decimal('285.00') if a.updated else Decimal('410.00')
    assert conn.execute('select sum(revenue) from analytics.daily_revenue').fetchone()[0] == expected
print('Verified fact grain, latest state and paid revenue')
