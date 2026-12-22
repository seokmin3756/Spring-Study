package dao;



import java.util.List;

import org.apache.ibatis.session.SqlSession;

import vo.MemberVO;

public class MemberDAO {

	SqlSession sqlSession;
	public void setSqlSession(SqlSession sqlSession) {
		this.sqlSession = sqlSession;
	}
	
	public List<MemberVO> selectList(){
		
	List<MemberVO> list = sqlSession.selectList("m.member_list");
	return list;
		
	}
	
	public int delete( int idx) {
		
	int res = sqlSession.delete("m.member_del",idx);
	return res;
		
	}
	
	public int insert(MemberVO vo) {
		
		int res = sqlSession.insert("m.member_insert",vo);
		return res;
	}
	
	
}
