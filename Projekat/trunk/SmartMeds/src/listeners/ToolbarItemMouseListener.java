package listeners;

import java.awt.Color;
import java.awt.event.MouseEvent;
import java.awt.event.MouseListener;

import javax.swing.JButton;

import view.frame.toolbar.RoundedButton;

/**
 * Listener za kretanje i klik misa na stavke toolbara. (promjena izgleda prilikom hover-a i klika na dugme).
 * @author G1
 */
public class ToolbarItemMouseListener implements MouseListener {

	@Override
	public void mouseClicked(MouseEvent e) {

	}

	@Override
	public void mousePressed(MouseEvent e) {

		JButton source = (JButton) e.getSource();
		if(source.isEnabled())
			source.setBackground(new Color(193,242,176));
	}

	@Override
	public void mouseReleased(MouseEvent e) {
		JButton source = (JButton) e.getSource();
		if(source.isEnabled())
			source.setBackground(source.getParent().getBackground());

	}

	@Override
	public void mouseEntered(MouseEvent e) {
		
		RoundedButton sourceR = (RoundedButton) e.getSource();
		if(sourceR.isEnabled())
			sourceR.setBackground(new Color(101,183,65));
	}

	@Override
	public void mouseExited(MouseEvent e) {
		RoundedButton source = (RoundedButton) e.getSource();
		if(source.isEnabled())
			source.setBackground(source.getParent().getBackground());
	}

}
