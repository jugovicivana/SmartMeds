package view.frame.explorer;

import java.awt.Color;

import javax.swing.BorderFactory;
import javax.swing.BoxLayout;
import javax.swing.JPanel;
import javax.swing.JScrollPane;
import javax.swing.JTree;
import javax.swing.tree.TreeSelectionModel;

import listeners.CustomTreeSelectionListener;
import model.Model;
import view.frame.explorer.cellrenderer.CustomTreeCellRenderer;
/**
 * Klasa ExplorerPanel predstavlja panel u korisnickom interfejsu koji sadrži JTree
 * za prikaz stabla podataka. Konfigurise izgled stabla, ukljucujuci prilagođeni renderer, 
 * selekciju i pozadinsku boju. Takođe postavlja JScrollPane za omogućavanje pomijeranja
 * sadržaja panela.
 * @author G1
 */
public class ExplorerPanel extends JPanel {

	private static final long serialVersionUID = 1L;
	private JTree tree = null;
	
	/**
	 *  Konstruktor klase koji služi za kreiranje objekta ExplorerPanel klase.
	 *
	 * @param model model podataka na osnovu kog se generiše stablo.
	 */
	public ExplorerPanel(Model model) {
		setLayout(new BoxLayout(this,  BoxLayout.LINE_AXIS));
		tree = new JTree(model.getTreeModel());
		
		tree.getSelectionModel().setSelectionMode(TreeSelectionModel.DISCONTIGUOUS_TREE_SELECTION);

		
		tree.setCellRenderer(new CustomTreeCellRenderer());
		
		CustomTreeSelectionListener customTreeSelectionListener = new CustomTreeSelectionListener();
		tree.addTreeSelectionListener(customTreeSelectionListener);
		tree.addMouseListener(customTreeSelectionListener);
		tree.setBackground(new Color(246,250,185));
		JScrollPane scrollPane = new JScrollPane(tree);
		scrollPane.getViewport().setBackground(new Color(246,250,185));
		add(scrollPane);
		
		setBorder(BorderFactory.createLineBorder(new Color(101,183,65), 3));
	}
}
