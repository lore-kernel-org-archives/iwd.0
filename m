Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797173487;
	b=ylprIr36dLx+HpBVDBrcH6gWLE9T1ZyiMdp5I/bVQxqRkYPbauzyCiq9l/6LSqbQUVqE
	 ViwHvM/jgYWdFjhar+1INanS6Y2T8L7RpwiuIwlCXpkb1/D0AR/c0gdR/W/dB96dPUt10
	 7TM8Aqae0vRZaJc2LorfK6JgGxZF6gH2KPqcbFeaRBxeNGQicbhfgzgxyhRtG/P4/59gb
	 xEXhPFT9AVYSC50SipsGjFNgEbMoyOYkOovOiODA4w9USJvZsx+Zzgpjy19TT07Q8ZkLG
	 oKYZziLqzLa+tLdFQT0Yu9gFha3Zwn4+M1vDOzg/8UiB7ye+mpkO/0+oE/niRTrY2Kw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797173487;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=ZJf8g1Sd1Am0YlPcct8+L5vkvT+VtJATlhdnUTGsCt4=;
	b=TC+WNcHu29+WwQSuw9wROsrOJDUKNthdZmefuy9IZd2p8fO4TO0qG/yrnX76UF9yQoBU
	 G+SQIYc2mUhLFp4pUmnqzSFvYhEb8vhwxQ9u3O+4wtAOTzYectemLeoSMj8ohQ0rOjKy2
	 Y9p/7R6BUs83Rfq3tG9+nHSniUc75WdqR2VAQ7Lf7XO6FDnfoduLoMrEEP/LKj5Z2ULnd
	 D6VUcCw69jLdQkXnqaYh+Q8Ylmdc1cdXq+uItiZsz0ecqWVx6MQ1zG8etMh0kJDN72XcX
	 M4/T305VxKtLVJ4q5SK/2M6+sokgEmvjvLao9AhFXbyh+09p4YlvZTUEWG4kcQElW+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e+ycR3aj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7100D606A31D
	for <iwd@lists.linux.dev>; Sun, 13 Dec 2026 14:51:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e+ycR3aj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797173487;
	b=XGQ9FCfbwM7u45B6PdeLa7hDUFQPbdMuxymtDBfOh6nL/hCkZLwFpA21WzFNDd9kuGf7
	 LBiXLyS3wL0OY25+upMATDfaJWdtCOEz4ZNIyTMLdGmvFt43pG5majINS/gHJHln0vhRH
	 qC2CxiBaiU9vJJbnK/g1/h7gZ2uwdwVGFCnQpKkS32Yz7grtNH0jFrSiuDB1zWtGIpiCM
	 AtT6bk9sevFqyNuRlikqo6XUdJCoCOIhgnzsOVPCh2fNm6ohsEcLqgo4wafRWlIWdIk5F
	 ibcaAEiOhbbrp1v4ga2SbXGdZSyssddEkRIZ4qYvDjEQPcUA8SH0pHIT2Yd1mNbIS0A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797173487;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=ZJf8g1Sd1Am0YlPcct8+L5vkvT+VtJATlhdnUTGsCt4=;
	b=rLQm5itvLKh3ieR1hHnWVTyLCr6Jb1+09xwuz0zBceXNA7BrleABzPkeUbiDdMrEGhgT
	 dVguRBSE/6W05a1CgDj8Ijv6CKyLZxSY3oBt9EynWbxjN5mUUoTTEx5cILwe+PDAWa+cZ
	 OwHvS3QI20XmhNjEsJdwIzFHfbB90JnINlZJc85UUW81KmU2r2LdOS0QK5MAh9Txvwxbn
	 1FPiB4wopzA4a13vsBwiAzcRJuZVQijjz+NM2PP1VUXuY8PiUBLYFBHaWbCQohp/S0i7+
	 BjRuEG48ZZbN5ikqNtrLoIn6W3GcjIdT+TtM5yW/FcinG1T991lJuYbkA7ukaNQ6aWQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 79E6F1F00936
	for <iwd@lists.linux.dev>; Sun, 13 Dec 2026 14:51:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797173487;
	bh=ZJf8g1Sd1Am0YlPcct8+L5vkvT+VtJATlhdnUTGsCt4=;
	h=From:Subject:Date:To:Reply-To;
	b=e+ycR3ajgJrHs9gv1fsDStRsO3AzEAfgUac3rE7viGTSjiFsseYxrrGL0qUEtBWlX
	 bpB6ID0dZCshwWzp7ZNsD3QGYaa2kf+K1mNreQnrhba62qG7omHwM/Tdl/Cl5wJ1kO
	 YEbXoFAqux974XYa92mR4+iHpt086abxSEg6srKKxwCWhmVVtYxaXGtyduhzQhirjF
	 i8c3hgEsQUgZH+zw+VIV0T7qMogzcLdgwJpJs7NtYOf3pcn+g7q2uO90D1Lw36rBqL
	 yQwbnZI5pd20ZKS3VIXHoaXq8+E5EmAdgN/cbic0G7NtWjaqTrphGE4zmbQ7WYAtlH
	 +pynAX3hfyu5w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D15CA5350D
	for <iwd@lists.linux.dev>; Sun, 13 Dec 2026 14:51:25 +0000 (UTC)
