package entity;

public class Doctor {

	private Long id;
	private String name;
	private Long userId;
	private Long departmentId;
	private String specialization;

	
	public Doctor(Long id, String name, Long userId, Long departmentId, String specialization) {
		super();
		this.id = id;
		this.name = name;
		this.userId = userId;
		this.departmentId = departmentId;
		this.specialization = specialization;
	}

	public Doctor(String name, Long userId, Long departmentId, String specialization) {
		super();
		this.name = name;
		this.userId = userId;
		this.departmentId = departmentId;
		this.specialization = specialization;
	}

	public Doctor() {
	}

	
	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public Long getId() {
		return id;
	}

	public void setId(Long id) {
		this.id = id;
	}

	public Long getUserId() {
		return userId;
	}

	public void setUserId(Long userId) {
		this.userId = userId;
	}

	public Long getDepartmentId() {
		return departmentId;
	}

	public void setDepartmentId(Long departmentId) {
		this.departmentId = departmentId;
	}

	public String getSpecialization() {
		return specialization;
	}

	public void setSpecialization(String specialization) {
		this.specialization = specialization;
	}
	
	
}
