# At B = 2^18 the method provably cannot pass 971

**Evidence: PROVED** (`adv_cf_971_sharp_at_2pow18`, `decide +kernel`).

Plain description: (d, o) = (1539, 971) satisfies both sandwich constraints, 3^971 < 2^1539 and
2^1539·(2^18+1)^971 ≤ (3·2^18+4)^971. No argument that uses only the product sandwich and the minimum element
can rule out a 971-odd-step cycle. A better bound needs more verification or more structure
(for example Hercher/Simons–de Weger m-cycle arguments that also use the cycle's maximum).
The bound 971 = 306 + 665 is a mediant denominator of log₂3.

Why a clue: the method fails exactly at the Stern–Brocot mediants of log₂3. The exclusion "wall" is always a fraction denominator.
