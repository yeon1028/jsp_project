package service;

import java.util.List;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import domain.Board;
import repository.BoardDAO;
import repository.BoardDAOImpl;


public class BoardServiceImpl implements BoardService {
	
	private static final Logger log = LoggerFactory.getLogger(BoardServiceImpl.class);
	
	private BoardDAO bdao;
	
	public BoardServiceImpl() {
		bdao = new BoardDAOImpl();
	}

	@Override
	public int insert(Board b) {
		return bdao.insert(b);
	}

	@Override
	public List<Board> getList() {
		// TODO Auto-generated method stub
		return bdao.getList();
	}

}
