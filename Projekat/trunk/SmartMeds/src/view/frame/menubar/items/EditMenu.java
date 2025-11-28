package view.frame.menubar.items;

import java.awt.Color;
import java.awt.Image;
import java.awt.Toolkit;
import java.awt.event.ActionEvent;
import java.awt.event.ActionListener;
import java.awt.event.KeyEvent;

import javax.swing.ImageIcon;
import javax.swing.JMenu;
import javax.swing.JMenuItem;
import javax.swing.JSeparator;
import javax.swing.KeyStroke;

import listeners.MenuEditActionListener;
import listeners.MenuReportActionListener;
import view.frame.menubar.CustomMenuUI;


/**
 * Edit podmeni aplikacije
 * @author G1
 */
public class EditMenu extends JMenu{

	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	private JMenuItem itemFirst = null;
	private JMenuItem itemNext = null;
	private JMenuItem itemPrev = null;
	private JMenuItem itemLast = null;
	private JMenuItem itemNew = null;
	private JMenuItem itemEdit = null;
	private JMenuItem itemDelete = null;
	private JMenuItem itemAccept = null;
	private JMenuItem itemCancel = null;
	private JMenu itemReport = null; //za kompleksne
	private JMenuItem prodaje; //za kompleksne
	private JMenuItem nabavke; //za kompleksne
	private JMenuItem nalozi; //za kompleksne

	private JMenu itemStaticReport = null; //za staticke
	private JMenuItem lijekUPoslovnici=null;
	private JMenuItem lijekUSkladistu=null;
	private JMenuItem mjesecnaProdaja=null;
	private JMenuItem godisnjaProdaja=null;
	private JMenuItem organizacioneJedinice=null;
	private JMenuItem korisnickiNalozi=null;
	private JMenuItem lijekovi=null;
	private JMenuItem poslovniSaradnik=null;




