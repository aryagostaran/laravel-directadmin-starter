# Laravel DirectAdmin Starter Kit (`laravel-directadmin-starter`)

استارترکیت و اسکریپت‌های آمادهٔ استقرار (Production Deployment) برای اجرای پروژه‌های **Laravel** روی هاست دایرکت‌ادمین با پشتیبانی از **Document Root (`/public`)**، **PostgreSQL 16 + PgBouncer**، **Redis (Unix Socket)** و **Supervisor Queue Worker**.

Production-ready deployment kit for running **Laravel** applications on DirectAdmin hosting with `/public` Document Root, PostgreSQL 16 + PgBouncer (`6432`), dedicated Redis Unix socket, and Supervisor queue workers.

---

## شامل چه فایل‌هایی است؟ (What's Included)

- `deploy.sh` — اسکریپت استقرار خودکار (کش کانفیگ/روت/ویو، اجرای امن `migrate --force` و ری‌استارت صف‌ها)
- `.env.pgbouncer.example` — نمونهٔ استاندارد اتصال به **PostgreSQL 16 + PgBouncer (پورت 6432)** و **سوکت Redis (`~/.redis/redis.sock`)**
- `supervisor-queue.conf` — پیکربندی نمونه برای اجرای دائمی `php artisan queue:work` در بخش Supervisor

## شروع سریع روی هاست دایرکت‌ادمین (Quick Start)

1. در کنترل‌پنل دایرکت‌ادمین، وارد **Document Root Manager** شوید و مسیر ریشهٔ دامنه را روی `/public` تنظیم کنید.
2. فایل `.env.pgbouncer.example` را به `.env` کپی کرده و مقادیر دیتابیس و سوکت Redis را وارد کنید.
3. از طریق **SSH / Web Terminal** اسکریپت استقرار را اجرا کنید:

```bash
chmod +x deploy.sh
./deploy.sh
```

4. برای اجرای دائمی صف‌های ایمیل و نوتیفیکیشن، دستور موجود در `supervisor-queue.conf` را در بخش **Supervisor** ثبت کنید.

## راهنماهای تکمیلی (Related Guides)

- [خرید هاست لاراول ایران و آلمان — آریا گستران](https://aryagostaran.com/hosting/laravel)
- [آموزش تغییر Document Root لاراول به پوشه public](https://aryagostaran.com/docs/directadmin-document-root-laravel)
- [راهنمای تنظیم Supervisor برای Queue Worker لاراول](https://aryagostaran.com/docs/directadmin-supervisor-queue-worker)
- [اتصال لاراول به PostgreSQL 16 و PgBouncer](https://aryagostaran.com/docs/directadmin-postgresql-pgbouncer)
- [تنظیم Cron Job لاراول (Schedule Run) در دایرکت‌ادمین](https://aryagostaran.com/docs/directadmin-cron-job-wp-laravel)

## License

MIT License — Published by [Arya Gostaran](https://aryagostaran.com).
