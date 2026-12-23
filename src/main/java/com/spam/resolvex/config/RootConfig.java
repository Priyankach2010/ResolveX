
package com.spam.resolvex.config;

import org.springframework.context.annotation.ComponentScan;
import org.springframework.context.annotation.Configuration;
import org.springframework.context.annotation.Import;

@Configuration
@ComponentScan(basePackages = {
    "com.spam.resolvex.service",
    "com.spam.resolvex.dao",
    "com.spam.resolvex.security"
})
@Import({
    DatabaseConfig.class,
    JpaConfig.class,
    PasswordConfig.class
})
public class RootConfig {

}
