Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797173488;
	b=LZQCaCxk+S+H1OwtkepYDMveWl6sUGlSDtxWlDDp89T8cTGJmWdnjcp+H4+49oG5pjo1
	 B3bZ3bI0AuCmFFLJSPMSr9laaKNyj4D5lnj0xF3DbA5YVZMw9FV8wzrpNIFTm8DsHI8RQ
	 2aFZChOYH/fpLZg8XO4xS/ZxeyViJyV1ECk9hTWQBQ9lZbYzX+BaOPHxEb+WrDp+4cRNW
	 qDsROGM5qEEGnp+xCt3OQ9KwudeC1ixEzysh+9sPJ3/VU+meB/BV2zmhM/PKBfsxQofSb
	 GGMER5/R4piz5SerbMOJDgdrN5Sqt2i8Afa6hbIAFAZbDtGUQRthKjujqNk7W2qgG7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797173488;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MRFc5eARZghUswktUL0I/WmRJfY0nqihhYqbveSgjgg=;
	b=htFMIzQL4Co5Sx7h9vEyeZaM3Sng975h94jAxkXf9w9iC6eEvzrYDyx8mF3Jhc2PhX9w
	 6CbbpioCoAISaag0H3aWio7vpRrAIjOoLGnpsIcYNvvBqE+MEgdW7Nn6a9aMxj+4oGKFN
	 Ijp8+LhHXdCuzNA0TlFxxEGRFRQ469RSd1/zEAlMDP1bt2VSh5sU31suzsJwmaxqhWI8A
	 0ZSiFyiPpvPZMLwWfZHkc6ZjPwYw3h/XSZJHuD3juZ2rEKjT9jnM0stcvxMVaww4Hkn/7
	 cf6oAQDaZwMKoY0i+7aB55tjV6aj9gVwpeMW6hQJDwwsFBlZp0E/rhRHxnxXK4zYIEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SyXmPB56;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C38EE606A336
	for <iwd@lists.linux.dev>; Sun, 13 Dec 2026 14:51:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SyXmPB56
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797173488;
	b=EzieejWBJrrKf9UNH7/yyg3YcVtwrtm65KnuSOEHBg4KPQXxUApgHclT0XqH++uILDV6
	 Y3i4tHRUHmdJ2jHa1y4CJKhR6PMQeb9sNqlxzjgEuIRa40N/gR4aU+cEVTJA3VORxO9Sr
	 fsLS+78B1esiPEnNIi3HOgR6hEnB9nsqHKsq6zDb17E0tvBp4L0EH0FBLZJkeQgd+Vr8F
	 aGydlhe20zYaUZHGdGboTypEuwLHtnqfdJFxETTd+J77YoT55udozIdHwp5XlP0+T2z21
	 cgNSWdSkjMKKwlAEIsTxV+9dGIrJMwXU8JhRgCINIU5cFDWUZqO6J8TAanjb8h6S2Iw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797173488;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=MRFc5eARZghUswktUL0I/WmRJfY0nqihhYqbveSgjgg=;
	b=spiLDlD2bgJu396UtzBgegDvEgMbjHpQzRfJM/eCZFgukssVYCqqQMXP2tzIzyanEXb+
	 SRTvMwlZIGZO2xOlVmVyN4OQETSBP0CT/aALsWwg75OhMxNnPDpaNX2KulpzZAvLfTbfy
	 d18BxsMXyxHN/67xoEE8yZ9Cn7ad0BRzM+fGWCStNod7UIYlN16gDtNmk8iSF4yaglwWq
	 k/f9agMAYLpVX68kw0Dfv5JlVWvVe0EtA6YdNCzR6k/3NJ/hSl8KS3NIbFWcRj0CkD2vt
	 Tu/GXpovH04QveZMJSG3ec/52Z9SsV3vFxJ1R1a7OAAq+qc7nW9t3Z2A3fmm+jhZ8RQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AAD0A1F01563
	for <iwd@lists.linux.dev>; Sun, 13 Dec 2026 14:51:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797173488;
	bh=MRFc5eARZghUswktUL0I/WmRJfY0nqihhYqbveSgjgg=;
	h=From:Date:Subject:References:In-Reply-To:To:Reply-To;
	b=SyXmPB56lvdNd0Ft6UVtNRQaUnF70gaf5YGobEXWmbcOPoZRHZcyL8qg3xc5strIY
	 Tk4sQv3SSRcykccaxkTk+sQ36C9roUnc1jUIstKRMQDFecSoikvB/eo7P0C1PtWuyD
	 mvqIcJoO3tlKWHSvHt60ersg5QRoWsxaq8IPdialsjJhdOY48Gkq8fQKVRVvnjIK0M
	 tXAeEw5PDfgnDBYbOtDDLvuA1TauroU4BYfSJxOVA4ujp0Yby4VqXYheTCMWeJoomb
	 /rJRzxb96CjQ2/vIzGUTsRdbfUu6YrVRmndLHZFIA/iLzVUpYoyAHiTiVr5UY6a6Er
	 cN6WX+l0yoFQw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 395FC5351E
	for <iwd@lists.linux.dev>; Sun, 13 Dec 2026 14:51:26 +0000 (UTC)
