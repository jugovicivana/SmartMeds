package view.frame.toolbar;

import javax.swing.*;
import java.awt.*;
import java.awt.geom.RoundRectangle2D;
/**
 * Klasa RoundedButton predstavlja dugme sa zaobljenim ivicama.
 * Dugme se koristi za prikaz ikona i omogućava prilagođeno
 * stilizovanje sa zaobljenim ivicama i bez okvira.
 * @author G1
 */
public class RoundedButton extends JButton {
    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	private Color backgroundColor = new Color(220, 255, 183); // Boja pozadine

    public RoundedButton(ImageIcon icon) {
        super(icon);
        setContentAreaFilled(false); 
        setBorderPainted(false); 
        setFocusPainted(false); 
    }

    @Override
    protected void paintComponent(Graphics g) {
        if (getModel().isArmed()) {
            g.setColor(getBackground().darker());
        } else {
            g.setColor(getBackground());
        }
        g.fillRoundRect(0, 0, getWidth(), getHeight(), 20, 20); 
        super.paintComponent(g); 
    }

    @Override
    protected void paintBorder(Graphics g) {
        // Nema dodatnog okvira
    }

    @Override
    public void setBackground(Color bg) {
        this.backgroundColor = bg;
        super.setBackground(bg);
    }
}
