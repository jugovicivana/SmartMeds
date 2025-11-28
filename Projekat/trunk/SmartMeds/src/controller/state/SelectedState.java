package controller.state;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import javax.swing.JOptionPane;

import dbManipulation.DbManipulation;
import model.table.GeneralTableModel;
import model.tree.TreeElement.Column;
import view.frame.MainView;
import view.frame.menubar.items.EditMenu;
import view.frame.toolbar.categories.ConfirmToolbar;
import view.frame.toolbar.categories.NavigationToolbar;
import view.frame.toolbar.categories.ReportToolbar;
import view.frame.toolbar.categories.StateToolbar;

/**
 * Stanje selekcije u aplikaciji.
 * Predstavlja stanje kada je selektovan red u tabeli.
 * @author G1
 */
public class SelectedState extends MainState {
	
	/**
	 * Konstruktor koji inicijalizuje instancu EditState sa zadatim kontekstom, te dodjeljuje dostupnost dugmadi u zavisnosti
	 * od pristupa korisnika
	 * 
	 * @param appContext kontekst glavnog okvira aplikacije
	 */

	public SelectedState(MainView appContext) {
		super(appContext);

		statusbar.setState("Selektovan red");
		statusbar.setCurrentRow(table.getSelectedRow(), table.getRowCount());
		
		EditMenu editMenu = menubar.getEditMenu();
		ConfirmToolbar confirmToolbar = toolbar.getConfirmToolbar();
		NavigationToolbar navToolbar = toolbar.getNavToolbar();
		StateToolbar stateToolbar = toolbar.getStateToolbar();
		ReportToolbar reportToolbar=toolbar.getReportToolbar();
		

		editMenu.getItemFirst().setEnabled(true);
		editMenu.getItemLast().setEnabled(true);
		editMenu.getItemPrev().setEnabled(true);
		editMenu.getItemNext().setEnabled(true);
		
		navToolbar.getBtnFirst().setEnabled(true);
		navToolbar.getBtnLast().setEnabled(true);
		navToolbar.getBtnNext().setEnabled(true);
		navToolbar.getBtnPrev().setEnabled(true);
		

		
		editMenu.getItemAccept().setEnabled(false);		
		confirmToolbar.getBtnAccept().setEnabled(false);

		editMenu.getItemReport().setEnabled(false);
		reportToolbar.getBtnReport().setEnabled(false);
		

		if(appContext.isFullAccess())
		{
			stateToolbar.getBtnDelete().setEnabled(true);
			stateToolbar.getBtnEdit().setEnabled(true);
			stateToolbar.getBtnNew().setEnabled(true);
			
			editMenu.getItemEdit().setEnabled(true);
			editMenu.getItemNew().setEnabled(true);	
			editMenu.getItemDelete().setEnabled(true);	
			
			
			editMenu.getItemCancel().setEnabled(true);
			
			confirmToolbar.getBtnCancel().setEnabled(true);
			if(appContext.getMainPanel().getTableName().contains("Evidencija")) {
				stateToolbar.getBtnDelete().setEnabled(false);
				stateToolbar.getBtnEdit().setEnabled(false);
				stateToolbar.getBtnNew().setEnabled(false);

				
				editMenu.getItemEdit().setEnabled(false);
				editMenu.getItemNew().setEnabled(false);	
				editMenu.getItemDelete().setEnabled(false);	
				
				editMenu.getItemCancel().setEnabled(false);
				confirmToolbar.getBtnCancel().setEnabled(false);

				return;
			}
			else{
				stateToolbar.getBtnDelete().setEnabled(true);
				stateToolbar.getBtnEdit().setEnabled(true);
				stateToolbar.getBtnNew().setEnabled(true);

				
				editMenu.getItemEdit().setEnabled(true);
				editMenu.getItemNew().setEnabled(true);	
				editMenu.getItemDelete().setEnabled(true);	
				
				editMenu.getItemCancel().setEnabled(true);
				confirmToolbar.getBtnCancel().setEnabled(true);

				if(appContext.getMainPanel().getTableName().contains("Prikaz podataka o poslovnom sistemu")) {
					stateToolbar.getBtnDelete().setEnabled(false);
					stateToolbar.getBtnNew().setEnabled(false);

					editMenu.getItemNew().setEnabled(false);	
					editMenu.getItemDelete().setEnabled(false);	
					
					
				}
				else if(appContext.getMainPanel().getTableName().contains("Stavka maloprodaje")) {
					stateToolbar.getBtnEdit().setEnabled(false);

					editMenu.getItemEdit().setEnabled(false);
					
					
				}
				else {
					stateToolbar.getBtnDelete().setEnabled(true);
					stateToolbar.getBtnNew().setEnabled(true);

					editMenu.getItemNew().setEnabled(true);	
					editMenu.getItemDelete().setEnabled(true);	
					
					
				}
				
			}

				int status=disableEdit();
				if(status==4) {
					editMenu.getItemEdit().setEnabled(true);
					stateToolbar.getBtnEdit().setEnabled(true);
					editMenu.getItemDelete().setEnabled(true);
					stateToolbar.getBtnDelete().setEnabled(true);
				}
				else if(status!=0){
					editMenu.getItemEdit().setEnabled(false);
					stateToolbar.getBtnEdit().setEnabled(false);
					editMenu.getItemDelete().setEnabled(false);
					stateToolbar.getBtnDelete().setEnabled(false);
				}
				
				
			
			
			}
		else {
			stateToolbar.getBtnDelete().setEnabled(false);
			stateToolbar.getBtnEdit().setEnabled(false);
			stateToolbar.getBtnNew().setEnabled(false);

			
			editMenu.getItemEdit().setEnabled(false);
			editMenu.getItemNew().setEnabled(false);	
			editMenu.getItemDelete().setEnabled(false);	
			
			editMenu.getItemCancel().setEnabled(false);
			confirmToolbar.getBtnCancel().setEnabled(false);
		}
		stateToolbar.getBtnEdit().setBackground(stateToolbar.getBackground());
		if(appContext.getMainPanel().getTableName().equals("Izvještaj"))
		{
			stateToolbar.getBtnDelete().setEnabled(false);
			stateToolbar.getBtnEdit().setEnabled(false);
			stateToolbar.getBtnNew().setEnabled(false);

			
			editMenu.getItemEdit().setEnabled(false);
			editMenu.getItemNew().setEnabled(false);	
			editMenu.getItemDelete().setEnabled(false);	
			
			editMenu.getItemCancel().setEnabled(true);
			confirmToolbar.getBtnCancel().setEnabled(true);
		}
		this.toolbar.getIdleButton().setEnabled(false);

	
	}

