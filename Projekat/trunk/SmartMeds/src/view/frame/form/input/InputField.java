package view.frame.form.input;
 
import java.awt.Component;
 
/**
* Interfejs koji definise osnovne metode za rad sa dinamicki generisanim poljima za unos.
* @author G1
*/
public interface InputField {
	Object getValue();
	void setValue(Object object);
	void setName(String name);
	void setForeground();
	/**
	 * Postavlja reference dugme za prikaz selektorskog dijaloga kod unosa polja koja predstavljaju strane kljuceve
	 * @param btn
	 */
	void setReferenceBtn(Component btn);
	void setEnabled(boolean enabled);
	void setFocused();
	/**
	 * Provjerava da li je kolona u bazi na koju se polje odnosi primarni kljuc
	 * @return true ako je kolona primarni kljuc, u suprotnom false.
	 */
	boolean isPrimary();
	/**
	 * Provjerava da li je kolona u bazi na koju se polje odnosi strani kljuc
	 * @return true ako je kolona strani kljuc, u suprotnom false.
	 */
	boolean isForeign();
	/**
	 * Metoda za provjeru da li je kolona u bazi na koju se polje odnosi nullable.
	 * @return true ako je kolona nullable, u suprotnom false.
	 */
	boolean isNullable();
	/**
	 * Metoda za provjeru da li je kolona u bazi na koju se polje odnosi autoincrement.
	 * @return true ako je kolona autoincrement, u suprotnom false.
	 */
	boolean isAutoIncrement();
	String getName();
}