from pathlib import Path

from app.config import DB_PATH
from app import database as db
from app.app_ui import FinanceApp


def database_has_user_data() -> bool:
    if not DB_PATH.exists():
        return False
    try:
        with db.get_connection() as conn:
            row = conn.execute("SELECT COUNT(*) AS total FROM lancamentos").fetchone()
            return bool(row and row["total"] > 0)
    except Exception:
        return False


if __name__ == "__main__":
    existed_with_data = database_has_user_data()
    db.init_db()
    app = FinanceApp(show_startup_options=existed_with_data)
    app.mainloop()
