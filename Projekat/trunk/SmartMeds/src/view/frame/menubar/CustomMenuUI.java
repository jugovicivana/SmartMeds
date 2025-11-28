package view.frame.menubar;

import javax.swing.*;
import javax.swing.plaf.basic.BasicMenuUI;
import java.awt.*;
/**
 * CustomMenuUI je prilagođena implementacija korisnickog interfejsa koja omogućava promjenu boje pozadine i boje teksta menija.
 * @author G1
 */
public class CustomMenuUI extends BasicMenuUI {
    private Color backgroundColor;
    private Color foreColor;

    public CustomMenuUI(Color backgroundColor, Color foreColor) {
        this.backgroundColor = backgroundColor;
        this.foreColor=foreColor;
    }

    @Override
    public void paint(Graphics g, JComponent c) {
    	 JMenu menu = (JMenu) c;
         
         g.setColor(backgroundColor);
         g.fillRect(0, 0, menu.getWidth(), menu.getHeight());
         
         g.setColor(foreColor);
         FontMetrics fm = g.getFontMetrics();
         String text = menu.getText();
         int x = 5; 
         int y = (menu.getHeight() + fm.getAscent()) / 2; 
         super.paint(g, c);
    }
}
