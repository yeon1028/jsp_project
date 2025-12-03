package repository;

import java.util.List;

import org.apache.ibatis.session.SqlSession;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import domain.Board;
import orm.DatabaseBuilder;

public class BoardDAOImpl implements BoardDAO {
	private static final Logger log = LoggerFactory.getLogger(BoardDAOImpl.class);
	private SqlSession sql;
	
	public BoardDAOImpl() {
		// DB builder / mybatis.xml / session 열기
		new DatabaseBuilder();
		sql = DatabaseBuilder.getFactory().openSession();
	}

	@Override
	public int insert(Board b) {
		int isOk = sql.insert("boardMapper.add", b);
		if(isOk > 0) sql.commit();
		return isOk;
	}

	@Override
	public List<Board> getList() {
		List<Board> list = sql.selectList("boardMapper.list");
		return list;
	}

	
	
}
