package com.spam.resolvex.validator;

import org.springframework.stereotype.Component;
import org.springframework.validation.Errors;
import org.springframework.validation.Validator;

import com.spam.resolvex.dto.RegistrationDTO;

@Component
public class RegistrationValidator implements Validator {

    @Override
    public boolean supports(Class<?> clazz) {
        return RegistrationDTO.class.equals(clazz);
    }

    @Override
    public void validate(Object target, Errors errors) {

        RegistrationDTO dto = (RegistrationDTO) target;

        if (dto.getPassword() != null &&
            dto.getConfirmPassword() != null &&
            !dto.getPassword().equals(dto.getConfirmPassword())) {

            errors.rejectValue(
                "confirmPassword",
                "password.mismatch",
                "Passwords do not match"
            );
        }
    }
}