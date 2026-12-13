Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797173487;
	b=M5lNn0xHKZPn7/hAbxVVzF8Ny2cz7MsT+I0avx305MIu5tMMoA5LVs0yfqUkkIY9r2eb
	 l2mZCAb1pHShCnreMTLId5oNzk2wujE8KHZ2CkWa56EROj0brO86nxtdOFHCBDnPjN31L
	 nCRN+CHXzb19gkNZKQWTlgYIWF7iYFeMcziqHVLzGPoprxJu5MZzT144iwFD07npxzkr3
	 p+tDbB06rLca75zxBtUKfTL4yyCFkNAZQLfX47zM85qihDh0Qjm1Q/RPAEXXhWFMjrK4i
	 g1MBeb8YLHkSzEdjcLlsHFZo6+lMXmr8JSai98oETT6SVXMkNIEmMZ2K3P0cji8wVWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797173487;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=o54+Hh1SctIty5rIvo8NXheJgTUdgnCTzOilkGf1nxs=;
	b=rBKC9qosAXIoGY43Vy6y8nM1AGrKHGjIxeiRnThNeHgUbeiR2LYb5xWthk4TWuwwkp2P
	 hKFcSZLGkI7xT7NvQira3yxUl6yuk5qPkx4gcyJ3wREG1QuaVyAlNksDhUwhlBQzYY4YF
	 GKnC9Fsv1laJVHVqNrSVlrU/AyAN4exVgDwYfLknNa0Ofq9Ujh+sJ8dmvjoLD71Kgyxoj
	 OT82cQ4Ykt9h/VraDS+uJs/ElnOhZxETuB0pdzVz7VqBpk0cOOQKAU88ibtgH6TsQSbLb
	 Y5Umh0tZSEEOBdwXKuLfIIGhvUPuSCnY8fzJSACf4uA6fgAaEfAFGNtvqmC13JtW+hg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a5bOjWuV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2736606A329
	for <iwd@lists.linux.dev>; Sun, 13 Dec 2026 14:51:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a5bOjWuV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797173487;
	b=IB0aNpk0gQ+TLqI98OElKAaWxkiTrto1dYWv0ua6lai+PkUWqpQmvcjvvTXM6WwG8YZB
	 uJKeQ7wePnWiBvK29h7zhwsmuvCaWY5PINGDuKM5MuQpSo+flf5rKNYOOSLjqp4FGXA+Q
	 xxSTWIQjrmuVQeSGhJHVfMEaADHPric6UgAbR2FaKGWBqV8aJDxBuabORiLGnYgeZZot3
	 D6iCuwKmZtTdhACxMtTYL1dJWNWz/9cPn8GwrwFhRJPAwbu9dWLOqjH4NByefhDPhDKlJ
	 f9R+5ZtH5E2y4sjRwgkDtFVd4skYbbEjh7ESU+fhXA6IIjo2zF9h1QcBuI6d48cnptA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797173487;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=o54+Hh1SctIty5rIvo8NXheJgTUdgnCTzOilkGf1nxs=;
	b=xlO+dv2W29k6E3etA42HbirF1FUtoMVv9BvRqr3oa0Zcya/txy9ca4x9dd6MTBWI0WYz
	 7Yf8COtJPs1pwzoBdWSEmf9BMLWTMSt46RKC2oT2qXSeUpPMPjOTtavYVKUeUPxkfeHNh
	 XVTuUtXjxFXSq3lbA60klJWZ0ghgtKBV9fkWrtV4p8soPotNDPOXUUamoKc6YniToGaEy
	 48yJHqM+WaJ6q0Q8uKKE4v8OpsczU4A5rworn9eTZuUsSbKvyKEk4lx8pwPU67NarNm3d
	 8JZ/32Osd7FfnZn7n3FhSJP/Uk2TX1vpBjBOclISXIRBK/S19tskH6sINkI1//gtIpg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7EB6A1F01562
	for <iwd@lists.linux.dev>; Sun, 13 Dec 2026 14:51:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797173487;
	bh=o54+Hh1SctIty5rIvo8NXheJgTUdgnCTzOilkGf1nxs=;
	h=From:Date:Subject:References:In-Reply-To:To:Reply-To;
	b=a5bOjWuVd36vQCE6+MWrrXjWKzdQYHOO5PPU3eNt4Dv6ysTPvMayL9Ey7RdZsUz6q
	 QOW6MOJoKlEajf+FI+NUXfagQ6CXzN95SdYy8wtL6BMw9F7QsNbk/v5Wbci3Kk5Hj5
	 /vPiOOmuUTY5CGsOt7tSDRqXUyNfeR1QHYq7shk25n5bvOQAmbhzwYHLc1o18js4wQ
	 tEs8w0RVRGPvjHRpu6cs/3fvJCwgtzUmPRkrcUIRDeBTlFseyhjxCeZUisAo2IpuVw
	 DOmExECRD5CnB3B26Uk04eycyo5KxZipexEWu8SDaVlDikzqffO5/z3N29q0RT6JPa
	 RKAoYiMbNsIow==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0D0175351D
	for <iwd@lists.linux.dev>; Sun, 13 Dec 2026 14:51:26 +0000 (UTC)
