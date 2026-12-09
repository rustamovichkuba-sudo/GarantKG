# Бесплатный деплой Garant.kg

## Что уже работает (без ваших действий)

**Frontend** развёрнут на GitHub Pages (бесплатно, навсегда):

> https://rustamovichkuba-sudo.github.io/GarantKG/

- React-приложение отдаётся как статика, `.nojekyll` отключил обработку Jekyll
- SPA-роутинг работает через `404.html` redirect (например /GarantKG/listings)
- Страницы: главная, каталог, FAQ, «Как работает», «О платформе», вход, регистрация
- Каталог показывает демо-данные; кнопки входа/регистрации требуют backend

### Как обновить фронтенд после изменений кода

```powershell
# Windows PowerShell, из корня проекта
.\deploy-pages.ps1
```

Скрипт соберёт frontend, скопирует `dist/` в корень и запушит в `main`.
Через 1–2 минуты сайт обновится.

---

## Backend — Render.com (бесплатный тариф, нужен только ваш аккаунт)

Backend требует сервер с Python и PostgreSQL — GitHub Pages для этого не подходит.
Render.com даёт бесплатный тариф (web service 750 часов/мес + Postgres на 30 дней).

**Единственное, что нужно от вас** — регистрация (я не могу подтвердить ваш email):

1. Откройте https://dashboard.render.com/register
2. Зарегистрируйтесь (можно через GitHub-аккаунт — один клик)
3. Нажмите **New → Blueprint**
4. Выберите репозиторий `rustamovichkuba-sudo/GarantKG`
5. Render сам найдёт `render.yaml` и создаст:
   - `garantkg-api` — Django + gunicorn (free)
   - `garantkg-db` — PostgreSQL (free)
6. Нажмите **Apply** — через 3–5 минут API будет онлайн:
   `https://garantkg-api.onrender.com/api/v1/health/`

После этого API-адрес фронтенда меняется в `frontend/src/lib/api.ts`:

```ts
const API_URL = import.meta.env.VITE_API_URL || 'https://garantkg-api.onrender.com'
```

пересоберите фронтенд: `.\deploy-pages.ps1` (перед этим положив VITE_API_URL в .env или подставив адрес).

### Созданный администратор

При деплое автоматически создаётся админ:
- Телефон: `+996700000000`
- Пароль: `admin123`

**Смените пароль** после первого входа: `https://garantkg-api.onrender.com/admin/`

### Ограничения бесплатного тарифа Render

- Сервис «засыпает» после 15 минут простоя — первый запрос после паузы ждёт ~30 сек
- PostgreSQL free существует 30 дней (для «нескольких дней» более чем достаточно)
- Redis отсутствует — Celery работает синхронно (`CELERY_TASK_ALWAYS_EAGER=True`)

---

## Итоговая таблица

| Компонент | Хостинг | Тариф | Статус |
|-----------|---------|-------|--------|
| Frontend (React) | GitHub Pages | бесплатный, бессрочно | ✅ онлайн |
| Backend (Django) | Render | free 750 ч/мес | render.yaml готов |
| PostgreSQL | Render | free 30 дней | создаётся с backend |

Ничего платного не подключено.
