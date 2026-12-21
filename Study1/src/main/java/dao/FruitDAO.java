package dao;

import org.apache.ibatis.session.SqlSession;

public class FruitDAO {
	//참조 변수선언
	SqlSession sqlSession;
	//생성자 작성
	public FruitDAO( SqlSession sqlSession) {
	//객체 주입	
		this.sqlSession = sqlSession;
	}
	
	
	
}