From: Joe via B4 Relay <devnull+joe.sudmix.de@kernel.org>
Date: Sun, 13 Dec 2026 15:50:52 +0100
Subject: [PATCH v2 1/6] sae: treat Challenge Failure on Confirm as -ENOKEY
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
Message-Id: <20261213-sae-ask-again-v2-v2-1-0867ff984377@sudmix.de>
References: <20261213-sae-ask-again-v2-v2-0-0867ff984377@sudmix.de>
In-Reply-To: <20261213-sae-ask-again-v2-v2-0-0867ff984377@sudmix.de>
To: iwd@lists.linux.dev
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797173485; l=1352;
 i=joe@sudmix.de; s=default; h=from:subject:message-id;
 bh=xaHmgqmyDHNiuQpZrmQwWqxF+myFg0VbL2sdv64MwHM=;
 b=WCA5GfLZZqSwRmHsKaDcI2P8khhD2GaqETEfHSQhEttIH/v32awWUUuHpZDxZErj5pGJmzeDg
 ZzlsfClMxBeB/B1Fo31y70VBsxsMom5HDSnHlg21GKKXLES8f8t35KD
X-Developer-Key: i=joe@sudmix.de; a=ed25519;
 pk=vaX11uVm57me/1N8otNmzMMnsE+f0U3/Hi9TCPbnvZM=
X-Endpoint-Received: by B4 Relay for joe@sudmix.de/default with
 auth_id=1151
X-Original-From: Joe <joe@sudmix.de>
Reply-To: joe@sudmix.de
Content-Transfer-Encoding: 7bit

From: Joe <joe@sudmix.de>

hostapd rejects a Confirm that does not verify with status 15
(Challenge Failure), and with status 1 (Unspecified Failure) only when
sae_track_password is set and the station's password is tracked
(sae_password_track_fail() in src/ap/ieee802_11.c). Both mean that the
passwords do not match, but only the latter was mapped to -ENOKEY.

On its own this changes nothing yet: netdev handles -ENOKEY like
-EPROTO for now.
---
 src/sae.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/src/sae.c b/src/sae.c
index 9ffdf64..9afe80c 100644
--- a/src/sae.c
+++ b/src/sae.c
@@ -1236,8 +1236,14 @@ static int sae_verify_confirmed(struct sae_sm *sm, uint16_t trans,
 				l_ecc_curve_get_scalar_bytes(sm->curve));
 		size_t hash_len = l_checksum_digest_length(hash);
 
-		/* Most likely the password is wrong */
-		if (status == MMPDU_STATUS_CODE_UNSPECIFIED && len == 0)
+		/*
+		 * Most likely the password is wrong.  hostapd rejects a
+		 * Confirm that does not verify with Challenge Failure, or
+		 * with Unspecified Failure when it tracks passwords per
+		 * station (sae_track_password).
+		 */
+		if ((status == MMPDU_STATUS_CODE_UNSPECIFIED && len == 0) ||
+				status == MMPDU_STATUS_CODE_CHALLENGE_FAILURE)
 			return -ENOKEY;
 
 		if (status != MMPDU_STATUS_CODE_SUCCESS)

-- 
2.53.0


