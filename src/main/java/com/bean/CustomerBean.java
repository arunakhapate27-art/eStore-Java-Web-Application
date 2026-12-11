package com.bean;

import java.io.Serializable;

public class CustomerBean implements Serializable
{
    private String cuname;
    private String cpword;
    private String cfname;
    private String clname;
    private String caddr;
    private String cmail;
    private String cphone;
    
    public CustomerBean()
    {
    	
    }

	public String getCuname() {
		return cuname;
	}

	public void setCuname(String cuname) {
		this.cuname = cuname;
	}

	public String getCpword() {
		return cpword;
	}

	public void setCpword(String cpword) {
		this.cpword = cpword;
	}

	public String getCfname() {
		return cfname;
	}

	public void setCfname(String cfname) {
		this.cfname = cfname;
	}

	public String getClname() {
		return clname;
	}

	public void setClname(String clname) {
		this.clname = clname;
	}

	public String getCaddr() {
		return caddr;
	}

	public void setCaddr(String caddr) {
		this.caddr = caddr;
	}

	public String getCmail() {
		return cmail;
	}

	public void setCmail(String cmail) {
		this.cmail = cmail;
	}

	public String getCphone() {
		return cphone;
	}

	public void setCphone(String cphone) {
		this.cphone = cphone;
	}
    
    
}
