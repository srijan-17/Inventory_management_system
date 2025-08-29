package com.IMS.InventoryManagementSystem.service;

import com.IMS.InventoryManagementSystem.dto.LoginRequest;
import com.IMS.InventoryManagementSystem.dto.RegisterRequest;
import com.IMS.InventoryManagementSystem.dto.Response;
import com.IMS.InventoryManagementSystem.dto.UserDTO;
import com.IMS.InventoryManagementSystem.entity.User;

public interface UserService {
    Response registerUser(RegisterRequest registerRequest);
    Response loginUser(LoginRequest loginRequest);
    Response getAllUsers();
    User getCurrentLoggedInUser();
    Response updateUser(Long id, UserDTO userDTO);
    Response deleteUser(Long id);
    Response getUserTransactions(Long id);
}
