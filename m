Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.177.127.192
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797047832;
	b=a5lL5ZvC+jkGYZiupNCgNlXWPl83zisg1BqVNTbON59f11R3RAlq1TUZOEfhxOvmY7OU
	 fTMFad7csudEXA+/sz9SoFojuRJYkVfm9aqiLM8ODKscxZcZ8Ek1GVgujORxG3T/0aiYL
	 QlXlFKQMXtZZVPedjjBcLua1WzXzXewOhMc18JmNIdtw9cMN+93oPCj+kUSid3ABfv/yW
	 S3mnV3p24l54k4WPXEmA5oqUWj92hEOxTJ2UEtdRI9ncmdJ98S+/YvCXSG0/DqZi/qjWu
	 NeIsEsT+Cw+aLHN9dRhTnlp4MHM+yF98kf2dmk08sgbvMFvIUsg/tQHes6rQIJKY0Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047832;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Envelope-From;
	bh=fUQ8+tl0uot4vyJKuJW/hc0Pn1QDMFHQDAnQX1+rLmM=;
	b=ZgEsuc4jAYGjj0KGumy4aap/1pqp0oLj7bIe9gzrItN02ZGNVzV3bQJiJqh++Vv5caFS
	 YrPHHiLISMvHEV7EMqGcg2zL+hd0860useo+25SnPGCW0R8RDik9xQs+HVkOvqV3edjuS
	 Orpidm1Xrd8MNxa+kcn1YeYnUAk5m5/iD/v2QT+31uebIm8vXQzG0wbHYP34LNzUjrlLR
	 pgjTE6bCM08RSVt7MP5B4tzhzyPOo9N/kzLIudvqOkH8RRKyni11kyZOdfRvOOFJ+mQ1O
	 sNm9NhuK1M1/KlEUbE/dnBE5vApi91bOZu++Za2nDrmYPHLYyIGyVoI7+g51epbRTmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uc.surf;
	spf=pass smtp.mailfrom=uc.surf;
	dkim=pass header.d=uc.surf header.i=@uc.surf header.a=rsa-sha256 header.s=privateemail header.b=Mf4xeLSX;
	arc=none smtp.remote-ip=198.177.127.192
Received: from out-utut-a192.jellyfish.systems (out-utut-a192.jellyfish.systems [198.177.127.192])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2AC8606A31A
	for <iwd@lists.linux.dev>; Sat, 12 Dec 2026 03:57:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2AC8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uc.surf
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uc.surf
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=uc.surf header.i=@uc.surf header.a=rsa-sha256 header.s=privateemail header.b=Mf4xeLSX
Received: from mail.privateemail.com (unknown [92.44.34.179])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.privateemail.com (Postfix) with ESMTPSA id 4jmXgd0pJPz8sWR;
	Sat, 12 Dec 2026 03:56:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uc.surf;
	s=privateemail; t=1797047805;
	bh=fUQ8+tl0uot4vyJKuJW/hc0Pn1QDMFHQDAnQX1+rLmM=;
	h=From:To:Subject:Date:From;
	b=Mf4xeLSXRzsKFMoPN3jaZ4Kx/bUS3YoLIjykiqkBH/i/JsSuNhCaRJRmjgYRO4y4A
	 DGK4fLjlEfcXrNo8TKtA75FoF90jurJZTGg9IxEmtbRIWlHDC6PWyq8BsY2wxg6TU5
	 XtFqTzYxtIoP04yHq1BjN1J6qPDYEh3qdwaDnyH+VsoaUfrp8+lfCvFAtPNr5pv0Nk
	 pmNq6Q8BR7gLEDTXsakgOOmiRs985uRfAdXf1jdNnESBDPK0A+x3JSP0MOaw2qX3L4
	 7dAM5ZW84hWfqYPwGeC0DgShmtSclghaSyQjep4P9Xazqky0W/3MUXdsw0yTrORMzj
	 eUwUUoeX93lZA==
From: uc.surf Security <info@uc.surf>
To: iwd@lists.linux.dev
Subject: iwd: integer underflow in EAP-TLS fragment reassembly lets a rogue AP
 corrupt the daemon heap
Date: Sat, 12 Dec 2026 03:56:43 +0000
Message-ID: <179704780344.2433035.9175528578619111859@uc.surf>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: iwd@lists.linux.dev
List-Id: <iwd.lists.linux.dev>
List-Post: <mailto:iwd@lists.linux.dev>
List-Help: <mailto:iwd+help@lists.linux.dev>
List-Subscribe: <mailto:iwd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iwd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iwd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Envelope-From: info@uc.surf

# iwd: integer underflow in EAP-TLS fragment reassembly lets a rogue AP corru=
pt the daemon heap

