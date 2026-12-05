#!/usr/bin/env bats
load common

@test "45.76.113.31 DNS-over-QUIC online" {
    openssl s_client -help 2>&1 | grep -q -- '-quic' || skip "openssl s_client without QUIC support (needs OpenSSL 3.5+)"
    run doq_lookup example.com
    assert_success
    assert_output -p "NOERROR"
}

@test "45.76.113.31 post-quantum key exchange DNS-over-QUIC" {
    openssl s_client -help 2>&1 | grep -q -- '-quic' || skip "openssl s_client without QUIC support (needs OpenSSL 3.5+)"
    run sh -c 'echo Q | openssl s_client -quic -alpn doq -connect 45.76.113.31:853 -groups X25519MLKEM768'
    assert_success
    assert_output -p "ALPN protocol: doq"
}
