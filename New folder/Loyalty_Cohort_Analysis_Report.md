# 📊 Loyalty Program – Cohort Analysis & Optimization Report

**Prepared by:** Data Analyst  
**Period covered:** 2021 – Q1 2022 (detailed transaction data Q1 2022)  
**Date:** July 2026  
**Data sources:** `data.csv` (monthly aggregated) + `fact_cohort_week_*.csv` (transaction-level cohort)

---

## 1. Executive Summary

- Loyalty program (khoảng đầu 2022) đi kèm với **tăng trưởng GMV mạnh**, nhưng **chi phí cashback đang tăng** theo rank cao.
- **KH mới (new_customer_after_2022 = 1)** có **retention rất thấp** (~15–20% quay lại tuần tiếp theo).
- **KH cũ** duy trì hoạt động ổn định hơn nhiều và đóng góp ~80% GMV.
- Cashback rate overall **~0.53%**, nhưng **DIAMOND ~1.61%**, **GOLD ~1.06%** → đây là nguồn chi phí chính.
- Đề xuất: tối ưu earn rate & cashback theo rank + category, chuyển một phần value sang points/voucher có điều kiện, và tập trung budget vào **activation cohort mới** để nâng retention W+1.

---

## 2. Data Overview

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

---

## 3. Cohort Retention Analysis

### 3.1 Retention Heatmap – New Customers

![Retention Heatmap](chart_01_retention_heatmap_new.png)

**Key findings:**
- Hầu hết cohort mới chỉ active mạnh ở **tuần acquisition (W0)**.
- Retention **W+1** chỉ còn **15–21%**.
- Sau đó ổn định quanh **8–15%** ở các tuần sau.
- Pattern “mua 1 lần rồi biến mất” rất rõ ở KH mới.

### 3.2 Weekly Active Users – Old vs New

![Active Users Old vs New](chart_02_active_users_old_new.png)

- **KH cũ**: duy trì 400–630 unique users active mỗi tuần → ổn định.
- **KH mới**: số lượng active tăng dần theo thời gian (do cohort mới liên tục join), nhưng từng cohort riêng lẻ rơi rất nhanh.

---

## 4. Contribution: Old vs New Customers

![Old vs New Share](chart_05_old_vs_new_share.png)

| Segment | Users | GMV Share | Cashback Share | Avg Orders/User | Avg GMV/User | Avg CB/User |
|---------|-------|-----------|----------------|-----------------|--------------|-------------|
| Old (pre-2022) | 77% | ~80% | ~77% | **6.7** | ~789k | ~4.0k |
| New (after 2022) | 23% | ~20% | ~23% | **3.2** | ~444k | ~2.7k |

![Avg Metrics per User](chart_07_avg_metrics_user.png)

**Insight:** KH cũ có LTV cao hơn rõ rệt. Chi phí CB trên KH mới gần tương đương tỷ lệ với GMV, nhưng retention thấp → ROI kém hơn.

---

## 5. Cashback Cost Deep Dive

### 5.1 By Rank

![Cashback by Rank](chart_03_cashback_by_rank.png)

| Rank | CB Rate | Total Cashback | Insight |
|------|---------|----------------|---------|
| STANDARD | ~0.00% | rất thấp | Gần như không nhận CB |
| SILVER | ~0.33% | trung bình | Bắt đầu có CB |
| GOLD | **~1.06%** | cao | Nguồn chi phí lớn |
| DIAMOND | **~1.61%** | rất cao | Chi phí cao nhất trên mỗi GMV |

→ **Hơn 80% chi phí cashback đến từ GOLD + DIAMOND**.

### 5.2 By Service Group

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

## 6. Rank Distribution

![Rank Distribution](chart_08_rank_distribution.png)

- STANDARD chiếm đa số ở cả Old và New.
- New customers có tỷ lệ DIAMOND khá cao (có thể do một số user chi tiêu lớn ngay từ đầu hoặc mapping rank).
- Cơ hội lớn: đẩy STANDARD → SILVER để tăng engagement mà chưa phải trả CB cao.

---

## 7. GMV Trend Context (2021 – Q1 2022)

![GMV Monthly Trend](chart_04_gmv_monthly_trend.png)

- GMV tăng mạnh từ giữa 2021, đặc biệt H2/2021.
- Q1/2022 tiếp tục duy trì mức cao (Jan đặc biệt mạnh).
- Loyalty launch đi kèm tăng trưởng volume → program đang hỗ trợ growth, nhưng cần kiểm soát cost.

---

## 8. Key Insights Summary

1. **Retention bottleneck** nằm ở KH mới (W+1 chỉ 15–20%).
2. **Chi phí CB** bị kéo mạnh bởi rank GOLD/DIAMOND và category cvs/data.
3. KH cũ là “xương sống” về GMV và ổn định hơn.
4. STANDARD chiếm số lượng lớn nhưng gần như không nhận benefit → cơ hội activation rẻ.
5. Marketplace & supermarket đóng góp GMV lớn nhưng CB rate thấp → nên dùng points/voucher thay vì pure cashback.

---

## 9. Recommendations for Marketing

### 9.1 Tăng Retention hàng tháng

| Priority | Action | Expected Impact |
|----------|--------|-----------------|
| High | **Activation campaign 7–14 ngày** cho cohort mới (bonus points/voucher nếu mua lần 2) | Nâng W+1 retention lên 30–35% |
| High | Segment campaign theo rank: “nâng rank” cho STANDARD, “giữ rank” cho SILVER+ | Tăng frequency |
| Medium | Trigger win-back sau 14/21 ngày không mua (personalized theo service ưa thích) | Giảm churn |
| Medium | Monthly cohort tracking + A/B test offer | Tối ưu liên tục |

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

## 11. Next Steps & Data Needs

Nếu cần đào sâu thêm, vui lòng cung cấp:
1. Formula chính xác tính **loyalty points** và **cashback** (theo rank / category / merchant).
2. Margin theo service_group hoặc merchant.
3. Chi phí cashback theo tháng (trước/sau launch) và theo rank.
4. Ngày chính xác Loyalty program được launch.
5. Có dữ liệu sau Q1/2022 không (để xem retention dài hạn hơn).

---

## Appendix – Chart Index

| # | Chart | File |
|---|-------|------|
| 1 | Cohort Retention Heatmap (New Customers) | `chart_01_retention_heatmap_new.png` |
| 2 | Weekly Active Users – Old vs New | `chart_02_active_users_old_new.png` |
| 3 | Cashback Rate & Cost by Rank | `chart_03_cashback_by_rank.png` |
| 4 | Monthly GMV Trend 2021–Q1 2022 | `chart_04_gmv_monthly_trend.png` |
| 5 | Old vs New – Users / GMV / Cashback Share | `chart_05_old_vs_new_share.png` |
| 6 | Cashback Rate by Service Group | `chart_06_cb_rate_service.png` |
| 7 | Average Metrics per User (Old vs New) | `chart_07_avg_metrics_user.png` |
| 8 | Rank Distribution (Unique Users) | `chart_08_rank_distribution.png` |

---

*Report generated for internal use. All figures based on provided datasets.*
