package listeners;

import java.awt.event.ActionEvent;
import java.awt.event.ActionListener;
import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.SQLException;

import javax.swing.JFrame;

import com.microsoft.sqlserver.jdbc.SQLServerResultSet;

import dbManipulation.DbManipulation;
import model.LoginModel;
import model.tree.TreeElement.Column;
import net.sf.jasperreports.engine.JRException;
import net.sf.jasperreports.engine.JasperCompileManager;
import net.sf.jasperreports.engine.JasperExportManager;
import net.sf.jasperreports.engine.JasperFillManager;
import net.sf.jasperreports.engine.JasperPrint;
import net.sf.jasperreports.engine.JasperReport;
import net.sf.jasperreports.view.JasperViewer;
import reports.CustomDynamicReport;


/**
 * Klasa za rukovanje dogadjajima u podmeniju Report
 * @author G1
 */
public class MenuReportActionListener implements ActionListener {

	DbManipulation dbManipulation = DbManipulation.createConnection();
	Connection connection = dbManipulation.getConnection();
	String reportPath=null;
	JasperReport jasperReport;
	JasperPrint jasperPrint;

	/**
	 *Metoda na osnovu actionCommand stringa upravlja dogadjajem klika na opciju u meniju.
	 */
	@Override
	public void actionPerformed(ActionEvent e) {

		String procedure="{call udsp_CreateIzvjestaj(?,?,?,?,?,?)}";
		CallableStatement callableStatement=null;
		try {
			callableStatement =DbManipulation.dbManipulations.get(0).getConnection().prepareCall(procedure);
		} catch (SQLException e2) {
			// TODO Auto-generated catch block
			e2.printStackTrace();
		};
		switch(e.getActionCommand()) {
		case "report-prodaje":
			new CustomDynamicReport("{call udsp_IzvjestajProdaja()}");
			break;
		case "report-nabavke":
			new CustomDynamicReport("{call udsp_IzvjestajNabavka()}");
			break;
		case "report-zaposleni":
			new CustomDynamicReport("{call udsp_IzvjestajZaposleni()}");
			break;
		case "static-report-lp":
			reportPath = "reports/SmartMedsIvana.jrxml";
			try {
				jasperReport = JasperCompileManager.compileReport(reportPath);
				jasperPrint = JasperFillManager.fillReport(jasperReport, null,connection);
				JasperViewer viewer = new JasperViewer(jasperPrint, false);


				viewer.setDefaultCloseOperation(JFrame.DISPOSE_ON_CLOSE);
				

				viewer.setVisible(true);
				JasperExportManager.exportReportToPdfFile(jasperPrint,"generatedreports/LijekoviUPoslovnicama.pdf");
				
			} catch (JRException e1) {
				e1.printStackTrace();
			}						
			break;
		case "static-report-lc":
			reportPath = "reports/SmartMedsLena.jrxml";
			try {
				jasperReport = JasperCompileManager.compileReport(reportPath);
				jasperPrint = JasperFillManager.fillReport(jasperReport, null,connection);
				JasperViewer viewer = new JasperViewer(jasperPrint, false);

				viewer.setDefaultCloseOperation(JFrame.DISPOSE_ON_CLOSE);
				
				viewer.setVisible(true);
				JasperExportManager.exportReportToPdfFile(jasperPrint,"generatedreports/LijekoviUCentralnomSkladistu.pdf");
			} catch (JRException e1) {
				e1.printStackTrace();
			} 
			break;
		case "static-report-mp":
			reportPath = "reports/SmartMedsMjesecnaProdaja.jrxml";
			try {
				jasperReport = JasperCompileManager.compileReport(reportPath);
				jasperPrint = JasperFillManager.fillReport(jasperReport, null,connection);
				JasperViewer viewer = new JasperViewer(jasperPrint, false);
				viewer.setDefaultCloseOperation(JFrame.DISPOSE_ON_CLOSE);
				callableStatement.setObject(1,  3);
				callableStatement.setObject(2,  "BIH");
				callableStatement.setObject(3,  4);
				callableStatement.setObject(4,  "Mjesecna prodaja");
				callableStatement.setObject(5,  "Prodaja u tekućem mjesecu.");
				callableStatement.setObject(6,  LoginModel.userId);
				
				callableStatement.execute();

				viewer.setVisible(true);
				JasperExportManager.exportReportToPdfFile(jasperPrint,"generatedreports/MjesecnaProdaja.pdf");
			} catch (JRException e1) {
				e1.printStackTrace();
			} catch (SQLException e1) {
				// TODO Auto-generated catch block
				e1.printStackTrace();
			} 
			break;
		case "static-report-gp":
			reportPath = "reports/SmartMedsGodisnjaProdaja.jrxml";
			try {
				jasperReport = JasperCompileManager.compileReport(reportPath);
				jasperPrint = JasperFillManager.fillReport(jasperReport, null,connection);
				JasperViewer viewer = new JasperViewer(jasperPrint, false);


				viewer.setDefaultCloseOperation(JFrame.DISPOSE_ON_CLOSE);
				

				viewer.setVisible(true);
				JasperExportManager.exportReportToPdfFile(jasperPrint,"generatedreports/GodisnjaProdaja.pdf");
				callableStatement.setObject(1,  2);
				callableStatement.setObject(2,  "BIH");
				callableStatement.setObject(3,  4);
				callableStatement.setObject(4,  "Godisnja prodaja");
				callableStatement.setObject(5,  "Prodaja u tekućoj godini.");
				callableStatement.setObject(6,  LoginModel.userId);
				
				callableStatement.execute();
							
				
			} catch (JRException e1) {
				e1.printStackTrace();
			} catch (SQLException e1) {
				// TODO Auto-generated catch block
				e1.printStackTrace();
			} 
			break;
		case "static-report-oj":
			reportPath = "reports/SmartMedsTamara.jrxml";
			try {
				jasperReport = JasperCompileManager.compileReport(reportPath);
				jasperPrint = JasperFillManager.fillReport(jasperReport, null, connection);
				

				JasperViewer viewer = new JasperViewer(jasperPrint, false);
				
				viewer.setDefaultCloseOperation(JFrame.DISPOSE_ON_CLOSE);
				
				viewer.setVisible(true);

				JasperExportManager.exportReportToPdfFile(jasperPrint, "generatedreports/OrganizacioneJedinice.pdf");
			} catch (JRException e1) {
				e1.printStackTrace();
			}

			break;
		case "static-report-kn":
			reportPath = "reports/SmartMedsAdin.jrxml";
			
			try {
				jasperReport = JasperCompileManager.compileReport(reportPath);
				jasperPrint = JasperFillManager.fillReport(jasperReport, null, connection);
				
				JasperViewer viewer = new JasperViewer(jasperPrint, false);
				
				viewer.setDefaultCloseOperation(JFrame.DISPOSE_ON_CLOSE);
				
		
				viewer.setVisible(true);


				JasperExportManager.exportReportToPdfFile(jasperPrint,"generatedreports/KorisnickiNalozi.pdf");
			} catch (JRException e1) {
				e1.printStackTrace();
			}
			
			break;
		case "static-report-l":
			reportPath = "reports/SmartMedsAndreja.jrxml";
			
			try {
				jasperReport = JasperCompileManager.compileReport(reportPath);
				jasperPrint = JasperFillManager.fillReport(jasperReport, null, connection);
				
				JasperViewer viewer = new JasperViewer(jasperPrint, false);
				
				viewer.setDefaultCloseOperation(JFrame.DISPOSE_ON_CLOSE);
				
				viewer.setVisible(true);
				JasperExportManager.exportReportToPdfFile(jasperPrint,"generatedreports/Lijekovi.pdf");
			} catch (JRException e1) {
				e1.printStackTrace();
			}
			break;
		case "static-report-ps":
			reportPath = "reports/SmartMedsMilan.jrxml";
			
			try {
				jasperReport = JasperCompileManager.compileReport(reportPath);
				jasperPrint = JasperFillManager.fillReport(jasperReport, null, connection);
				
				JasperViewer viewer = new JasperViewer(jasperPrint, false);
				
				viewer.setDefaultCloseOperation(JFrame.DISPOSE_ON_CLOSE);
				
				viewer.setVisible(true);
				JasperExportManager.exportReportToPdfFile(jasperPrint,"generatedreports/PoslovniSaradnici.pdf");
			} catch (JRException e1) {
				e1.printStackTrace();
			}
			break;
		}
		
	}
	

}
