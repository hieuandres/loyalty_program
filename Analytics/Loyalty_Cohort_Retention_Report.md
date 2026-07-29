# Loyalty Program Cohort Retention Analysis Report

**Period:** Week 01 (01/01) – Week 13 (26/03)  
**Analyst:** Data Analyst  
**Date:** July 2026  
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

### 2.1 Volume theo tuần

![Cohort Size](chart1_cohort_size.png)

| Cohort | Old | New | Total | % New |
|--------|----:|----:|------:|------:|
| W01 (1/1) | 604 | 122 | 726 | 16.8% |
| W02 (8/1) | 328 | 118 | 446 | 26.5% |
| W03 (15/1) | 181 | 71 | 252 | 28.2% |
| W04 (22/1) | 165 | 71 | 236 | 30.1% |
| W05 (29/1) | 142 | 52 | 194 | 26.8% |
| W06 (5/2) | 120 | 75 | 195 | 38.5% |
| W07 (12/2) | 172 | 102 | 274 | 37.2% |
| W08 (19/2) | 168 | 87 | 255 | 34.1% |
| W09 (26/2) | 99 | 86 | 185 | 46.5% |
| W10 (5/3) | 93 | 54 | 147 | 36.7% |
| W11 (12/3) | 61 | 85 | 146 | 58.2% |
| W12 (19/3) | 69 | 59 | 128 | 46.1% |
| W13 (26/3) | 103 | 71 | 174 | 40.8% |
| **Total** | **2,305** | **1,053** | **3,358** | **31.4%** |

**Observations:**
- **W01** là tuần launch với volume đột biến (604 old) → có thể do migration / campaign đẩy mạnh KH cũ.
- Sau W01, số lượng old giảm rõ rệt và ổn định ở mức thấp hơn.
- Các cohort gần đây (W09–W13) có size nhỏ → độ tin cậy thống kê của retention thấp hơn.

### 2.2 Tỷ trọng KH mới theo thời gian

![% New Trend](chart2_pct_new_trend.png)

Tỷ trọng KH mới tăng từ **~17%** (W01) lên **40–58%** ở các cohort cuối → chương trình đang chuyển dịch sang thu hút khách mới, nhưng absolute volume tổng thể đang thu hẹp.

---

## 3. Retention Analysis

### 3.1 Retention Curve so sánh (Weighted Average)

![Retention Curve](chart3_retention_curve.png)

| Weeks since join | Old (weighted) | New (weighted) | Gap (pp) |
|------------------|---------------:|---------------:|---------:|
| W+1 | 31.4% | 16.5% | +14.9 |
| W+2 | 26.3% | 11.8% | +14.5 |
| W+3 | 22.3% | 10.8% | +11.5 |
| W+4 | 21.6% | 11.8% | +9.8 |
| W+5 | 24.2% | 11.6% | +12.6 |
| W+6 | 27.5% | 10.6% | +16.9 |
| W+7 | 27.6% | 10.8% | +16.8 |
| W+8 | 27.4% | 11.0% | +16.4 |
| W+9 | 28.2% | 12.5% | +15.7 |
| W+10 | 27.4% | 11.7% | +15.7 |

**Pattern:**
- **Old**: Drop mạnh 3–4 tuần đầu → sau đó **plateau / nhẹ hồi phục** quanh 25–28%.
- **New**: Drop nhanh rồi **plateau thấp** quanh 10–12%, hầu như không recovery.
- Khoảng cách duy trì ổn định ~15 percentage points từ W+6 trở đi.

### 3.2 Week-1 Retention theo từng Cohort

![W+1 Retention](chart4_w1_retention.png)

| Cohort | Old W+1 | New W+1 |
|--------|--------:|--------:|
| W01 | **50%** | 19% |
| W02 | 25% | 16% |
| W03 | 27% | 21% |
| W04 | 19% | 13% |
| W05 | 22% | 12% |
| W06 | 23% | 20% |
| W07 | 20% | 18% |
| W08 | 33% | 14% |
| W09 | 23% | 16% |
| W10 | 26% | 11% |
| W11 | 30% | 18% |
| W12 | 19% | 15% |
| **Avg (simple)** | **26.4%** | **16.1%** |

