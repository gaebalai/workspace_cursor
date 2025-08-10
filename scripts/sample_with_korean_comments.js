/**
 * 예제 스크립트 - 한국어 주석 포함
 * 이 파일은 Cursor에서 한국어 주석을 사용하는 방법을 보여주는 예제입니다.
 */

// 사용자 정보를 관리하는 클래스
class UserManager {
    constructor() {
        // 사용자 목록 초기화
        this.users = [];
    }

    /**
     * 새 사용자 추가
     * @param {string} name - 사용자 이름
     * @param {string} email - 이메일 주소
     * @returns {Object} 생성된 사용자 객체
     */
    addUser(name, email) {
        // 입력값 검증
        if (!name || !email) {
            throw new Error('이름과 이메일 주소는 필수입니다');
        }

        // 이메일 주소 형식 확인
        const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        if (!emailRegex.test(email)) {
            throw new Error('올바른 이메일 주소 형식으로 입력해주세요');
        }

        // 사용자 객체 생성
        const newUser = {
            id: Date.now(), // 간단한 ID 생성
            name: name,
            email: email,
            createdAt: new Date().toLocaleString('ko-KR') // 한국 시간으로 기록
        };

        // 목록에 추가
        this.users.push(newUser);
        
        console.log(`새 사용자「${name}」을 추가했습니다`);
        return newUser;
    }

    /**
     * 모든 사용자 가져오기
     * @returns {Array} 사용자 목록
     */
    getAllUsers() {
        return this.users;
    }

    /**
     * 사용자 검색
     * @param {string} keyword - 검색 키워드(이름 또는 이메일)
     * @returns {Array} 검색 결과
     */
    searchUsers(keyword) {
        // 키워드가 비어 있으면 모두 반환
        if (!keyword) {
            return this.users;
        }

        // 이름 또는 이메일 주소로 부분 일치 검색
        return this.users.filter(user => 
            user.name.includes(keyword) || 
            user.email.includes(keyword)
        );
    }
}

// 사용 예제
function main() {
    console.log('=== 사용자 관리 시스템 데모 ===');
    
    // 관리자 인스턴스 생성
    const manager = new UserManager();

    try {
        // 사용자 추가
        manager.addUser('홍길동', 'hong@example.com');
        manager.addUser('이순신', 'lee@example.com');
        manager.addUser('김구', 'kim@example.com');

        // 모든 사용자 표시
        console.log('\n--- 등록된 사용자 목록 ---');
        const allUsers = manager.getAllUsers();
        allUsers.forEach(user => {
            console.log(`ID: ${user.id}, 이름: ${user.name}, 이메일: ${user.email}`);
        });

        // 사용자 검색
        console.log('\n--- "홍길동"으로 검색 ---');
        const searchResult = manager.searchUsers('홍길동');
        searchResult.forEach(user => {
            console.log(`검색 결과: ${user.name} (${user.email})`);
        });

    } catch (error) {
        console.error('오류가 발생했습니다:', error.message);
    }
}

// 내보내기(다른 파일에서 사용하는 경우)
module.exports = UserManager;

// 스크립트로 직접 실행된 경우
if (require.main === module) {
    main();
} 