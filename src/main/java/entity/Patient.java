package entity;

import java.sql.Date;
import java.time.LocalDate;

public class Patient {

	private Long id;
	private Long userId;
    private String name;
    private String gender;
    private Integer age;
    private String address;
    private String phone;
    private String email;
    private LocalDate registrationDate = LocalDate.now();	
    private String bloodGroup;
    private LocalDate dob;
    
    
	public Patient(Long id,Long userId, String name, String gender, Integer age, String address, String phone, String email,
			LocalDate registrationDate, String bloodGroup, LocalDate dob) {
		super();
		this.id = id;
		this.userId = userId;
		this.name = name;
		this.gender = gender;
		this.age = age;
		this.address = address;
		this.phone = phone;
		this.email = email;
		this.registrationDate = registrationDate;
		this.bloodGroup = bloodGroup;
		this.dob = dob;
	}

	public Patient(String name, String gender, Integer age, String address, String phone, String email,
			LocalDate registrationDate, String bloodGroup, LocalDate dob) {
		super();
		this.name = name;
		this.gender = gender;
		this.age = age;
		this.address = address;
		this.phone = phone;
		this.email = email;
		this.registrationDate = registrationDate;
		this.bloodGroup = bloodGroup;
		this.dob = dob;
	}

	public Patient() {
		
	}

	public Long getId() {
		return id;
	}

	public void setId(Long id) {
		this.id = id;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public String getGender() {
		return gender;
	}

	public void setGender(String gender) {
		this.gender = gender;
	}

	public Integer getAge() {
		return age;
	}

	public void setAge(Integer age) {
		this.age = age;
	}

	public String getAddress() {
		return address;
	}

	public void setAddress(String address) {
		this.address = address;
	}

	public String getPhone() {
		return phone;
	}

	public void setPhone(String phone) {
		this.phone = phone;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public LocalDate getRegistrationDate() {
		return registrationDate;
	}

	public void setRegistrationDate(LocalDate registrationDate) {
		this.registrationDate = registrationDate;
	}

	public String getBloodGroup() {
		return bloodGroup;
	}

	public void setBloodGroup(String bloodGroup) {
		this.bloodGroup = bloodGroup;
	}

	public LocalDate getDob() {
		return dob;
	}

	public void setDob(LocalDate dob) {
		this.dob = dob;
	}
	
	public String getFormattedRegistrationDate() {
	    if (registrationDate != null) {
	        return registrationDate.toString();
	    }
	    return "";
	}

	public Long getUserId() {
		return userId;
	}

	public void setUserId(Long userId) {
		this.userId = userId;
	}
   
	
}