> **Lưu ý:** Cohort W01 Old có W+1 = 50% bất thường cao. Nên kiểm tra lại logic tính active / định nghĩa retention của tuần launch.

### 3.3 Long-term Plateau (W+6 onwards)

![Long-term Plateau](chart8_longterm_plateau.png)

Từ W+6 trở đi, Old duy trì khoảng **27–28%**, New chỉ còn **~11%** → Old giữ chân tốt gấp khoảng **2.5 lần**.

---

## 4. Cohort Heatmaps

### 4.1 Old Customers (pre-2022)

![Heatmap Old](chart5_heatmap_old.png)

- Màu đậm hơn = retention cao hơn.
- W01 nổi bật với retention cao xuyên suốt.
- Các cohort sau có pattern tương đối đồng nhất: drop đầu → ổn định.

### 4.2 New Customers (after 2022)

![Heatmap New](chart6_heatmap_new.png)

- Thang màu thấp hơn rõ rệt (max scale 25% vs 50% của Old).
- Hầu hết ô nằm ở vùng 8–16% sau W+2.
- Không có cohort nào của New đạt được mức plateau của Old.

---

## 5. Insights & Business Implications

### 5.1 Gap cấu trúc giữa Old và New

| Aspect | Old | New | Implication |
|--------|-----|-----|-------------|
| W+1 Retention | 31.4% | 16.5% | New mất ~83% user sau 1 tuần |
| Long-term (W+6+) | ~27% | ~11% | LTV proxy của New thấp hơn nhiều |
| Recovery sau drop | Có (nhẹ) | Không | Old có core engaged user |

→ **KH cũ là xương sống** của chương trình loyalty hiện tại. KH mới đang “thử rồi bỏ” với tỷ lệ cao.

### 5.2 Volume & Mix

- Launch effect mạnh ở W01 → không bền vững.
- % New tăng nhưng absolute size giảm → đang dựa nhiều hơn vào khách mới chất lượng chưa cao.
- Cần pipeline acquisition + activation liên tục thay vì dựa vào 1 đợt push.

### 5.3 Rủi ro

1. Nếu không cải thiện retention của New → LTV trung bình của toàn bộ base sẽ bị kéo xuống khi tỷ trọng New tăng.
2. Size cohort gần đây nhỏ → khó đánh giá A/B test với statistical power cao.
3. W01 anomaly cần được clarify để tránh bias khi so sánh.

---

## 6. Recommendations

| Priority | Action | Expected Impact |
|----------|--------|-----------------|
| **P0** | Cải thiện onboarding tuần 1–2 cho New (first reward nhanh, tutorial, personalized push) | Tăng W+1 retention New từ 16% → target 25%+ |
| **P0** | A/B test incentive mạnh hơn cho New user trong 14 ngày đầu | Giảm early churn |
| **P1** | Phân tích sâu segment “loyal core” của Old (RFM, điểm tích lũy, category) | Định nghĩa rõ high-value segment để nurture |
| **P1** | Re-engagement campaign cho New đã churn sau W+2 | Thử recovery một phần |
| **P2** | Kiểm tra logic retention của cohort W01 | Đảm bảo data quality |
| **P2** | Xây dựng leading indicator dashboard (W+1, W+2 by segment) theo dõi realtime | Phát hiện sớm suy giảm |

---

## 7. Appendix – Methodology Notes

- **Cohort definition:** Tuần khách hàng bắt đầu tham gia chương trình Loyalty.
- **Segmentation:** `new_customer_after_2022 = 0` (Old) / `1` (New).
- **Retention metric:** Tỷ lệ KH vẫn còn active trong chương trình tại tuần W+n so với số lượng join tại W+0.
- **Weighted average:** Trung bình retention có trọng số theo cohort size để phản ánh đúng impact tổng thể.
- **Data period:** 13 tuần (W01 01/01 – W13 26/03). Các cohort gần cuối có ít điểm quan sát hơn → retention dài hạn chỉ tin cậy với cohort sớm (W01–W06).

---

*Report generated for internal use. Charts and tables based on provided cohort retention extract.*