From: Joe via B4 Relay <devnull+joe.sudmix.de@kernel.org>
Subject: [PATCH v2 0/6] Ask again for a changed WPA3 password
Date: Sun, 13 Dec 2026 15:50:51 +0100
Message-Id: <20261213-sae-ask-again-v2-v2-0-0867ff984377@sudmix.de>
X-Mailing-List: iwd@lists.linux.dev
List-Id: <iwd.lists.linux.dev>
List-Post: <mailto:iwd@lists.linux.dev>
List-Help: <mailto:iwd+help@lists.linux.dev>
List-Subscribe: <mailto:iwd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iwd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iwd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NQQ7CMAwEv1L5jFESNT1w4h+oBytxWwuRohiio
 ip/J/QBHGe1O7uDchZWuHQ7ZC6isqYG7tRBWCjNjBIbgzNusM46VGIkvSPNJAmLw8ADRR+M9z1
 Bmz0zT7IdytvYeBF9rflzPBT7S//IikWDxgbqA02tZK76jg/ZzpFhrLV+AbHu/HOwAAAA
X-Change-ID: 20261212-sae-ask-again-v2-ce6ad5c0554a
To: iwd@lists.linux.dev
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797173485; l=2909;
 i=joe@sudmix.de; s=default; h=from:subject:message-id;
 bh=gw+N0HnnJL52uRe+NNa506Ih3ix78ZXyS99GOtJxwtI=;
 b=2rFesNThj/PSD+LKDkoru/HH4EJNrOaUibxKuvoHUNsj8z0yzkOyYgc7UodyRlfpcme6usEXe
 VEGqGlHD0oGBJZ2sFilBxTw5HGsXSKw9mMCowaVsnVrHs2ihVLxdFPm
X-Developer-Key: i=joe@sudmix.de; a=ed25519;
 pk=vaX11uVm57me/1N8otNmzMMnsE+f0U3/Hi9TCPbnvZM=
X-Endpoint-Received: by B4 Relay for joe@sudmix.de/default with
 auth_id=1151
X-Original-From: Joe <joe@sudmix.de>
Reply-To: joe@sudmix.de

When the password of a known WPA3 network is changed on the AP, iwd
keeps connecting with the saved passphrase and never asks the agent
for the new one, unlike for WPA2-PSK. The only way to enter the new
password is to forget the network first.

Patches 1 and 2 make SAE return -ENOKEY for the two ways a wrong
password shows: the AP rejects our Confirm (Challenge Failure, or
Unspecified Failure with sae_track_password), or the AP's own Confirm
does not verify. The latter is what a station sees from an AP that
sends its Confirm without waiting for ours: mac80211 then considers
the authentication done and drops the AP's rejection of our Confirm.
Patch 3 reports -ENOKEY as a handshake failure, so that station asks
for the passphrase on the next Connect(). Patch 4 checks the new
return values in unit/test-sae, patches 5 and 6 add autotests for both
cases.

Tested under UML (Linux 7.3-rc6) with hostapd 2.12.2. The unit tests
fail with the old sae.c, the first autotest fails without patches 1
and 3, the second without patch 2. testSAE otherwise gives
the same results with and without it; four tests fail here either way
(autoconnect_test H2E and H2E_password_identifier, connection_test
H2E_Group20, timeout_test sta_confirm_not_acked). To run on this
kernel, tools/hwsim needed a local change, as it refuses radios with
more than two addresses in sysfs, and tools/run-tests one for Python
3.14, which defaults to forkserver.

---
Changes in v2:
- Also treat an AP's Confirm that does not verify as a wrong password
  (new patch 2), with an autotest (patch 6)
- netdev: one patch with the final logic; deauthenticate when the
  kernel considers the authentication done; reason code, not status
- Commit messages: hostapd's status codes, what mac80211 does, and
  what a forged frame can do now
- unit: check the new return values
- Link to v1: https://lore.kernel.org/r/20261212-sae-ask-again-v2-v1-0-01ca4caf2610@sudmix.de

---
Joe (6):
      sae: treat Challenge Failure on Confirm as -ENOKEY
      sae: treat an unverified AP Confirm as -ENOKEY
      netdev: handle SAE -ENOKEY as a handshake failure
      unit: check SAE results for a wrong password
      auto-t: add SAE test for a changed password
      auto-t: test SAE password change, early Confirm

 autotests/testSAE/password_changed_test.py     | 80 ++++++++++++++++++++++++++
 autotests/testSAE/profiles/ssidSAE.psk.changed |  2 +
 autotests/testSAE/ssidSAE.conf                 |  1 +
 src/netdev.c                                   | 20 +++++++
 src/sae.c                                      | 21 ++++++-
 unit/test-sae.c                                | 44 +++++++++++++-
 6 files changed, 163 insertions(+), 5 deletions(-)
---
base-commit: d003d0e593323b3de427f01284ede81ba61e9dcc
change-id: 20261212-sae-ask-again-v2-ce6ad5c0554a

Best regards,
-- 
Joe <joe@sudmix.de>