	@Override
	protected void handleSpecificSelection() {
			handleChange();			
			form.disableInputs();
			form.revalidate();
		statusbar.setCurrentRow(table.getSelectedRow(), table.getRowCount());
	}
	
	@Override
	public void handleCreate() {
		form.clearAll();
		form.enableInputs();
		table.getSelectionModel().clearSelection();
		form.disableAIInputs();
		form.disableForeignInputs();
		form.setVisible(true);

		form.disablePoPotrebiCreation();
		appContext.setAppState(new CreationState(appContext));
	}

	@Override
	protected void handleSpecificSubmit() {

	}
	
	@Override
	public void handleChange() {
		int row = table.getSelectedRow();
		int cols = table.getColumnCount();
		if(table.getRowCount()>0) {
		if(row >= 0) {
			List<Object> rowData = new ArrayList<>();
			for(int i=0; i<cols; i++) {
				rowData.add(table.getValueAt(row, i));
			}
			form.clearAll();
			form.fillInputs(rowData);
			form.enableInputs();
			form.disablePrimaryInputs();
			form.disableForeignInputs();
			form.disablePoPotrebi();
			form.setVisible(true);
			
			appContext.setAppState(new EditState(appContext));
			
		}}
	}
	
	public int disableEdit()
	{
		DbManipulation dbManip = DbManipulation.dbManipulations.get(0);
		
		if(appContext.getMainPanel().getTableName().contains("Stavka nabavke"))
		{
			int row = table.getSelectedRow();
			
			int col=3;
			int fieldValue=-1;
			if(row>=0)
			fieldValue=(int)table.getValueAt(row, col);
		
			String query="SELECT [Nabavka lijeka].[Identifikator statusa nabavke] FROM [Nabavka lijeka] WHERE [Nabavka lijeka].Identifikator="+fieldValue;
			PreparedStatement statement;
			try {
				statement = dbManip.getConnection().prepareStatement(query);
	
				ResultSet resultSet = statement.executeQuery();				
				
				while (resultSet.next()) {
				    int status = resultSet.getInt("Identifikator statusa nabavke"); 
				   return status;
				    	
				}
				
			} catch (SQLException e) {
				e.printStackTrace();
			}
		}
		else if(appContext.getMainPanel().getTableName().contains("Lijekovi u našoj poslovnici") || appContext.getMainPanel().getTableName().contains("Lijekovi u")) {
			int row = table.getSelectedRow();
			
			int col=8;
			String fieldValue="";
			
			if(row==-1)
				row=0;
			
			if(table.getValueAt(row,col)!=null)
				fieldValue=table.getValueAt(row, col).toString();
			if(fieldValue!="")
				return 1;
			else
				return 4;
			
		}
		else if(appContext.getMainPanel().getTableName().equals("Stavka maloprodaje")) {
			
			int row = table.getSelectedRow();
			
			if(row==-1)
				row=0;
			int col=2;
			int fieldValue=(int)table.getValueAt(row, col);
			
			String query="SELECT [Prodaja].[Identifikator metode placanja] FROM [Prodaja] WHERE [Prodaja].Identifikator="+fieldValue;
			PreparedStatement statement;
			try {
				statement = dbManip.getConnection().prepareStatement(query);
				ResultSet resultSet = statement.executeQuery();				
				
				while (resultSet.next()) {
				    int status = resultSet.getInt("Identifikator metode placanja"); 
				    if(status==1)
				    	return 4;
				    return 1;				    	
				}
				
			} catch (SQLException e) {
				e.printStackTrace();
			}
		}
	else if(appContext.getMainPanel().getTableName().equals("Stavka veleprodaje")) {						
			int row = table.getSelectedRow();			
			
			if(row==-1)
				row=0;
			int col=3;
			
			int fieldValue=(int)table.getValueAt(row, col);		
			String query="SELECT [Prodaja].[Identifikator metode placanja] FROM [Prodaja] WHERE [Prodaja].Identifikator="+fieldValue;
			PreparedStatement statement;
			try {
				statement = dbManip.getConnection().prepareStatement(query);
				ResultSet resultSet = statement.executeQuery();
				
				while (resultSet.next()) {
				    int status = resultSet.getInt("Identifikator metode placanja"); 
				    if(status==1)
				    	return 4;
				    return 1;				    	
				}				
			} catch (SQLException e) {
				e.printStackTrace();
			}
		}
		
		return 0;

	}
	
