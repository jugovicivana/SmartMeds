package view.frame.form.input;

import java.awt.BorderLayout;
import java.awt.Color;
import java.awt.Dimension;

import javax.swing.BorderFactory;
import javax.swing.Box;
import javax.swing.BoxLayout;
import javax.swing.ImageIcon;
import javax.swing.JButton;
import javax.swing.JDialog;
import javax.swing.JPanel;
import javax.swing.JScrollPane;
import javax.swing.ListSelectionModel;
import javax.swing.border.Border;

import view.frame.table.Table;
import view.frame.toolbar.categories.ConfirmSelection;
import view.frame.toolbar.categories.NavigationSelection;

/**
 * Selektorski dijalog koji omogucava izbor vrijednosti u poljima koja predstavljaju strane kljuceve.
 * U dijalogu se prikazuje tabela iz koje se bira red ciji ce identifikator da se unese kao strani kljuc.
 * @author G1

 */
public class SelectionDialog extends JDialog{

	private static final long serialVersionUID = 1L;
	
	private Object selectedValue;
	private Table table;
	
	/**
	 * Konstruktor za inicijalizaciju selektorskog dijaloga
	 * 
	 * @param linkedField polje koje je pozvalo selektorski dijalog i u koje treba smjestiti novu vrijednost
	 * @param tableView tabela koja se prikazuje u selektorskom dijalogu
	 * @param table Naziv tabele koja se prikazuje u selektorskom dijalogu
	 * @param refColumn kolona koja sluzi za prikaz vrijednosti
	 * @param currentRow trenutno izabrani red
	 */
	public SelectionDialog(LinkedField linkedField, Table tableView, String table, String refColumn, int currentRow) {
		setTitle(table);

		tableView.setTableModel();
		this.table=tableView;
		if(currentRow > -1)
		this.selectedValue = tableView.getValueAt(currentRow, tableView.getTableModel().findColumn(refColumn));
        setIconImage(new ImageIcon("icons/logo.png").getImage());
		setLayout(new BorderLayout());

		NavigationSelection nav=new NavigationSelection();
		ConfirmSelection conf=new ConfirmSelection();
		
		JButton btnOk = new JButton("Potvrdi");
		btnOk.setPreferredSize(new Dimension(200, 20));
		btnOk.setBackground(new Color(80,141,78));

		btnOk.addActionListener(e->{
			linkedField.setValue(selectedValue);
			dispose();
		});
		
		
		conf.getBtnAccept().addActionListener(e->{
			linkedField.setValue(selectedValue);
			dispose();
		});
		
		conf.getBtnCancel().addActionListener(e->{dispose();});
				
		JButton btnCancel = new JButton("Odustani");
		btnCancel.setPreferredSize(new Dimension(200, 20));
		btnCancel.setBackground(new Color(80,141,78));
		btnCancel.addActionListener(e->{dispose();});
		
		tableView.setSelectionListener(e->{
			if(e.getValueIsAdjusting()) {
				return;
			}
			ListSelectionModel lsm = (ListSelectionModel)e.getSource();
			if(!lsm.isSelectionEmpty()){
				int selectedRow = lsm.getMinSelectionIndex();
				int selectedCol = tableView.getTableModel().getIndexOfColumn(refColumn);				
				
				selectedValue = tableView.getModel().getValueAt(selectedRow, selectedCol);
			}
		});
		
		setDefaultCloseOperation(DISPOSE_ON_CLOSE);
		
		JScrollPane scrollPane = new JScrollPane(tableView);

		setPreferredSize(new Dimension(900, 300));
		scrollPane.getViewport().setBackground(new Color(246,250,185)); 
        tableView.setOpaque(false);
        Border border = BorderFactory.createLineBorder(new Color(80,141,78), 2);
        scrollPane.setBorder(border);    
        
        
		JPanel pnlButtons = new JPanel();
		pnlButtons.setPreferredSize(new Dimension(800, 50));
		pnlButtons.setBackground(new Color(246,250,185));
		
		pnlButtons.setLayout(new BoxLayout(pnlButtons, BoxLayout.X_AXIS));
		pnlButtons.add(Box.createHorizontalGlue());
		pnlButtons.add(btnOk);
		pnlButtons.add(Box.createHorizontalStrut(10));
		pnlButtons.add(btnCancel);
		pnlButtons.add(Box.createHorizontalGlue());
		this.getRootPane().setDefaultButton(btnOk);
		tableView.setRowSelectionInterval(currentRow, currentRow);
		add(nav, BorderLayout.NORTH);

		nav.add(conf);
		add(scrollPane, BorderLayout.CENTER);
		add(pnlButtons, BorderLayout.SOUTH);
		
		setModalityType(ModalityType.APPLICATION_MODAL);
		pack();
		setLocationRelativeTo(null);
		setVisible(true);

	}
	/**
	 * Selektuje sljedeći red u tabeli. Ako je selektovan posljednji red, 
	 * selektuje prvi red.
	 */
	public void handleNext() {
		int row = table.getSelectedRow();
		row++;
		if(row >= table.getRowCount()) {
			row = 0;
		}
		table.setRowSelectionInterval(row, row);
	}
	/**
	 * Selektuje prvi red u tabeli.
	 */
	public void handleFirst() {
		table.setRowSelectionInterval(0, 0);
		
	}
	
	/**
	 * Selektuje prethodni red u tabeli. Ako je selektovan prvi red,
	 * selektuje posljednji red.
	 */
	public void handlePrev() {

		int row = table.getSelectedRow();
		row--;
		if(row < 0) {
			row = table.getRowCount()-1;
		}
		table.setRowSelectionInterval(row, row);
	}

	/**
	 * Selektuje posljednji red u tabeli.
	 */
	public void handleLast() {

		table.setRowSelectionInterval(table.getRowCount()-1, table.getRowCount()-1);
	}
}
