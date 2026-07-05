package edu.spps.model;

import lombok.Getter;
import lombok.Setter;

@Setter
@Getter
public class AdminModel {
	private int id;
	private String Admin_name;
	private String email;
	private String password;
	private String contact;
	private int role_id;

}
