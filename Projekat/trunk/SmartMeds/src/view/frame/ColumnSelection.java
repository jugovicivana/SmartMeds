package view.frame;

import java.awt.Dimension;
import java.awt.FlowLayout;
import java.sql.ResultSetMetaData;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import javax.swing.JButton;
import javax.swing.JCheckBox;
import javax.swing.JDialog;

/**
 * JDialog za izbor kolona za prikaz prilikom kreiranja naprednih dinamickih izvjestaja.
 * @author G1
 */
public class ColumnSelection extends JDialog{

	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	private List<JCheckBox> list = null;
	private JButton btnOk;
	private JButton btnCancel;
	
	/**
	 * Konstruktor klase ColumnSelection omogućava korisniku da izabere koje kolone iz tabele želi da prikaže.
	 *
	 * @param rsmd      Metapodaci koji sadrže informacije o kolonama tabele (ResultSetMetaData).
	 * @param boolList  Lista koja se koristi za cuvanje informacija o tome koje kolone su izabrane za prikaz (true za izabrano, false za neizabrano).
	 */
	public ColumnSelection(ResultSetMetaData rsmd, List<Boolean> boolList) {

		setTitle("Izbor kolona za prikaz");
		setSize(new Dimension(1000, 500));
		setLayout(new FlowLayout());
		list = new ArrayList<JCheckBox>();
		try {
			for(int i=1; i<=rsmd.getColumnCount(); i++) {
				list.add(new JCheckBox(rsmd.getColumnName(i), true));
			}
		} catch (SQLException e) {

			e.printStackTrace();
		}
		
		for (JCheckBox jCheckBox : list) {
			add(jCheckBox);
		}
		btnOk = new JButton("OK");
		btnCancel = new JButton("Cancel");

		btnOk.addActionListener(e->{
			for(int i=0; i<list.size(); i++) {
				boolList.add(list.get(i).isSelected());
			}
			dispose();
		});
		
		btnCancel.addActionListener(e->{dispose();});
		add(btnOk);
		add(btnCancel);

		setModal(true);
		pack();
		setLocationRelativeTo(null);
		setVisible(true);
	}
	
}