	private Toolkit toolkit = null;
	ActionListener actionListener = null;
	MenuReportActionListener reportListener  = null;
	
	
	public EditMenu() {
		
		toolkit = Toolkit.getDefaultToolkit();
		actionListener = new MenuEditActionListener();
		reportListener  = new MenuReportActionListener();
		
		setForeground(new Color(26,83,25));
		setText("Edit");
		setMnemonic('E');
		
		itemFirst = new JMenuItem("First");
		itemFirst.setAccelerator(KeyStroke.getKeyStroke(KeyEvent.VK_F, ActionEvent.CTRL_MASK | ActionEvent.SHIFT_MASK));
		itemFirst.setIcon(new ImageIcon(toolkit.getImage("icons/icons/fast-backward.png")
				.getScaledInstance(15, 15, Image.SCALE_SMOOTH)));
		itemFirst.setActionCommand("first");
		itemFirst.addActionListener(actionListener);
		itemFirst.setBackground(new Color(220,255,183));
		itemFirst.setForeground(new Color(26, 83, 25));

		
		itemNext = new JMenuItem("Next");
		itemNext.setAccelerator(KeyStroke.getKeyStroke(KeyEvent.VK_N, ActionEvent.CTRL_MASK | ActionEvent.SHIFT_MASK));
		itemNext.setIcon(new ImageIcon(toolkit.getImage("icons/icons/next.png")
				.getScaledInstance(15, 15, Image.SCALE_SMOOTH)));
		itemNext.setActionCommand("next");
		itemNext.addActionListener(actionListener);

		itemNext.setBackground(new Color(220,255,183));
		itemNext.setForeground(new Color(26, 83, 25));


		itemPrev = new JMenuItem("Previous");
		itemPrev.setAccelerator(KeyStroke.getKeyStroke(KeyEvent.VK_P, ActionEvent.CTRL_MASK | ActionEvent.SHIFT_MASK));
		itemPrev.setIcon(new ImageIcon(toolkit.getImage("icons/icons/back.png")
				.getScaledInstance(15, 15, Image.SCALE_SMOOTH)));
		itemPrev.setActionCommand("prev");
		itemPrev.addActionListener(actionListener);

		itemPrev.setBackground(new Color(220,255,183));
		itemPrev.setForeground(new Color(26, 83, 25));


		itemLast = new JMenuItem("Last");
		itemLast.setAccelerator(KeyStroke.getKeyStroke(KeyEvent.VK_L, ActionEvent.CTRL_MASK | ActionEvent.SHIFT_MASK));
		itemLast.setIcon(new ImageIcon(toolkit.getImage("icons/icons/fast-forward.png")
				.getScaledInstance(15, 15, Image.SCALE_SMOOTH)));
		itemLast.setActionCommand("last");
		itemLast.addActionListener(actionListener);

		itemLast.setBackground(new Color(220,255,183));
		itemLast.setForeground(new Color(26, 83, 25));

		
		

		itemNew = new JMenuItem("New");
		itemNew.setAccelerator(KeyStroke.getKeyStroke(KeyEvent.VK_N, ActionEvent.CTRL_MASK));
		itemNew.setIcon(new ImageIcon(toolkit.getImage("icons/icons/new.png")
				.getScaledInstance(15, 15, Image.SCALE_SMOOTH)));
		itemNew.setActionCommand("new");
		itemNew.addActionListener(actionListener);

		itemNew.setBackground(new Color(220,255,183));
		itemNew.setForeground(new Color(26, 83, 25));

		
		itemEdit = new JMenuItem("Edit");
		itemEdit.setAccelerator(KeyStroke.getKeyStroke(KeyEvent.VK_E, ActionEvent.CTRL_MASK));
		itemEdit.setIcon(new ImageIcon(toolkit.getImage("icons/icons/edit.png")
				.getScaledInstance(15, 15, Image.SCALE_SMOOTH)));
		itemEdit.setActionCommand("edit");
		itemEdit.addActionListener(actionListener);

		itemEdit.setBackground(new Color(220,255,183));
		itemEdit.setForeground(new Color(26, 83, 25));


		itemDelete = new JMenuItem("Delete");
		itemDelete.setAccelerator(KeyStroke.getKeyStroke(KeyEvent.VK_D, ActionEvent.CTRL_MASK));
		itemDelete.setIcon(new ImageIcon(toolkit.getImage("icons/icons/delete.png")
				.getScaledInstance(15, 15, Image.SCALE_SMOOTH)));
		itemDelete.setActionCommand("delete");
		itemDelete.addActionListener(actionListener);

		itemDelete.setBackground(new Color(220,255,183));
		itemDelete.setForeground(new Color(26, 83, 25));


		itemAccept = new JMenuItem("Accept");
		itemAccept.setAccelerator(KeyStroke.getKeyStroke(KeyEvent.VK_ENTER, ActionEvent.CTRL_MASK));
		itemAccept.setIcon(new ImageIcon(toolkit.getImage("icons/icons/check.png")
				.getScaledInstance(15, 15, Image.SCALE_SMOOTH)));
		itemAccept.setActionCommand("accept");
		itemAccept.addActionListener(actionListener);

		itemAccept.setBackground(new Color(220,255,183));
		itemAccept.setForeground(new Color(26, 83, 25));


		itemCancel = new JMenuItem("Cancel");
		itemCancel.setAccelerator(KeyStroke.getKeyStroke(KeyEvent.VK_ESCAPE, 0));
		itemCancel.setIcon(new ImageIcon(toolkit.getImage("icons/icons/cancel.png")
				.getScaledInstance(15, 15, Image.SCALE_SMOOTH)));
		itemCancel.setActionCommand("cancel");
		itemCancel.addActionListener(actionListener);

		itemCancel.setBackground(new Color(220,255,183));
		itemCancel.setForeground(new Color(26, 83, 25));


		
		
		itemStaticReport = new JMenu("Static Report");
		itemStaticReport.setMnemonic('S');
		itemStaticReport.setIcon(new ImageIcon(toolkit.getImage("icons/report.png")
				.getScaledInstance(15, 15, Image.SCALE_SMOOTH)));
		itemStaticReport.setUI(new CustomMenuUI(new Color(220, 255, 183), new Color(26, 83, 25)));
		
		

        itemReport = new JMenu("Report");
        itemReport.setMnemonic('R');
        itemReport.setIcon(new ImageIcon(toolkit.getImage("icons/report.png")
                .getScaledInstance(15, 15, Image.SCALE_SMOOTH)));
        itemReport.setUI(new CustomMenuUI(new Color(220, 255, 183), new Color(26, 83, 25))); // Postavljanje boje

        
        
        
        //-----STAVKE U ITEM REPORT-ZA KOMPLEKSNE IZVJEŠTAJE
        
        //prodaje stavke i recepti
        prodaje = new JMenuItem("Prodaje/Stavke/Recept");
        prodaje.setActionCommand("report-prodaje");
        prodaje.setBackground(new Color(220,255,183));
		prodaje.setForeground(new Color(26, 83, 25));
        prodaje.addActionListener(reportListener);
        
        //nabavke, stavke i pos. sar.
        nabavke=new JMenuItem("Nabavke/Stavke/Poslovni saradnik");
        nabavke.setActionCommand("report-nabavke");
        nabavke.setBackground(new Color(220,255,183));
        nabavke.setForeground(new Color(26, 83, 25));
        nabavke.addActionListener(reportListener);
        
        //kor. nal.  registar zaposlenih i raspored na radna mjesta
        nalozi=new JMenuItem("Nalozi/Registar zaposlenih/Raspored na radna mjesta");
        nalozi.setActionCommand("report-zaposleni");
        nalozi.setBackground(new Color(220,255,183));
        nalozi.setForeground(new Color(26, 83, 25));
        nalozi.addActionListener(reportListener);

        
        
		itemReport.add(prodaje);
		itemReport.add(nabavke);
		itemReport.add(nalozi);
		//----------------------------------------------------------------
		
		//STATICKI IZVJESTAJI
		
		lijekUPoslovnici = new JMenuItem("Lijekovi u poslovnicama");
		lijekUPoslovnici.setActionCommand("static-report-lp");
		lijekUPoslovnici.addActionListener(reportListener);
		lijekUPoslovnici.setBackground(new Color(220,255,183));
		lijekUPoslovnici.setForeground(new Color(26, 83, 25));

		lijekUSkladistu = new JMenuItem("Lijekovi u centralnom skladištu");
		lijekUSkladistu.setActionCommand("static-report-lc");
		lijekUSkladistu.addActionListener(reportListener);
		lijekUSkladistu.setBackground(new Color(220,255,183));
		lijekUSkladistu.setForeground(new Color(26, 83, 25));
		
		mjesecnaProdaja = new JMenuItem("Mjesecna prodaja");
		mjesecnaProdaja.setActionCommand("static-report-mp");
		mjesecnaProdaja.addActionListener(reportListener);
		mjesecnaProdaja.setBackground(new Color(220,255,183));
		mjesecnaProdaja.setForeground(new Color(26, 83, 25));
		
		godisnjaProdaja = new JMenuItem("Godišnja prodaja");
		godisnjaProdaja.setActionCommand("static-report-gp");
		godisnjaProdaja.addActionListener(reportListener);
		godisnjaProdaja.setBackground(new Color(220,255,183));
		godisnjaProdaja.setForeground(new Color(26, 83, 25));
		
		
		organizacioneJedinice = new JMenuItem("Organizacione jedinice");
		organizacioneJedinice.setActionCommand("static-report-oj");
		organizacioneJedinice.addActionListener(reportListener);
		organizacioneJedinice.setBackground(new Color(220,255,183));
		organizacioneJedinice.setForeground(new Color(26, 83, 25));
		
		
		
		korisnickiNalozi = new JMenuItem("Korisnicki nalozi");
		korisnickiNalozi.setActionCommand("static-report-kn");
		korisnickiNalozi.addActionListener(reportListener);
		korisnickiNalozi.setBackground(new Color(220,255,183));
		korisnickiNalozi.setForeground(new Color(26, 83, 25));
		
		lijekovi = new JMenuItem("Lijekovi");
		lijekovi.setActionCommand("static-report-l");
		lijekovi.addActionListener(reportListener);
		lijekovi.setBackground(new Color(220,255,183));
		lijekovi.setForeground(new Color(26, 83, 25));
		
		poslovniSaradnik = new JMenuItem("Poslovni saradnici");
		poslovniSaradnik.setActionCommand("static-report-ps");
		poslovniSaradnik.addActionListener(reportListener);
		poslovniSaradnik.setBackground(new Color(220,255,183));
		poslovniSaradnik.setForeground(new Color(26, 83, 25));
		
		
		
		itemStaticReport.add(lijekUPoslovnici);
		itemStaticReport.add(lijekUSkladistu);
		itemStaticReport.add(mjesecnaProdaja);
		itemStaticReport.add(godisnjaProdaja);
		itemStaticReport.add(organizacioneJedinice);
		itemStaticReport.add(korisnickiNalozi);
		itemStaticReport.add(lijekovi);
		itemStaticReport.add(poslovniSaradnik);


		add(itemFirst);
		add(itemLast);
		add(itemNext);
		add(itemPrev);
		add(new JSeparator());
		add(itemNew);
		add(itemEdit);
		add(itemDelete);
		add(new JSeparator());
		add(itemAccept);
		add(itemCancel);
		add(new JSeparator());
		add(itemReport);
		add(itemStaticReport);
	}


	public JMenuItem getItemFirst() {
		return itemFirst;
	}


	public JMenuItem getItemNext() {
		return itemNext;
	}


	public JMenuItem getItemPrev() {
		return itemPrev;
	}


	public JMenuItem getItemLast() {
		return itemLast;
	}


	public JMenuItem getItemNew() {
		return itemNew;
	}


	public JMenuItem getItemEdit() {
		return itemEdit;
	}


	public JMenuItem getItemDelete() {
		return itemDelete;
	}


	public JMenuItem getItemAccept() {
		return itemAccept;
	}


	public JMenuItem getItemCancel() {
		return itemCancel;
	}


	public JMenuItem getItemReport() {
		return itemReport;
	}


	public JMenu getItemStaticReport() {
		return itemStaticReport;
	}
	
	
}
