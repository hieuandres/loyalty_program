# Loyalty Program Cohort Retention Analysis Report

**Period:** Week 01 (01/01) – Week 13 (26/03)  
**Segmentation:** Old customers (joined before 2022) vs New customers (joined after 2022)

---

## 1. Executive Summary

![KPI Summary](chart7_kpi_summary.png)

Trong giai đoạn quan sát, **3.358 khách hàng** đã tham gia chương trình Loyalty:

| Metric | Value |
|--------|-------|
| Total joiners | **3,358** |
| Old (pre-2022) | **2,305** (68.6%) |
| New (after 2022) | **1,053** (31.4%) |
| Old W+1 Retention (weighted) | **31.4%** |
| New W+1 Retention (weighted) | **16.5%** |
| Long-term retention gap (W+6+) | Old ≈ **2.5×** higher than New |

**Key takeaways:**
- KH cũ có retention cao gần **gấp đôi** KH mới ngay từ tuần đầu và duy trì khoảng cách này dài hạn.
- Volume tham gia giảm mạnh sau tuần launch (W01), trong khi tỷ trọng KH mới tăng dần.
- KH mới có vấn đề activation nghiêm trọng → cần ưu tiên cải thiện onboarding tuần 1–2.

---

## 2. Cohort Size & Acquisition Mix

### 2.1 Cohort theo tuần

![Cohort Size](Xef3e.png)
- Tuần thứ 2 (index = 1) là tuần launch với volume giảm đột biến (100% => 27%) và duy trì khá ổn định từ 19% đến 29% trong các week tiếp theo

![Cohort Size](chart1_cohort_size.png)

- **W01** là tuần launch với volume đột biến (604 old) → có thể do migration / campaign đẩy mạnh KH cũ.
- Sau W01, số lượng old giảm rõ rệt và ổn định ở mức thấp hơn.
- Các cohort gần đây (W09–W13) có size nhỏ → độ tin cậy thống kê của retention thấp hơn.
- KH mới chiếm tỉ trọng khá nhỏ so với KH cũ ở giai đoạn đầu khoảng **~17% đến 20%** tuy nhiên càng về sau thì ổn định với mức **40–58%**  do sự sụt giảm về retention của KH cũ.
---

### 2.2 Retention Analysis

![Retention Curve](chart3_retention_curve.png)

| Aspect | Old | New | Implication |
|--------|-----|-----|-------------|
| W+1 Retention | 31.4% | 16.5% | New mất ~83% user sau 1 tuần |
| Long-term (W+6+) | ~27% | ~11% | LTV proxy của New thấp hơn nhiều |
| Recovery sau drop | Có (nhẹ) | Không | Old có core engaged user |
→ KH cũ là xương sống của chương trình loyalty hiện tại. KH mới đang “thử rồi bỏ” với tỷ lệ cao.


### 2.3 Recommendations

| Priority | Action | Expected Impact |
|----------|--------|-----------------|
| **P0** | Cải thiện onboarding tuần 1–2 cho New (first reward nhanh, tutorial, personalized push) | Tăng W+1 retention New từ 16% → target 25%+ |
| **P0** | A/B test incentive mạnh hơn cho New user trong 14 ngày đầu | Giảm early churn |
| **P1** | Phân tích sâu segment “loyal core” của Old (RFM, điểm tích lũy, category) | Định nghĩa rõ high-value segment để nurture |
| **P1** | Re-engagement campaign cho New đã churn sau W+2 | Thử recovery một phần |

---
## 3. CLV
### 3.1 Overview
| Metric | Value |
|--------|-------|
| Unique users (Q1 2022) | **3,358** |
| Transactions | 18,813 |
| Total GMV (Q1 2022 fact) | ~2.29 tỷ |
| Total Cashback | ~12.1 triệu |
| Overall Cashback Rate | **0.53%** |
| Old customers (pre-2022) | 2,305 users (77%) |
| New customers (after 2022) | 1,053 users (23%) |

**Rank hierarchy:** STANDARD → SILVER → GOLD → DIAMOND

### 3.2 Contribution: Old vs New Customers

![Old vs New Share](chart_05_old_vs_new_share.png)

| Segment | Users | GMV Share | Cashback Share | Avg Orders/User | Avg GMV/User | Avg CB/User |
|---------|-------|-----------|----------------|-----------------|--------------|-------------|
| Old (pre-2022) | 77% | ~80% | ~77% | **6.7** | ~789k | ~4.0k |
| New (after 2022) | 23% | ~20% | ~23% | **3.2** | ~444k | ~2.7k |

![Avg Metrics per User](chart_07_avg_metrics_user.png)

**Insight:** KH cũ có LTV cao hơn rõ rệt. Chi phí CB trên KH mới gần tương đương tỷ lệ với GMV, nhưng retention có xu hướng giảm → có thể ROI kém hơn trong tương lai.

---
    
### 3.3 Cashback Cost 

### 3.3.1 By Rank

![Cashback by Rank](chart_03_cashback_by_rank.png)

| Rank | CB Rate | Total Cashback | Insight |
|------|---------|----------------|---------|
| STANDARD | ~0.00% | rất thấp | Gần như không nhận CB |
| SILVER | ~0.33% | trung bình | Bắt đầu có CB |
| GOLD | **~1.06%** | cao | Nguồn chi phí lớn |
| DIAMOND | **~1.61%** | rất cao | Chi phí cao nhất trên mỗi GMV |

