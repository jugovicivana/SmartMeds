package reports;

import java.awt.Color;
//import java.awt.Font;
import java.sql.CallableStatement;
import java.sql.ResultSet;
import java.sql.ResultSetMetaData;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import ar.com.fdvs.dj.domain.AutoText;


import ar.com.fdvs.dj.core.DynamicJasperHelper;
import ar.com.fdvs.dj.core.layout.ClassicLayoutManager;
import ar.com.fdvs.dj.domain.DynamicReport;
import ar.com.fdvs.dj.domain.ImageBanner.Alignment;
import ar.com.fdvs.dj.domain.builders.ColumnBuilderException;
import ar.com.fdvs.dj.domain.builders.DynamicReportBuilder;
import ar.com.fdvs.dj.domain.builders.FastReportBuilder;
import ar.com.fdvs.dj.domain.builders.StyleBuilder;
import ar.com.fdvs.dj.domain.constants.Border;
import ar.com.fdvs.dj.domain.constants.Font;
import dbManipulation.DbManipulation;
import model.StoredProcedures;
import model.table.CustomTableModel;
import model.table.GeneralTableModel;
import net.sf.jasperreports.engine.JRDataSource;
import net.sf.jasperreports.engine.JRException;
import net.sf.jasperreports.engine.JRResultSetDataSource;
import net.sf.jasperreports.engine.JasperPrint;
import net.sf.jasperreports.view.JasperViewer;
import view.frame.ColumnSelection;
import view.frame.MainView;


/**
 * Klasa za kreiranje dinamickih JasperReporta.
 * @author G1
 */
