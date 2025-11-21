package com.expense.model;

import java.sql.Date;

public class Expense {
	
	 private int id;
	 private int userId;
	 private String title;
	 private String category;
     private double amount;
	 private Date expDate;
	 private String note;
	 
	 public int getId() {
		 return id;
	 }
	 public void setId(int id) {
		 this.id = id;
	 }
	 public int getUserId() {
		 return userId;
	 }
	 public void setUserId(int userId) {
		 this.userId = userId;
	 }
	 public String getTitle() {
		 return title;
	 }
	 public void setTitle(String title) {
		 this.title = title;
	 }
	 public String getCategory() {
		 return category;
	 }
	 public void setCategory(String category) {
		 this.category = category;
	 }
	 public double getAmount() {
		 return amount;
	 }
	 public void setAmount(double amount) {
		 this.amount = amount;
	 }
	 public Date getExpDate() {
		 return expDate;
	 }
	 public void setExpDate(Date expDate) {
		 this.expDate = expDate;
	 }
	 public String getNote() {
		 return note;
	 }
	 public void setNote(String note) {
		 this.note = note;
	 }

}
