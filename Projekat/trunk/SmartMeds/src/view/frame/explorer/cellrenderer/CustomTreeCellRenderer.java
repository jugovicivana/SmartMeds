package view.frame.explorer.cellrenderer;

import java.awt.Color;
import java.awt.Component;
import java.awt.Image;

import javax.swing.Icon;
import javax.swing.ImageIcon;
import javax.swing.JComponent;
import javax.swing.JTree;
import javax.swing.tree.DefaultTreeCellRenderer;

/**
 * Klasa CustomTreeCellRenderer proširuje DefaultTreeCellRenderer i omogućava prilagođeno prikazivanje cvorova u JTree. 
 * Postavlja razlicite ikone za cvorove, kao i prilagođava boju pozadine na osnovu selektovanosti cvora.
 * @author G1
 */

public class CustomTreeCellRenderer extends DefaultTreeCellRenderer {

	private static final long serialVersionUID = 1L;
	Icon dbIcon = new ImageIcon(new ImageIcon("icons/logo.png").getImage().getScaledInstance(15, 15, Image.SCALE_SMOOTH));
	Icon packageIcon = new ImageIcon(new ImageIcon("icons/people.png").getImage().getScaledInstance(15, 15, Image.SCALE_SMOOTH));
	Icon tableIcon = new ImageIcon(new ImageIcon("icons/table.png").getImage().getScaledInstance(15, 15, Image.SCALE_SMOOTH));
	

	@Override
	public Component getTreeCellRendererComponent(JTree tree, Object value, boolean sel, boolean expanded, boolean leaf,
			int row, boolean hasFocus) {
		Component component = super.getTreeCellRendererComponent(tree, value, sel, expanded, leaf, row, hasFocus);
		if(leaf)
		{
			setIcon(tableIcon);
		}
		else if (tree.getModel().getRoot() == value) {
			
			setIcon(dbIcon);
		}
		
		else {
			Icon packageIcon = new ImageIcon(new ImageIcon("icons/" + value + ".png").getImage().getScaledInstance(20, 20, Image.SCALE_SMOOTH));

			setIcon(packageIcon);
		}
		
		
		 if(component instanceof JComponent)
		 {
			 JComponent jc=(JComponent)component;
			 if(sel)
			 {
				 jc.setBackground(new Color(122,186,120));
				 jc.setOpaque(true);
			 }
			 else
			 {
				 jc.setBackground(new Color(246,250,185));
				 jc.setOpaque(true);
			 }
				 
		 }
		 
		
		return component;
	}
}
