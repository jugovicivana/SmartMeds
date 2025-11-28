package listeners;

import java.awt.Desktop;
import java.awt.event.ActionEvent;
import java.awt.event.ActionListener;
import java.io.File;
import java.io.IOException;

/**
 * Klasa za otvaranje about.html fajla na osnovu klika na dugme
 * @author G1
 */
public class MenuHelpActionListener implements ActionListener {

	@Override
	public void actionPerformed(ActionEvent e) {
		// TODO Auto-generated method stub
		switch(e.getActionCommand()) {
		case "about":
			if (Desktop.isDesktopSupported()) {
			    Desktop desktop = Desktop.getDesktop();
			    File htmlFile = new File("doc/about.html");
			    try {
			        desktop.browse(htmlFile.toURI());
			    } catch (IOException er) {
			        er.printStackTrace();
			    }
			}
		}
	}
	

}
