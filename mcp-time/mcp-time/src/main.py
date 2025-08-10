from datetime import datetime
from fastmcp import FastMCP
import pytz

mcp = FastMCP(name="TimeServer")

@mcp.tool()
def get_current_time() -> str:
    """현재의 한국 시간을 돌려줍니다. 형식: YYYY-MM-DD HH:MM:SS"""
    jst = pytz.timezone('Asia/Seoul')
    return datetime.now(jst).strftime("%Y-%m-%d %H:%M:%S")

@mcp.tool()
def get_formatted_timestamp() -> str:
    """문서용의 포맷된 타임 스탬프를 돌려줍니다.
    예: 마지막 업데이트: 2025-07-10 14:30:45 KST
    """
    jst = pytz.timezone('Asia/Seoul')
    current_time = datetime.now(jst)
    return f"마지막 업데이트: {current_time.strftime('%Y-%m-%d %H:%M:%S')} KST"

@mcp.tool()
def get_iso_timestamp() -> str:
    """ISO 8601 형식의 타임 스탬프를 돌려줍니다."""
    jst = pytz.timezone('Asia/Seoul')
    return datetime.now(jst).isoformat()

@mcp.tool()
def get_date_only() -> str:
    """현재의 날짜만을 돌려줍니다. 형식: YYYY-MM-DD"""
    jst = pytz.timezone('Asia/Seoul')
    return datetime.now(jst).strftime("%Y-%m-%d")

@mcp.tool()
def get_time_only() -> str:
    """현재의 시간만을 돌려줍니다. 형식: HH:MM:SS"""
    jst = pytz.timezone('Asia/Seoul')
    return datetime.now(jst).strftime("%H:%M:%S")

if __name__ == "__main__":
    mcp.run() 