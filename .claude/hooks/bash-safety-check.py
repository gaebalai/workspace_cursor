#!/usr/bin/env python3

import json
import sys
import re
from datetime import datetime

def log_event(event_type, command, action=""):
    """로그 파일에 기록"""
    timestamp = datetime.now().strftime('%Y-%m-%d %H:%M:%S')
    log_file = os.path.expanduser("~/.claude_safety_hooks.log")
    with open(log_file, 'a') as f:
        f.write(f"[{timestamp}] {event_type}: {command} {action}\n")

def check_dangerous_command(command):
    """위험한 명령 확인"""
    
    # rm -rf 패턴
    if re.search(r'rm\s+(-\w*r\w*f|-\w*f\w*r)', command):
        print("""
🚨 ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
   위험한 명령이 감지되었습니다!
🚨 ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

⚠️  명령: {}
💀 위험도: 높음(완전 삭제/복원 불가능)

✅ 대안:
   1. gomi 명령 사용(복원 가능): {}
   
   2. 더 신중한 삭제:
      - 먼저 ls로 확인
      - 단계적 삭제(rm -r without -f)

❌ 이 명령은 차단되었습니다.

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
""".format(command, re.sub(r'rm\s+-rf', 'gomi', command)), file=sys.stderr)
        return False
    
    # sudo rm 패턴
    if re.search(r'sudo\s+rm\s+', command):
        print("""
🚨 시스템 수준의 삭제 명령이 감지되었습니다
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

⚠️  명령: {}
🔒 권한: 시스템 관리자

❌ 보안 정책에 의해 차단되었습니다.
""".format(command), file=sys.stderr)
        return False
    
    # curl/wget | bash/sh 패턴
    if re.search(r'(curl|wget)\s+.*\|\s*(bash|sh)', command):
        print("""
🚨 미검증 스크립트 실행이 감지되었습니다
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

⚠️  명령: {}
🔍 리스크: 미검증 코드 직접 실행

✅ 권장 절차:
   1. 먼저 스크립트 다운로드
   2. 내용 확인
   3. 보안성 검증 후 실행

❌ 이 명령은 차단되었습니다.
""".format(command), file=sys.stderr)
        return False
    
    # 시스템 디렉토리 삭제 작업
    if re.search(r'rm\s+.*(/\s|/bin|/etc|/usr|/var|/System|/Library)', command):
        print("""
🚨 시스템 디렉토리 삭제 작업이 감지되었습니다
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

⛔ 절대 실행하지 마세요!
💀 명령: {}

❌ 차단되었습니다.
""".format(command), file=sys.stderr)
        return False
    
    # chmod 777 (경고 오직)
    if re.search(r'chmod\s+777', command):
        print("""
⚠️  보안 리스크가 있는 명령
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

🔓 명령: {}
🚨 리스크: 모든 사용자에게 모든 권한 부여

💡 권장 대안:
   - chmod 755 (실행 가능한 파일)
   - chmod 644 (일반 파일)
   - chmod 600 (민감한 파일)

⚠️  주의하여 실행해주세요.
""".format(command), file=sys.stderr)
        # 경고 오직 (차단하지 않음)
        return True
    
    return True

def main():
    # 표준 입력에서 JSON 읽기
    try:
        data = json.load(sys.stdin)
        
        # Bash 명령 가져오기
        command = data.get('params', {}).get('command', '')
        
        # 위험한 명령 확인
        if not check_dangerous_command(command):
            # 위험한 명령은 차단(exit code 2)
            sys.exit(2)
        
        # 안전한 명령은 통과
        sys.exit(0)
        
    except Exception as e:
        print(f"Error in safety check: {e}", file=sys.stderr)
        # 오류의 경우 안전을 위해 통과
        sys.exit(0)

if __name__ == "__main__":
    import os
    main()