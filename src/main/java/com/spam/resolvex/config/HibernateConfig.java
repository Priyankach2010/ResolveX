
package com.spam.resolvex.config;

import java.util.Properties;

import javax.sql.DataSource;

import org.hibernate.SessionFactory;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.orm.hibernate5.HibernateTransactionManager;
import org.springframework.orm.hibernate5.LocalSessionFactoryBean;
import org.springframework.transaction.annotation.EnableTransactionManagement;

@Configuration
@EnableTransactionManagement
public class HibernateConfig {

    @Bean
    public LocalSessionFactoryBean sessionFactory(DataSource dataSource) {

        LocalSessionFactoryBean factory =
                new LocalSessionFactoryBean();

        factory.setDataSource(dataSource);

        // Register entity classes created by your friend
        factory.setPackagesToScan("com.spam.resolvex.entity");

        Properties properties = new Properties();

        properties.put("hibernate.dialect",
                "org.hibernate.dialect.MySQLDialect");

        properties.put("hibernate.show_sql", "true");

        properties.put("hibernate.format_sql", "true");

        // Database schema is managed through schema.sql
        properties.put("hibernate.hbm2ddl.auto", "validate");

        factory.setHibernateProperties(properties);

        return factory;
    }

    @Bean
    public HibernateTransactionManager transactionManager(SessionFactory sessionFactory) {

        HibernateTransactionManager transactionManager =
                new HibernateTransactionManager();

        transactionManager.setSessionFactory(sessionFactory);

        return transactionManager;
    }
}
