
package com.spam.resolvex.listener;

import com.mysql.cj.jdbc.AbandonedConnectionCleanupThread;

import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;
import jakarta.servlet.annotation.WebListener;

import java.sql.Driver;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.Enumeration;

@WebListener
public class MySQLCleanupListener
        implements ServletContextListener {

    @Override
    public void contextDestroyed(ServletContextEvent event) {

        // Stop MySQL background cleanup thread
        try {
            AbandonedConnectionCleanupThread.checkedShutdown();
        } catch (Exception e) {
            e.printStackTrace();
        }

        // Deregister JDBC drivers loaded by this application
        ClassLoader classLoader =
                getClass().getClassLoader();

        Enumeration<Driver> drivers =
                DriverManager.getDrivers();

        while (drivers.hasMoreElements()) {

            Driver driver = drivers.nextElement();

            if (driver.getClass().getClassLoader()
                    == classLoader) {

                try {
                    DriverManager.deregisterDriver(driver);
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        }
    }
}