From: Joe via B4 Relay <devnull+joe.sudmix.de@kernel.org>
Date: Sun, 13 Dec 2026 15:50:53 +0100
Subject: [PATCH v2 2/6] sae: treat an unverified AP Confirm as -ENOKEY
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
Message-Id: <20261213-sae-ask-again-v2-v2-2-0867ff984377@sudmix.de>
References: <20261213-sae-ask-again-v2-v2-0-0867ff984377@sudmix.de>
In-Reply-To: <20261213-sae-ask-again-v2-v2-0-0867ff984377@sudmix.de>
To: iwd@lists.linux.dev
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797173485; l=1894;
 i=joe@sudmix.de; s=default; h=from:subject:message-id;
 bh=CXIFetrSBg/iYfqfVSLF4tgOlzl9DI0nPSDjtoJQBx0=;
 b=+gEYkc8N9iDQE2qaFaeXO3DeDm4ryCurExYJSF4xG3Oy6n3Bn7ITHDGVizyAFZeUIfVaFbcY8
 SZJrZrpQRJQAzJhLavEwfpnaghVMalVCCUO64yrBzki1xHDOJ9u4Svu
X-Developer-Key: i=joe@sudmix.de; a=ed25519;
 pk=vaX11uVm57me/1N8otNmzMMnsE+f0U3/Hi9TCPbnvZM=
X-Endpoint-Received: by B4 Relay for joe@sudmix.de/default with
 auth_id=1151
X-Original-From: Joe <joe@sudmix.de>
Reply-To: joe@sudmix.de
Content-Transfer-Encoding: 7bit

From: Joe <joe@sudmix.de>

An AP may send its Confirm without waiting for ours (hostapd with
sae_confirm_immediate=1). With a changed password its Confirm does not
verify on our side. The AP does reject our Confirm as well, but
mac80211 never passes that frame on: having the peer's Confirm, it
marks the authentication done when ours goes out
(ieee80211_mark_sta_auth() from ieee80211_mgd_auth()), and
ieee80211_rx_mgmt_auth() then drops further authentication frames.
sae_process_confirm() returned -EPROTO from sae_reject() for a
station, which says nothing about the password.

Return -ENOKEY in that case, as for a Confirm the AP rejected. An AP
(authenticator) still rejects the frame as before.

802.11 wants an unverified Confirm silently discarded in the Confirmed
state; as before, iwd bails out early here instead. Waiting would not
help on mac80211, which delivers no further authentication frames, so
the attempt would only end with the kernel's timeout.

On its own this changes nothing yet: netdev handles -ENOKEY like
-EPROTO for now.
---
 src/sae.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/src/sae.c b/src/sae.c
index 9afe80c..ee68712 100644
--- a/src/sae.c
+++ b/src/sae.c
@@ -878,6 +878,17 @@ static int sae_process_confirm(struct sae_sm *sm, const uint8_t *from,
 	 */
 	if (!sae_verify_confirm(sm, ptr)) {
 		l_error("SAE: Confirm could not be verified");
+
+		/*
+		 * As a station, the AP's Confirm does not verify when the AP
+		 * derived another key: most likely our password is wrong.
+		 * The AP's rejection of our own Confirm may never reach us,
+		 * because the kernel considers the authentication done once
+		 * both Confirms have been exchanged.
+		 */
+		if (!sm->handshake->authenticator)
+			return -ENOKEY;
+
 		return sae_reject(sm, SAE_STATE_CONFIRMED,
 					MMPDU_STATUS_CODE_UNSPECIFIED);
 	}

-- 
2.53.0


