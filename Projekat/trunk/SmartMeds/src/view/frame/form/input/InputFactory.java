package view.frame.form.input;
 
import java.text.NumberFormat;
import java.text.SimpleDateFormat;
 
import javax.swing.JFormattedTextField;
import javax.swing.text.DefaultFormatter;
import javax.swing.text.InternationalFormatter;
import model.tree.TreeElement.Column;
 
/**
* Klasa pruza realizaciju dinamickog kreiranja input polja na osnvu tipova podataka u tabeli.
* @author G1
* 
*/
public class InputFactory {
 
	/**
	 * Na osnovu proslijedjene kolone kreira odgovarajuci inputField
	 * 
	 * @param column kolona za koju se kreira input
	 * @return odgovarajuci InputField (Text, Boolean ili Povezano polje)
	 */
	public static InputField createInput(Column column, String name, String imeKolone) {
		InputField input;
		
		String label="";
		if(!imeKolone.equals("Poslovni saradnik*"))
			label= imeKolone + ((column.isNullable())? "":"*");
		else
			label=imeKolone;
		
		
		switch(column.getType()) {
		case "java.lang.String":{
			DefaultFormatter formatter = new DefaultFormatter();
	        formatter.setOverwriteMode(false);
			input = new TextField(label, new CustomTextField(column.getSize(), formatter), column);
			break;
		}
		case "java.math.BigDecimal": 
		case "java.lang.Double": {
			NumberFormat numFormat = NumberFormat.getInstance();
			numFormat.setMaximumIntegerDigits(column.getSize());
			numFormat.setMaximumFractionDigits(column.getScale());
 
			JFormattedTextField formattedField = new JFormattedTextField(createFormatter(numFormat));
			input = new TextField(label, formattedField, column);
			break;
		}
		case "java.lang.Short":
		case "java.lang.Integer":
		case "java.lang.Long":{
			NumberFormat numFormat = NumberFormat.getInstance();
			numFormat.setMaximumIntegerDigits(column.getSize());
			numFormat.setMaximumFractionDigits(0);
			numFormat.setParseIntegerOnly(true);
			input = new TextField(label, new JFormattedTextField(createFormatter(numFormat)), column);
			break;
		}
		case "java.lang.Boolean" : {
			input = new BooleanInput(column);
			break;
		}
		case "java.sql.Timestamp": {
			SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd");
			input = new TextField(label, new JFormattedTextField(dateFormat), column);
			break;
		}
		default:
			throw new IllegalArgumentException("Nepoznati tip: " + column.getType() + " !");
		}
		if(column.getRefTable() != null) {	
			input = new LinkedField(input, column.getRefTable(), column.getRefColumn(), name, column);

		}
		return input;
		}
 
	/**
	 * Kreira i vraća DefaultFormatter sa prilagođenim formatiranjem brojeva. 
	 * Ova metoda koristi InternationalFormatter za konverziju stringova u brojeve i obrnuto.

	 * @param format NumberFormat koji se koristi za formatiranje brojeva.
	 * @return DefaultFormatter koji koristi proslijeđeni NumberFormat i 
	 *         podržava prilagođeno ponašanje za prazne stringove.
	 */
	private static DefaultFormatter createFormatter(NumberFormat format) {
		InternationalFormatter formatter = new InternationalFormatter(format) {
 
			private static final long serialVersionUID = 1L;
 
			@Override
            public Object stringToValue(String text) throws java.text.ParseException {
                if (text.trim().isEmpty()) {
                    return null;
                }
                return super.stringToValue(text);
            }
		};
		formatter.setOverwriteMode(false);
		return formatter;
	};
}