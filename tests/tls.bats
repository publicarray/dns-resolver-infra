#!/usr/bin/env bats
load common

openssl_client() {
    echo "Q" | openssl s_client -connect $@
}

@test "45.76.113.31 TLS 1.3 support DNS-over-TLS" {
    run openssl_client 45.76.113.31:853
    assert_output -p "TLSv1.3"
}

@test "45.76.113.31 TLS 1.3 support DNS-over-HTTPS" {
    run openssl_client 45.76.113.31:443
    assert_output -p "TLSv1.3"
}

@test "45.76.113.31 TLS 1.0 rejected DNS-over-TLS" {
    run openssl_client 45.76.113.31:853 -tls1
    assert_failure
}

@test "45.76.113.31 TLS 1.1 rejected DNS-over-TLS" {
    run openssl_client 45.76.113.31:853 -tls1_1
    assert_failure
}

@test "45.76.113.31 TLS 1.0 rejected DNS-over-HTTPS" {
    run openssl_client 45.76.113.31:443 -tls1
    assert_failure
}

@test "45.76.113.31 TLS 1.1 rejected DNS-over-HTTPS" {
    run openssl_client 45.76.113.31:443 -tls1_1
    assert_failure
}

require_mlkem() {
    openssl list -kem-algorithms 2>/dev/null | grep -qi 'mlkem768' || skip "openssl without ML-KEM support (needs OpenSSL 3.5+)"
}

@test "45.76.113.31 post-quantum key exchange X25519MLKEM768 DNS-over-TLS" {
    require_mlkem
    run openssl_client 45.76.113.31:853 -groups X25519MLKEM768
    assert_success
    assert_output -p "Negotiated TLS1.3 group: X25519MLKEM768"
}

@test "45.76.113.31 post-quantum key exchange X25519MLKEM768 DNS-over-HTTPS" {
    require_mlkem
    run openssl_client 45.76.113.31:443 -groups X25519MLKEM768
    assert_success
    assert_output -p "Negotiated TLS1.3 group: X25519MLKEM768"
}

@test "45.76.113.31 post-quantum key exchange SecP256r1MLKEM768 DNS-over-TLS" {
    require_mlkem
    run openssl_client 45.76.113.31:853 -groups SecP256r1MLKEM768
    assert_success
    assert_output -p "Negotiated TLS1.3 group: SecP256r1MLKEM768"
}

@test "45.76.113.31 post-quantum key exchange SecP256r1MLKEM768 DNS-over-HTTPS" {
    require_mlkem
    run openssl_client 45.76.113.31:443 -groups SecP256r1MLKEM768
    assert_success
    assert_output -p "Negotiated TLS1.3 group: SecP256r1MLKEM768"
}

@test "45.76.113.31 post-quantum key exchange SecP384r1MLKEM1024 DNS-over-TLS" {
    require_mlkem
    run openssl_client 45.76.113.31:853 -groups SecP384r1MLKEM1024
    assert_success
    assert_output -p "Negotiated TLS1.3 group: SecP384r1MLKEM1024"
}

@test "45.76.113.31 post-quantum key exchange SecP384r1MLKEM1024 DNS-over-HTTPS" {
    require_mlkem
    run openssl_client 45.76.113.31:443 -groups SecP384r1MLKEM1024
    assert_success
    assert_output -p "Negotiated TLS1.3 group: SecP384r1MLKEM1024"
}