## Summary
`eap_tls_handle_fragmented_request()` in `src/eap-tls-common.c` subtracts 4 f=
rom the fragment length whenever the L flag is set, but the only length check=
 runs when a new reassembly buffer is allocated. A later fragment with the L =
flag and under 4 bytes wraps the length near SIZE_MAX and defeats the capacit=
y check. A rogue access point triggers this before authentication, and the fo=
llowing copy overwrites the heap of the root daemon.

## Affected versions
Confirmed at `d003d0e593323b3de427f01284ede81ba61e9dcc` (`3.12`). Older relea=
ses not checked.

## Patched versions
None known; the default branch is still affected.

## Details
- `src/eap-tls-common.c:604` unconditionally does `pkt +=3D 4; len -=3D 4;` f=
or fragments carrying the L flag.
- `src/eap-tls-common.c:494` returns 0 without any length check when a reasse=
mbly buffer already exists, so the subtraction above runs unchecked on later =
fragments.
- `src/eap-tls-common.c:611` compares capacity against `buf->len + len`, whic=
h wraps to a small value when `len` underflowed, so the guard passes.
- `src/eap-tls-common.c:73` then copies the wrapped length in `databuf_append=
()`, overflowing the heap buffer allocated for the announced TLS message size.
- `src/eap-tls-common.c:770` is the entry from `eap_tls_common_handle_request=
()`, shared by EAP-TLS, PEAP and TTLS; a flags-only request reaches it with a=
 zero-length payload.

## Reproduction (from code reading; not run)
1. Bring up a rogue access point advertising a configured ESSID and start EAP=
-TLS with version 1; let the victim associate and answer the identity exchang=
e.
2. Send fragment 1 with flags `0xC1` (L, M, version 1), a TLS Message Length =
field of 100, and 10 payload bytes. The victim allocates the reassembly buffe=
r and ACKs.
3. Send fragment 2 with flags `0x81` (L, version 1) and no payload bytes at a=
ll, so the payload length handed to the handler is 0.
4. The handler subtracts 4 from length 0, the capacity check wraps and passes=
, and `databuf_append()` copies the wrapped length into the 100-byte heap buf=
fer.

## Impact
A rogue access point within radio range corrupts the heap of the root daemon =
before any credential is checked, crashing iwd and potentially corrupting mem=
ory in a root process. It needs only radio adjacency and a victim device atte=
mpting that network; no account or certificate is required. The same handler =
serves PEAP and TTLS phase 1.

## Not verified
- We did not run iwd against a rogue access point, so the crash or corruption=
 has not been observed live.
- Whether the overflow is reliably exploitable beyond a crash depends on allo=
cator layout and the bytes after the short fragment in the receive buffer.

## Suggested fix
Reject fragments shorter than 4 bytes in the L-flag branch before skipping th=
e length field, and make the capacity comparison overflow-safe as in the diff=
 below. Neither the fix nor a test has been run.

```diff
diff --git a/src/eap-tls-common.c b/src/eap-tls-common.c
index 1035870..9d90a54 100644
--- a/src/eap-tls-common.c
+++ b/src/eap-tls-common.c
@@ -601,6 +601,15 @@ static int eap_tls_handle_fragmented_request(struct eap_=
state *eap,
 		if (r && r !=3D -EAGAIN)
 			return r;
=20
+		/*
+		 * When the reassembly buffer already exists,
+		 * eap_tls_init_request_assembly() returns without
+		 * checking len, so validate it here before skipping
+		 * the 4-byte TLS Message Length field.
+		 */
+		if (len < 4)
+			return -EINVAL;
+
 		pkt +=3D 4;
 		len -=3D 4;
 	}
@@ -608,7 +617,7 @@ static int eap_tls_handle_fragmented_request(struct eap_s=
tate *eap,
 	if (!eap_tls->rx_pdu_buf)
 		return -EINVAL;
=20
-	if (eap_tls->rx_pdu_buf->capacity < eap_tls->rx_pdu_buf->len + len) {
+	if (len > eap_tls->rx_pdu_buf->capacity - eap_tls->rx_pdu_buf->len) {
 		l_error("%s: Request fragment pkt size mismatch.",
 			eap_get_method_name(eap));
 		return -EINVAL;
```

> Disclosure: this was prepared and checked by AI agents that Ugur runs (http=
s://uc.surf/blog/a-note-for-maintainers/). Ugur is accountable for it.

Prepared: 2026-12-12 03:20 Europe/London

=E2=80=94 Ugur Celik (ucsurf) =C2=B7 https://uc.surf / We find and report sec=
urity issues in open source before attackers do. If our work helped you, a sm=
all contribution keeps it going and makes the internet a little safer for eve=
ryone: https://buymeacoffee.com/ucsurf

Credit: Ugur Celik (ucsurf), @ucsurf
