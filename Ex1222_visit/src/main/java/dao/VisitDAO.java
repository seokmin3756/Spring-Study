package dao;

import java.util.List;

import org.apache.ibatis.session.SqlSession;

import vo.VisitVO;

public class VisitDAO {

	SqlSession sqlSession;
	public VisitDAO(SqlSession sqlSession) {
		this.sqlSession = sqlSession;
	}
	
	//조회
	public List<VisitVO> selectList(){
		
		List<VisitVO> list = sqlSession.selectList("v.visit_list");
		return list;
		
	}
	//등록
	public int insert(VisitVO vo) {
		
		int res =sqlSession.insert("v.visit_insert", vo);
		return res;
	}
	//삭제
	public int delete(int idx) {
		
		int res =sqlSession.delete("v.vist_delete",idx);
		return res;
	}
}