→ **Hơn 80% chi phí cashback đến từ GOLD + DIAMOND**.

### 3.3.2 By Service Group

![CB Rate by Service](chart_06_cb_rate_service.png)

| Service Group | CB Rate | Note |
|---------------|---------|------|
| cvs | **~1.50%** | Cao nhất |
| data | **~1.42%** | Cao |
| Offline Beverage | ~0.57% | |
| marketplace | ~0.47% | GMV lớn nhưng rate thấp |
| supermarket | ~0.12% | Rất thấp |
| Coffee chains | ~0% | |

---

### 3.4 Rank Distribution

![Rank Distribution](chart_08_rank_distribution.png)

- STANDARD chiếm đa số ở cả Old và New.
- New customers có tỷ lệ DIAMOND khá cao (có thể do một số user chi tiêu lớn ngay từ đầu).
- Cơ hội lớn: đẩy STANDARD → SILVER để tăng engagement mà chưa phải trả CB cao.

---

### 3.5. GMV Trend Context (2021 – Q1 2022)

![GMV Monthly Trend](chart_04_gmv_monthly_trend.png)

- GMV tăng mạnh từ giữa 2021, đặc biệt H2/2021.
- Q1/2022 tiếp tục duy trì mức cao (Jan đặc biệt mạnh).
- Loyalty launch đi kèm tăng trưởng volume → program đang hỗ trợ growth, nhưng cần kiểm soát cost.

---

## 8. Key Insights Summary


1. **Chi phí CB** bị kéo mạnh bởi rank GOLD/DIAMOND và category cvs/data.
2. KH cũ là “xương sống” về GMV và ổn định hơn.
3. STANDARD chiếm số lượng lớn nhưng gần như không nhận benefit → cơ hội activation rẻ.
4. Marketplace & supermarket đóng góp GMV lớn nhưng CB rate thấp → nên dùng points/voucher thay vì pure cashback.

---

## 9. Recommendations for Marketing

### 9.1 Tăng Retention hàng tháng

| Priority | Action | Expected Impact |
|----------|--------|-----------------|
| High | **Activation campaign 7–14 ngày** cho cohort mới (bonus points/voucher nếu mua lần 2) | Nâng W+1 retention lên 30–35% |
| High | Segment campaign theo rank: “nâng rank” cho STANDARD, “giữ rank” cho SILVER+ | Tăng frequency |
| Medium | Trigger win-back sau 14/21 ngày không mua (personalized theo service ưa thích) | Giảm churn |

**KPI đề xuất theo dõi:**
- Retention W+1 / W+4 / W+8 theo cohort & new/old
- % users nâng rank mỗi tháng
- LTV 30/60/90 ngày của cohort mới
- Cashback cost / GMV (overall & by rank)

### 9.2 Category Strategy
- **Ưu tiên frequency:** cvs + data (đã có CB rate cao + thói quen mua lặp).
- **Marketplace / Supermarket:** dùng points multiplier hoặc free-shipping voucher thay vì cashback lớn.
- Coffee chains: hiện CB gần 0 → có thể dùng làm “entry benefit” rẻ.

---

## 10. Loyalty Scheme Optimization Proposals
*(Mục tiêu: giảm cashback cost, giữ GMV growth, tăng retention)*

### A. Points Earn Rate (đề xuất điều chỉnh)

| Rank | Current (ước lượng) | Proposed | Note |
|------|---------------------|----------|------|
| STANDARD | thấp | 0.5–1.0x | Khuyến khích lên rank |
| SILVER | trung bình | 1.0–1.5x | |
| GOLD | cao | 1.5x (chỉ category ưu tiên) | Giảm trên marketplace |
| DIAMOND | rất cao | 1.5–2.0x có điều kiện | Cap + category restriction |

- Thêm **bonus points** cho lần mua thứ 2–3 trong 14 ngày (activation).
- Cap points trên marketplace/supermarket để giảm abuse.

### B. Cashback / Benefits

1. **Chuyển một phần value** từ cash → **points có hạn sử dụng** hoặc voucher category-specific.
2. Cashback chỉ unlock khi:
   - Đạt rank tối thiểu (SILVER+), **và**
   - Có ≥ 2–3 orders trong tháng.
3. Soften GOLD/DIAMOND:
   - Giảm % CB xuống ~0.7–0.9%, hoặc
   - Mix: 60–70% cash + 30–40% voucher/points.
4. STANDARD: gần như không cashback → dùng points + small benefit để khuyến khích progression.
5. Thêm **monthly cashback cap** theo rank (siết hơn mức 10k hiện tại nếu cần).

### C. Rank Progression & Retention Mechanic
- Làm rõ điều kiện lên/xuống rank + reward khi **giữ rank liên tục 2–3 tháng**.
- Win-back offer chỉ dùng points/voucher (không dùng cashback lớn).
- “Challenge” nhỏ hàng tháng (mua X orders → bonus points).

### D. Ước tính tác động
- Giảm CB rate GOLD/DIAMOND xuống ~0.7–0.9% + chuyển 30–40% value sang points/voucher có điều kiện → **có thể cắt 20–35% chi phí cashback**.
- Budget tiết kiệm được chuyển sang **activation cohort mới** → ROI cao hơn vì cải thiện retention ngay từ đầu.

---


