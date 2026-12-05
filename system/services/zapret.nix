{
  services.zapret2 = {
    enable = true;

    profiles = {
      http.parameters = [
        "--filter-tcp=80"
        "--payload=http_req"
        "--lua-desync=http_methodeol"
      ];

      https.parameters = [
        "--filter-tcp=443"
        "--payload=tls_client_hello"
        "--lua-desync=fake:blob=fake_default_tls:tcp_ts=-1000:repeats=1"
        "--lua-desync=fakedsplit:pos=1,midsld:tcp_ts=-1000"
      ];
    };
  };
}
