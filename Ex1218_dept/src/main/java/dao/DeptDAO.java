package dao;



import java.util.List;

import org.apache.ibatis.session.SqlSession;

import vo.DeptVO;

public class DeptDAO {

	SqlSession sqlSession ;
	
	
	public DeptDAO(SqlSession sqlSession) {
		System.out.println("dao");
		this.sqlSession =sqlSession;
	
	}
	
	//부서목록 조회
	public List<DeptVO> selectList(){
		
		List<DeptVO> list = 
				sqlSession.selectList("d.dept_list");
		
		return list;
	}
	
	//부서등록
	public int deptRegister(DeptVO vo) {
		
		int res = sqlSession.insert("d.dept_insert",vo);
		
		return res;
		
	}
	
	//부서삭제
	public int deptDel(int deptno) {
		
		int res =sqlSession.delete("d.dept_del",deptno);
		
		return res;
	}
	
	//수정 전조회
	public DeptVO deptUpdForm(int deptno) {
		
		DeptVO vo =sqlSession.selectOne("d.dept_one", deptno);
		
		return vo;
		
	}
	
	//수정
	public int deptUpd(DeptVO vo) {
		
		int res = sqlSession.update("d.dept_upd", vo);
		
		return res;
	}
	
	
	
	
	
}
