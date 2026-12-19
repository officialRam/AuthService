package org.example.service;

import org.example.Repository.RefreshTokenRepository;
import org.example.Repository.UserRepository;
import org.example.entities.RefreshToken;
import org.example.entities.UserInfo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.time.Instant;
import java.util.Optional;
import java.util.UUID;

@Service
public class RefreshTokenService {
    @Autowired
    UserRepository userRepository;

    @Autowired
    RefreshTokenRepository refreshTokenRepository;


    public RefreshToken createRefreshToken(String username){
        UserInfo userInfoExtracted=userRepository.findByUsername(username);
        RefreshToken refreshToken=RefreshToken.builder().userInfo(userInfoExtracted).token(UUID.randomUUID().toString()).expiryDate(Instant.now().plusMillis(60000)).build();
        return refreshTokenRepository.save(refreshToken);
    }

    public RefreshToken verifyExpiration(RefreshToken token){
        if(token.getExpiryDate().compareTo(Instant.now())<0){
            refreshTokenRepository.delete(token);
            throw new RuntimeException(token.getToken()+"Refresh token is expired. Please make a new login");
        }
        return token;
    }

    public Optional<RefreshToken> findByToken(String token){
        return refreshTokenRepository.findByToken(token);
    }
}
