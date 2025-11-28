package view.frame;
import javax.swing.*;

import dbManipulation.DbManipulation;

import java.awt.*;
import java.awt.event.ActionEvent;
import java.awt.event.ActionListener;
import java.awt.event.KeyEvent;
import java.awt.event.MouseAdapter;
import java.awt.event.MouseEvent;
import java.awt.geom.AffineTransform;
import java.awt.image.BufferedImage;
import java.awt.image.RenderedImage;
import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;

/**
 * Klasa LoginView predstavlja korisnicki interfejs za prijavljivanje u aplikaciju.
 * Korisnik unosi korisnicko ime i lozinku, a interfejs omogućava prijavu ili izlaz iz aplikacije.
 * 
 * @author G1
 */
public class LoginView extends JFrame {

    private static final long serialVersionUID = 1L;
    private JTextField usernameField = new JTextField(20);
    private JPasswordField passwordField = new JPasswordField(20);
    private JLabel userLabel = new JLabel("Korisnicko ime:");
    private JLabel passwordLabel = new JLabel("Lozinka:");
    private JButton loginButton = new JButton("Prijavi se");
    private JButton cancelButton = new JButton("Otkaži");
 
    private JLabel logoLabel;
    
    /**
     * Konstruktor klase LoginView inicijalizuje interfejs za prijavljivanje.
     * Podešava osnovne elemente interfejsa, kao što su polja za unos korisnickog imena i lozinke, dugmad za prijavu i otkazivanje,
     * i dodaje odgovarajuće akcije na dugmad.
     * 
     * @param xml String koji može sadržavati konfiguracione parametre za prikaz.
     */

    public LoginView(String xml) {

        setTitle("Login");
        setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE);
        setLayout(new BorderLayout());
        setUndecorated(true);
        setSize(500, 550);
        setLocationRelativeTo(null);
        ImageIcon icon = new ImageIcon("icons/logo.png");
        setIconImage(icon.getImage());

        JPanel mainPanel = new JPanel();
        mainPanel.setLayout(new GridBagLayout());
        mainPanel.setBackground(new Color(216, 255,171)); 
        
        loginButton.setBackground(new Color(93, 146, 31)); 
        loginButton.setForeground(Color.white);
        loginButton.setOpaque(true); 
        loginButton.setBorderPainted(false); 
        
        cancelButton.setBackground(new Color(93, 146, 31)); 
        cancelButton.setOpaque(true); 
        cancelButton.setBorderPainted(false); 
        
        loginButton.addMouseListener(new MouseAdapter() {
            @Override
            public void mouseEntered(MouseEvent e) {
            	loginButton.setBackground(new Color	(154,205,50)); 
            }

            @Override
            public void mouseExited(MouseEvent e) {
            	loginButton.setBackground(new Color(93, 146, 31)); 
            }
        });
        
        cancelButton.addMouseListener(new MouseAdapter() {
            @Override
            public void mouseEntered(MouseEvent e) {
            	cancelButton.setBackground(new Color	(154,205,50)); 
            }

            @Override
            public void mouseExited(MouseEvent e) {
            	cancelButton.setBackground(new Color(93, 146, 31)); 
            }
        });
        
     
        ImageIcon logoIcon = new ImageIcon(Toolkit.getDefaultToolkit().getImage("icons/logo.png"));
        BufferedImage resized = new BufferedImage(logoIcon.getIconWidth() / 8, logoIcon.getIconHeight() / 8, BufferedImage.TYPE_INT_ARGB);
        Graphics2D g2d = resized.createGraphics();
        AffineTransform at = AffineTransform.getScaleInstance(
            (double) logoIcon.getIconWidth() / 8 / logoIcon.getIconWidth(), (double) logoIcon.getIconHeight() / 8 / logoIcon.getIconHeight());
        g2d.setRenderingHint(RenderingHints.KEY_INTERPOLATION, RenderingHints.VALUE_INTERPOLATION_BICUBIC);
        g2d.drawRenderedImage((RenderedImage) (toBufferedImage(logoIcon.getImage())), at);
        g2d.dispose();
        logoLabel = new JLabel(new ImageIcon(resized));

        cancelButton.addActionListener(new ActionListener() {
            public void actionPerformed(ActionEvent e) {
                System.exit(0);
            }
        });

        loginButton.setMnemonic(KeyEvent.VK_ENTER);
        this.getRootPane().setDefaultButton(loginButton);


        GridBagConstraints gbc = new GridBagConstraints();
        gbc.gridwidth = GridBagConstraints.REMAINDER;
        gbc.fill = GridBagConstraints.HORIZONTAL;
        gbc.insets = new Insets(5, 5, 5, 5);

        gbc.anchor = GridBagConstraints.CENTER;
        mainPanel.add(logoLabel, gbc);

        gbc.anchor = GridBagConstraints.LINE_END;
        mainPanel.add(userLabel, gbc);
        gbc.anchor = GridBagConstraints.LINE_START;
        mainPanel.add(usernameField, gbc);
        gbc.anchor = GridBagConstraints.LINE_END;
        mainPanel.add(passwordLabel, gbc);
        gbc.anchor = GridBagConstraints.LINE_START;
        mainPanel.add(passwordField, gbc);

        gbc.anchor = GridBagConstraints.CENTER;
        mainPanel.add(loginButton, gbc);

        gbc.anchor = GridBagConstraints.CENTER;
        mainPanel.add(cancelButton, gbc);

        add(mainPanel, BorderLayout.CENTER);

        setVisible(true);
    }
    
 

    public String getUsername() {
        return usernameField.getText();
    }

    public String getPassword() {
        return new String(passwordField.getPassword());
    }

    public JButton getLoginButton() {
        return loginButton;
    }

    private BufferedImage toBufferedImage(Image img) {
        if (img instanceof BufferedImage) {
            return (BufferedImage) img;
        }

        BufferedImage bimage = new BufferedImage(img.getWidth(null), img.getHeight(null), BufferedImage.TYPE_INT_ARGB);
        Graphics2D bGr = bimage.createGraphics();
        bGr.drawImage(img, 0, 0, null);
        bGr.dispose();

        return bimage;
    }
}

