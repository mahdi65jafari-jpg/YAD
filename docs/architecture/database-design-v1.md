# طراحی پایگاه داده مالی YAD — نسخه ۱

## تصمیم‌های تأییدشده
- ارز عملیاتی نسخه اول: ریال (IRR).
- همه حساب‌های بانکی و صندوق‌های شرکت و حساب‌های مرتبط با پروژه‌ها در سامانه ثبت می‌شوند.
- یک حساب بانکی می‌تواند گردش مالی چند پروژه را نگهداری کند.
- هر تراکنش می‌تواند به یک یا چند پروژه تخصیص یابد.
- مبلغ تخصیص‌ها باید با مبلغ تراکنش برابر باشد؛ هر بخش تخصیص‌نیافته باید صریحاً در وضعیت «در انتظار تخصیص» باقی بماند.
- تمام پرداخت‌ها برای نهایی‌شدن نیازمند تأیید مدیرعامل هستند.
- انتقال بین حساب‌های متعلق به شرکت درآمد یا هزینه محسوب نمی‌شود.
- حذف فیزیکی تراکنش ثبت‌شده مجاز نیست؛ اصلاح باید با سند اصلاحی و ردپای ممیزی انجام شود.

## جداول پیشنهادی

### 1. companies
- id
- legal_name
- base_currency
- created_at

### 2. users
- id
- full_name
- username
- password_hash
- role
- is_active
- created_at

نقش‌های اولیه: CEO، FINANCE_MANAGER، EMPLOYEE.

### 3. accounts
- id
- company_id
- account_code
- account_name
- account_type
- bank_name
- account_number_masked
- currency
- is_active

انواع حساب: BANK، CASH، PETTY_CASH، RECEIVABLE، PAYABLE، CLEARING، LOAN، EQUITY، REVENUE، EXPENSE.

### 4. projects
- id
- company_id
- project_code
- project_name
- status
- start_date
- end_date

### 5. parties
- id
- company_id
- party_name
- party_type
- national_or_company_id
- contact_details

### 6. transactions
- id
- company_id
- transaction_number
- transaction_date
- transaction_type
- source_account_id
- destination_account_id
- total_amount_irr
- party_id
- description
- status
- created_by
- created_at
- approved_by
- approved_at
- posted_at
- reversal_of_transaction_id

انواع تراکنش: RECEIPT، PAYMENT، TRANSFER، JOURNAL_ADJUSTMENT.
وضعیت‌ها: DRAFT، PENDING_APPROVAL، APPROVED، REJECTED، POSTED، REVERSED.

### 7. transaction_allocations
- id
- transaction_id
- project_id (nullable فقط برای سهم عمومی شرکت)
- allocation_type (PROJECT یا COMPANY_OVERHEAD)
- amount_irr
- description

قید کنترلی: مجموع تخصیص‌های هر تراکنش نباید از مبلغ کل آن بیشتر شود و برای نهایی‌سازی باید برابر مبلغ کل باشد.

### 8. approvals
- id
- transaction_id
- approver_user_id
- decision
- decision_note
- decided_at

### 9. due_dates
- id
- company_id
- party_id
- project_id
- related_transaction_id
- due_date
- amount_irr
- due_type
- status

### 10. attachments
- id
- transaction_id
- file_name
- storage_key
- mime_type
- uploaded_by
- uploaded_at

### 11. audit_logs
- id
- user_id
- entity_type
- entity_id
- action
- before_data
- after_data
- created_at

## قواعد مالی و کنترلی
1. همه مبالغ در نسخه اول به‌صورت عدد صحیح ریال ذخیره شوند.
2. انتقال داخلی باید دو سمت بدهکار/بستانکار یا خروج/ورود متناظر داشته باشد و در گزارش درآمد و هزینه خنثی شود.
3. تخصیص چندپروژه‌ای از طریق transaction_allocations انجام می‌شود؛ حساب بانکی به پروژه قفل نمی‌شود.
4. سهم عمومی شرکت با allocation_type برابر COMPANY_OVERHEAD ثبت می‌شود و project_id ندارد.
5. تراکنش پرداخت تا تأیید مدیرعامل نباید به‌عنوان پرداخت قطعی ثبت شود.
6. ثبت‌کننده و تأییدکننده باید قابل ردیابی باشند؛ ثبت‌کننده نباید بتواند تأیید نهایی خودش را انجام دهد.
7. تراکنش POSTED حذف فیزیکی نمی‌شود؛ اصلاح از طریق سند معکوس/اصلاحی و audit log است.
8. اسناد پیوست باید با کنترل دسترسی و نسخه پشتیبان امن نگهداری شوند.

## مواردی که پیش از پیاده‌سازی فیزیکی باید نهایی شوند
- نوع و نسخه پایگاه داده و زیرساخت سرور.
- کدینگ تفصیلی حساب‌ها و نگاشت آن با راهکار.
- سیاست قطعی نگهداری فایل‌ها و پشتیبان‌گیری.
- روش ورود اطلاعات و کنترل مغایرت با راهکار.
- جزئیات حسابداری دوطرفه و دفتر کل، پس از بررسی نیازهای حسابداری شرکت.

این سند طراحی اولیه است و پیش از ساخت پایگاه داده عملیاتی باید با مدیر مالی و ساختار واقعی کدینگ راهکار تطبیق داده شود.
