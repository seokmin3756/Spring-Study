package dao;

import java.util.List;

import org.apache.ibatis.session.SqlSession;

import vo.StudentVO;

public class StudentDAO {

	SqlSession sqlSession;
	public StudentDAO(SqlSession sqlSession) {
		
		this.sqlSession = sqlSession;
	}
	
	//조회
	public List<StudentVO> selectList(){
		
	 List<StudentVO> list = sqlSession.selectList("s.student_list");
	 
	 return list;
		
	}
	
	//삭제
	public int delete(int no) {
		
		int res = sqlSession.delete("s.student_del",no);
		return res;
		
	}
	
	//등록
	public int insert(StudentVO vo) {
		
		int res = sqlSession.insert("s.student_insert",vo);
		return res;
	}
	
	//수정전 조회
	public StudentVO  selectOne(int no) {
		StudentVO vo = sqlSession.selectOne("s.student_one",no);
		return vo;
	}
	
	//수정
	public int update(StudentVO vo) {
		
		int res = sqlSession.update("s.student_modify",vo);
		return res;
	}
	
	
}