	@Override
	public void handleDelete() {
		GeneralTableModel tblModel = (GeneralTableModel) table.getModel();
		
		for(int i=1; i<tblModel.getColumnCount(); i++) {
			Column col = tblModel.getColumn(i);
			
			if(col.isPrimary()) {
				Object key = tblModel.getValueAt(table.getSelectedRow(), i);
				
				int result = JOptionPane.showConfirmDialog(appContext, "Da li zelite da obrisete selektovani red?", "Uklanjanje reda", JOptionPane.YES_NO_OPTION, JOptionPane.QUESTION_MESSAGE);

				if(result == 0) {
					boolean success = tblModel.deleteRowById(key);
					if(success) {
						form.clearAll();
						tblModel.getAllData();
						JOptionPane.showMessageDialog(appContext, "Red uspjesno obrisan");
						
						try {
							if(table.getRowCount()>0)
							table.setRowSelectionInterval(0, 0);
							else
								appContext.setAppState(new ActiveState(appContext, appContext.getMainPanel().getTableName()));
						} catch (Exception e) {
							
						}
						table.revalidate();
					}
					else {
						JOptionPane.showMessageDialog(appContext, "Brisanje neuspjesno.");

					}
				}
				break;
			}
		}
	}
	
	@Override
	public void handleCancel() {
		form.clearAll();
		appContext.getMainTable().getSelectionModel().clearSelection();
		form.setVisible(false);
		
		appContext.setAppState(new ActiveState(appContext, appContext.getMainPanel().getTableName()));
	}

	@Override
	public void handleNext() {
		int row = table.getSelectedRow();
		row++;
		if(row >= table.getRowCount()) {
			row = 0;
		}
		table.setRowSelectionInterval(row, row);
	}

	@Override
	public void handleFirst() {
		table.setRowSelectionInterval(0, 0);
		
	}

	@Override
	public void handlePrev() {

		int row = table.getSelectedRow();
		row--;
		if(row < 0) {
			row = table.getRowCount()-1;
		}
		table.setRowSelectionInterval(row, row);
	}

	@Override
	public void handleLast() {

		table.setRowSelectionInterval(table.getRowCount()-1, table.getRowCount()-1);
	}

}
