#!/usr/bin/env python3
"""
한국 시간 타임 스탬프를 얻는 도우미 스크립트
"""

from datetime import datetime
import pytz

def get_formatted_timestamp():
    """문서용 포맷팅된 타임스탬프를 반환합니다.
    예: 최종 업데이트: 2025-05-28 14:30:45 KST
    """
    kst = pytz.timezone('Asia/Seoul')
    current_time = datetime.now(kst)
    return f"최종 업데이트: {current_time.strftime('%Y-%m-%d %H:%M:%S')} KST"

def get_current_time():
    """현재 한국 시간을 반환합니다. 포맷: YYYY-MM-DD HH:MM:SS"""
    kst = pytz.timezone('Asia/Seoul')
    return datetime.now(kst).strftime("%Y-%m-%d %H:%M:%S")

def get_iso_timestamp():
    """ISO 8601 형식의 타임스탬프를 반환합니다."""
    kst = pytz.timezone('Asia/Seoul')
    return datetime.now(kst).isoformat()

def get_date_only():
    """현재 날짜만 반환합니다. 포맷: YYYY-MM-DD"""
    kst = pytz.timezone('Asia/Seoul')
    return datetime.now(kst).strftime("%Y-%m-%d")

def get_time_only():
    """현재 시간만 반환합니다. 포맷: HH:MM:SS"""
    kst = pytz.timezone('Asia/Seoul')
    return datetime.now(kst).strftime("%H:%M:%S")

if __name__ == "__main__":
    import sys
    
    # 명령줄 인수에 따라 다른 형식 출력
    if len(sys.argv) > 1:
        if sys.argv[1] == "formatted":
            print(get_formatted_timestamp())
        elif sys.argv[1] == "current":
            print(get_current_time())
        elif sys.argv[1] == "iso":
            print(get_iso_timestamp())
        elif sys.argv[1] == "date":
            print(get_date_only())
        elif sys.argv[1] == "time":
            print(get_time_only())
        else:
            print("사용법: python get_timestamp.py [formatted|current|iso|date|time]")
            sys.exit(1)
    else:
        # 기본값은 포맷팅된 타임스탬프
        print(get_formatted_timestamp()) 