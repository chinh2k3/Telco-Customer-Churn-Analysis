# Telco Customer Churn – Data Dictionary (Vietnamese)

## Purpose
This document is created to help understand the original raw dataset.
It does NOT modify or replace the raw data.
All modeling and processing should continue to use the original English columns.

---

## Column Definitions

| Column (EN)       | Column (VI – tham khảo)       | Mô tả |
|------------       |--------------------------     |------|
| customerID        | mã_khách_hàng                 | Mã định danh duy nhất của khách hàng |
| gender            | giới_tính                     | Giới tính khách hàng |
| SeniorCitizen     | người_cao_tuổi                | Khách hàng có phải người cao tuổi (1 = Có, 0 = Không) |
| Partner           | có_vợ_chồng                   | Khách hàng có vợ/chồng hay không |
| Dependents        | có_người_phụ_thuộc            | Khách hàng có người phụ thuộc hay không |
| tenure            | thời_gian_sử_dụng_tháng       | Số tháng khách hàng đã sử dụng dịch vụ |
| PhoneService      | sử_dụng_điện_thoại            | Khách hàng có sử dụng dịch vụ điện thoại hay không |
| MultipleLines     | nhiều_đường_dây               | Khách hàng có nhiều đường dây điện thoại |
| InternetService   | loại_dịch_vụ_internet         | Loại dịch vụ Internet đang sử dụng |
| OnlineSecurity    | bảo_mật_trực_tuyến            | Có sử dụng dịch vụ bảo mật trực tuyến |
| OnlineBackup      | sao_lưu_trực_tuyến            | Có sử dụng dịch vụ sao lưu trực tuyến |
| DeviceProtection  | bảo_vệ_thiết_bị               | Có sử dụng dịch vụ bảo vệ thiết bị |
| TechSupport       | hỗ_trợ_kỹ_thuật               | Có sử dụng dịch vụ hỗ trợ kỹ thuật |
| StreamingTV       | truyền_hình_trực_tuyến        | Có sử dụng dịch vụ truyền hình trực tuyến |
| StreamingMovies   | xem_phim_trực_tuyến           | Có sử dụng dịch vụ xem phim trực tuyến |
| Contract          | loại_hợp_đồng                 | Loại hợp đồng của khách hàng |
| PaperlessBilling  | hóa_đơn_điện_tử               | Có sử dụng hóa đơn điện tử |
| PaymentMethod     | phương_thức_thanh_toán        | Phương thức thanh toán |
| MonthlyCharges    | chi_phí_hàng_tháng            | Chi phí khách hàng trả mỗi tháng |
| TotalCharges      | tổng_chi_phí                  | Tổng chi phí khách hàng đã trả |
| Churn             | rời_bỏ_dịch_vụ                | Khách hàng có rời bỏ dịch vụ hay không |

---

## Notes
- The original dataset uses English column names and remains the single source of truth.
- Vietnamese column names are provided solely for interpretability and exploratory analysis.
- No data transformation or business logic is applied in this document.
