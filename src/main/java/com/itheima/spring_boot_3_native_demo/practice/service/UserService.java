package com.itheima.spring_boot_3_native_demo.practice.service;



import com.itheima.spring_boot_3_native_demo.practice.entity.User;

import java.util.List;

public interface UserService {
    List<com.itheima.spring_boot_3_native_demo.practice.entity.UserDetails> getUserDetails();

    List<User> getUsers();
}