public class CustomDynamicReport {
	private MainView mainFrame;
	
	
	/**
	 * Konstruktor koji za proslijedjeni okvir aplikacije generise dinamicki izvjestaj za trenutno otvorenu tabelu.
	 * 
	 * @param mainFrame Glavni okvir aplikacije
	 */
	public CustomDynamicReport(MainView mainFrame) {

		this.mainFrame = mainFrame;
		
		GeneralTableModel tableModel = (GeneralTableModel) this.mainFrame.getMainTable().getModel();
		
		if(tableModel instanceof CustomTableModel) {
			CustomTableModel customTableModel = (CustomTableModel) tableModel;
			StoredProcedures procUtil = new StoredProcedures(customTableModel.getTable());
			ResultSet resultSet = procUtil.read();
			List<Boolean> showCols = new ArrayList<>();
			
			ResultSetMetaData rsmd;
			try {
				rsmd = resultSet.getMetaData();
				new ColumnSelection(rsmd, showCols);
			
			
			
			FastReportBuilder drb = new FastReportBuilder();
			try {
				if(!showCols.isEmpty()) {

				for(int i=1; i<=rsmd.getColumnCount(); i++) {
					if(showCols.get(i-1)) 
						drb.addColumn(rsmd.getColumnName(i), rsmd.getColumnName(i), String.class.getName(), 30);
				}
				StyleBuilder headerStyle = new StyleBuilder(false)
				    .setBackgroundColor(new Color(255, 255, 255)) 
				    .setFont(new Font(12, "Verdana", false)) 
				    .setBorderBottom(Border.THIN()); 

				DynamicReportBuilder drpb = drb
				    .setTitle(customTableModel.getTable().getName())
				    .setOddRowBackgroundStyle(new StyleBuilder(false)
				        .setBackgroundColor(new Color(136, 214, 108))
				        .build())
				    .setTitleStyle(new StyleBuilder(false)
				        .setFont(new Font(24, "Verdana", true))
				        .build())
				    .setPrintBackgroundOnOddRows(true)
				    .setUseFullPageWidth(true)
				    .addFirstPageImageBanner("reportimages/logo.png", 100, 100, Alignment.Right)
				    .setHeaderVariablesHeight(30)
				    .addAutoText("Datum i vrijeme: " + new java.text.SimpleDateFormat("dd.MM.yyyy. HH:mm:ss")
				            .format(new java.util.Date()), AutoText.POSITION_HEADER, AutoText.ALIGNMENT_LEFT, 200, 
				        new StyleBuilder(true)
				            .build())
				    .setFooterVariablesHeight(30)
				    .addAutoText(
				            AutoText.AUTOTEXT_PAGE_X_SLASH_Y,
				            AutoText.POSITION_FOOTER, AutoText.ALIGNMENT_RIGHT, 30, 20
				        );
				
				DynamicReport dynamicReport = drpb.build();
				
				JRDataSource jrDataSource = new JRResultSetDataSource(resultSet);

				JasperPrint jasperPrint = DynamicJasperHelper.generateJasperPrint(dynamicReport, new ClassicLayoutManager(), jrDataSource);
				JasperViewer viewer = new JasperViewer(jasperPrint, false);
				viewer.setVisible(true);
				}

			} catch (ColumnBuilderException | ClassNotFoundException e1) {

				e1.printStackTrace();
			} catch (JRException e1) {

				e1.printStackTrace();
			}
			} catch (SQLException e) {
				e.printStackTrace();
			}
		}
	}
	
	
	/**
	 * Konstruktor za kreiranje slozenih dinamickih izvjestaja gdje korisnik ima izbor kolona za prikaz.
	 * 
	 * @param storedProcedure stored procedura za pribavljanje podataka za izvjestaj u formatu {call IME_PROCEDURE()}
	 */
	public CustomDynamicReport(String storedProcedure) {
		try {
			CallableStatement callableStatement = DbManipulation.dbManipulations.get(0).getConnection().prepareCall(storedProcedure);
			
			ResultSet resultSet = callableStatement.executeQuery();
			ResultSetMetaData rsmd = resultSet.getMetaData();
			List<Boolean> showCols = new ArrayList<>();
			
			new ColumnSelection(rsmd, showCols);
			
			FastReportBuilder drb = new FastReportBuilder();
			try {
				
				if(!showCols.isEmpty()) {
				for(int i=1; i<=rsmd.getColumnCount(); i++) {
					if(showCols.get(i-1)) 
						drb.addColumn(rsmd.getColumnName(i), rsmd.getColumnName(i), String.class.getName(), 30);
				}
				
				DynamicReportBuilder drpb = drb
						.setTitle("Napredni izvještaj")
						.setOddRowBackgroundStyle(new StyleBuilder(false).setBackgroundColor(new Color(136,214,108)).build())
						.setTitleStyle(new StyleBuilder(false).setFont(new ar.com.fdvs.dj.domain.constants.Font(22, "Verdana", true)).build())
						.setPrintBackgroundOnOddRows(true)
						.setUseFullPageWidth(true)
						.addFirstPageImageBanner("reportimages/logo.png", 100, 100, Alignment.Right)
						.setHeaderVariablesHeight(20)
					    .addAutoText("Datum i vrijeme: " + new java.text.SimpleDateFormat("dd.MM.yyyy. HH:mm")
					    		.format(new java.util.Date()), AutoText.POSITION_HEADER, AutoText.ALIGMENT_LEFT, 200, new StyleBuilder(true).build()) 
						.setFooterVariablesHeight(30)
						.addAutoText(
					            AutoText.AUTOTEXT_PAGE_X_SLASH_Y,
					            AutoText.POSITION_FOOTER, AutoText.ALIGNMENT_RIGHT, 30, 20
					        );
				
				DynamicReport dynamicReport = drpb.build();
				JRDataSource jrDataSource = new JRResultSetDataSource(resultSet);
				
				JasperPrint jasperPrint = DynamicJasperHelper.generateJasperPrint(dynamicReport, new ClassicLayoutManager(), jrDataSource);
				JasperViewer viewer = new JasperViewer(jasperPrint, false);
				viewer.setVisible(true);
				}
			} catch (ColumnBuilderException | ClassNotFoundException e1) {

				e1.printStackTrace();
			} catch (JRException e1) {

				e1.printStackTrace();
			}
		} catch (SQLException e) {

			e.printStackTrace();
		}
		
		
	}
}
