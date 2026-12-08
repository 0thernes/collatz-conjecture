# Entry 56: overshoot d - o*log2(3) for the first surviving o values; mediant check.
from decimal import Decimal,getcontext
import math
getcontext().prec=50
L=Decimal(3).ln()/Decimal(2).ln()
for o in [147,253,306,971,2966]:
    d=math.ceil(o*L); print("o=%d d=%d overshoot=%.6f"%(o,d,Decimal(d)-o*L))
print("971=306+665:",306+665==971,"; 1539=485+1054:",485+1054==1539)
