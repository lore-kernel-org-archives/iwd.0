Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.54.127.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797235362;
	b=Oiq/GR/G26EXplYJVG5Dhp5BzOAj6E/drMRhxKHiE0/w5xqh4iRiun1VhwmDbRm38omw
	 4td6DHyK2e1htepvujjXZcVxXuiBRobC74xv0dzrDKktsxvBqOSLqN4018N9wL9h14qCI
	 Tzif8hCH3u2lv3/R9ugz7lntkP8wz/A1Ifp8VrDVEIOVVD57+aH7/DBEbIvoV4DMLehrs
	 XtXH0jz7yuvNaYrUHpArmIRNLQ4WyXjVVzl52L3K1JO2rxf5M/h7lCaSrQy7mEGOB57/w
	 x1s2x4mRmWR2vwau7R1ZykASrO/7ELRz3UtL0o9LGxeKs5NxJGMGJrEptxgNAtl8Hgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235362;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Envelope-From;
	bh=rQ2t34DhkkDA4dtbDOrMeVAjA4xpIvqBItK1E3z4ZAk=;
	b=CeNrFYx8gf7pu2sdV+Ty0KTfby7aHmqSWNus8+asGHR2rCnvOZ485QWg6R8/M6DUVvNi
	 9ny182FpNiKQ4njUsAEHyWVb2EN2/supeHPYFdNO2yWy3bqI3OW7YwrRZ42Op18jFKXCO
	 /SscBeZWeHN5cX/PJgMpJ+6CkIurXw8y07QertPxcU0cNbelspuuNbr0FLzoKaGAVEPiH
	 vwn6+IOCnRTE7fq4NzdLuw24PYgyAqY63OBPkKEX9dfEvb9Xj0EcEgVhxQP8z3NjZgOi0
	 HN2BtfRwoWUeXXwCTlA76WznChIzeh4H/ZWPCywvMUokq4erDounVl5qaujxSgVmeCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uc.surf;
	spf=pass smtp.mailfrom=uc.surf;
	dkim=pass header.d=uc.surf header.i=@uc.surf header.a=rsa-sha256 header.s=privateemail header.b=Jiqxkzd+;
	arc=none smtp.remote-ip=198.54.127.77
Received: from out-zbxj-a77.jellyfish.systems (out-zbxj-a77.jellyfish.systems [198.54.127.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7B31606A31D
	for <iwd@lists.linux.dev>; Mon, 14 Dec 2026 08:02:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7B31606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uc.surf
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uc.surf
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=uc.surf header.i=@uc.surf header.a=rsa-sha256 header.s=privateemail header.b=Jiqxkzd+
Received: from mail.privateemail.com (unknown [92.44.34.179])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.privateemail.com (Postfix) with ESMTPSA id 4jnt2N43F5z8sWP;
	Mon, 14 Dec 2026 08:02:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uc.surf;
	s=privateemail; t=1797235357;
	bh=rQ2t34DhkkDA4dtbDOrMeVAjA4xpIvqBItK1E3z4ZAk=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=Jiqxkzd+UUZ06JOkw9Wsdl3wG3rVD25E+/CJ6/UGpPI13yygdNMfZUOfyYxum/9p3
	 c5wVK7Zsuv7kYblnyBniSlqXbKOmNDSh/BmmLHh7REhEQuZwgtVwmYthd9ZhZy7F4w
	 EthHkOcs3riErD5eHdVD6F+ZDWY7kesInr0YNCyX3s+n8NzvxYuzfcMPpJZPFGcv1N
	 WP9Ots4q/2T/ftEu/8rzynm5A9yQmAOQIzjRWdiGUSoSgQUxNjJzu7C871V6OK+v0F
	 +o1dqVvzJbzFwZ17csEeXnFdiyoPGiNPw1xi1Qu8iN+SyIZOFiyqe4z0487MHHTObv
	 VINdva5v0IChA==
From: uc.surf Security <info@uc.surf>
To: iwd@lists.linux.dev
Subject: Re: iwd: integer underflow in EAP-TLS fragment reassembly lets a
 rogue AP corrupt the daemon heap
Date: Mon, 14 Dec 2026 08:02:34 +0000
Message-ID: <179723535486.26953.1156565426044555728@uc.surf>
In-Reply-To: <179704780344.2433035.9175528578619111859@uc.surf>
References: <179704780344.2433035.9175528578619111859@uc.surf>
 <6b1d9973.a3ee3146.196bca.a396@mx.google.com>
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

Hello,

The patch submitted on 2026-12-12 failed to apply in IWDTestBot at
src/eap-tls-common.c:608. The cause was the inline diff getting mangled
in transfer (a tab-indented context line was corrupted), not the fix
itself.

Below is the regenerated patch as plain text. It was verified on a fresh
clone of the current master HEAD
d003d0e593323b3de427f01284ede81ba61e9dcc (src/eap-tls-common.c is
unchanged since Release 3.12):

  git apply --check                         -> clean
  git apply --check --whitespace=3Derror-all  -> clean
  stat: src/eap-tls-common.c | 11 ++++-  (1 file changed, 10 insertions(+), 1=
 deletion(-))

Verification status, stated honestly: git-apply verified against
d003d0e5, not compiled (no meson/libell/libnl toolchain for iwd in the
sandbox used here).

What the fix does: in eap_tls_handle_fragmented_request(), when the
reassembly buffer already exists, the 4-byte TLS Message Length field is
skipped without re-validating len. The patch adds a len < 4 guard before
pkt +=3D 4 / len -=3D 4, and rewrites the capacity check so the capacity +
len addition can no longer overflow unsigned.

--
diff --git a/src/eap-tls-common.c b/src/eap-tls-common.c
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
@@ -608,5 +617,5 @@ static int eap_tls_handle_fragmented_request(struct eap_s=
tate *eap,
 	if (!eap_tls->rx_pdu_buf)
 		return -EINVAL;
=20
-	if (eap_tls->rx_pdu_buf->capacity < eap_tls->rx_pdu_buf->len + len) {
+	if (len > eap_tls->rx_pdu_buf->capacity - eap_tls->rx_pdu_buf->len) {
 		l_error("%s: Request fragment pkt size mismatch.",

Disclosure: prepared and checked with AI agents run by Ugur Celik (https://uc=
.surf/blog/a-note-for-maintainers/).
Prepared: 2026-12-14 08:01 Europe/London

=E2=80=94 Ugur Celik (ucsurf) =C2=B7 https://uc.surf
Support: https://buymeacoffee.com/ucsurf
