package org.example.controller;

import org.example.entities.RefreshToken;
import org.example.entities.UserInfo;
import org.example.model.UserInfoDto;
import org.example.request.AuthRequestDTO;
import org.example.request.RequestTokenDTO;
import org.example.response.JwtResponseDTO;
import org.example.service.JwtService;
import org.example.service.RefreshTokenService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.BadCredentialsException;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;

import java.util.Optional;

@Controller
public class TokenController {
    @Autowired
    private AuthenticationManager authenticationManager;

    @Autowired
    private RefreshTokenService refreshTokenService;
    @Autowired
    private JwtService jwtService;

    @PostMapping("auth/v1/login")
    public ResponseEntity AuthenticatedAndGetToken(@RequestBody AuthRequestDTO authRequestDTO) {
        try {
            System.out.println("1. Controller triggered");

            System.out.println("2. Before authentication");

            Authentication authentication =
                    authenticationManager.authenticate(
                            new UsernamePasswordAuthenticationToken(
                                    authRequestDTO.getUsername(),
                                    authRequestDTO.getPassword()
                            )
                    );

            System.out.println("3. After authentication");
            if (authentication.isAuthenticated()) {
                RefreshToken refreshToken = refreshTokenService.createRefreshToken(authRequestDTO.getUsername());
                return new ResponseEntity<>(JwtResponseDTO.builder().accessToken(jwtService.generateToken(authRequestDTO.getUsername())).token(refreshToken.getToken()).build(), HttpStatus.OK);
            } else {
                return new ResponseEntity<>("Exception in User Service", HttpStatus.INTERNAL_SERVER_ERROR);
            }

        } catch (BadCredentialsException ex) {
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED)
                    .body("Invalid username or password");
        }
    }
    @PostMapping("auth/v1/refreshToken")
    public JwtResponseDTO refreshToken(@RequestBody RequestTokenDTO requestTokenDTO){
        RefreshToken refreshToken=refreshTokenService.findByToken(requestTokenDTO.getToken()).orElseThrow(()->new RuntimeException("Refresh token not found"));
        RefreshToken verifiedToken=refreshTokenService.verifyExpiration(refreshToken);
        UserInfo user=verifiedToken.getUserInfo();
        String jwtToken=jwtService.generateToken(user.getUsername());
        return JwtResponseDTO.builder().accessToken(jwtToken).token(verifiedToken.getToken()).build();



    }
}
