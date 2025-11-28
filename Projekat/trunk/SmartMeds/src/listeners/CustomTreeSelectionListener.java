package listeners;

import java.awt.Component;
import java.awt.event.MouseAdapter;
import java.awt.event.MouseEvent;

import javax.swing.JTree;
import javax.swing.SwingUtilities;
import javax.swing.event.TreeSelectionEvent;
import javax.swing.event.TreeSelectionListener;
import javax.swing.tree.TreePath;

import controller.state.ActiveState;
import model.table.CustomTableModel;
import model.tree.TreeElement;
import view.frame.MainView;

/**
 * Klasa za obradu promjene selekcije u application browseru.
* @author G1
 */
public class CustomTreeSelectionListener extends MouseAdapter implements TreeSelectionListener {

	Object node = null;
	JTree tree = null;
	@Override
	public void valueChanged(TreeSelectionEvent e) {
		tree = (JTree) e.getSource();
		node = tree.getLastSelectedPathComponent();
	}
	/**
	 * Metoda za obradu dogadjaja klika na stavku u JTree komponenti.
	 * Postavlja tabelu u centralni panel u skladu sa izaborom u App Browseru
	 */
	@Override
	public void mousePressed(MouseEvent e) {
		if(e.getSource() instanceof JTree) {
			if(e.getClickCount() == 2) {
				MainView mainFrame = (MainView)SwingUtilities.getWindowAncestor((Component)e.getSource());
				if(tree != null) {
					int row = tree.getRowForLocation(e.getX(), e.getY());
					
					if(row == -1) {
						tree.clearSelection();
					}
					else {
						TreePath selPath = tree.getPathForLocation(e.getX(), e.getY());	
						tree.setSelectionPath(selPath);
						if(selPath.getLastPathComponent() instanceof TreeElement.Table) {
							TreeElement.Table table = (TreeElement.Table)selPath.getLastPathComponent();
							CustomTableModel tableModel = new CustomTableModel(table);
							mainFrame.setTableModel(tableModel, table.getName());				

							mainFrame.setAppState(new ActiveState(mainFrame, table.getName()));
							
						}
					}
				}
			}
			else if(e.isMetaDown()) {
			}
		}
	}

}
