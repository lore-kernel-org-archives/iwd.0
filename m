Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797080914;
	b=Yh78yJdxJkn3fxII4ge+BMNR+pcrWLIGSdxUzn7tC7ImUT4Lhm7ONWBaFY1OV6hDAblW
	 SdNqfoemNuktS8vYNF2Z25FRJO3eSiGIs86WsF1oSs3otF4/F4XZILglucdqRBM3sdk7i
	 Wd3eYou4GQNQMWmmET04Q6zLtLwaHhFypatTU3s/rOvyUFaXpEErtKHXwp+EtXiDryzVl
	 ijM0EP5KQqtrS4pdAXP9PXd2gtV0YYRGYms+xayTBqkVYnEEd+S7wwV4lbBFG8PBh9W8R
	 15+PL8vWE0Vgr0yLOHfJk9E3X/oSvIyga4BG/Ls6xjmWLg5EUGF2CsgvgPg5lJkDqrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797080914;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zfpoEYt8DolunWZAIgXeRBmrkF34z1Uz5Q640VqrQnc=;
	b=sUlzulO22cyUZ3fTkpWl10qGBmh86YItmBU01yPDvnnjvrYTJ5xJJdyGt4Kca0HqNffS
	 txPYyrv5+Cz8iApDIu+8KjHP1O4Gx3CdlzoZsdAFzydhko9F+IGWSyvuOb/vn7fD4/MnW
	 1X2tFmDJSovBqj3Qjc7iXLBKwWg5OOP9lWp0Qz+wyvw67czRmYgfhmd6Y64YDyZ2XPupc
	 BrjHEA3ujIJL0sSb6RZCpWsu/DBW6ZwCIOIrhZN2AgcT6KCRVN/ct5oLs9Y/+DqZ3w5gm
	 7yzEHFd7d090e5sHgVb6YUb6QtEVg0W4a6q7H/s5fcJwH4dUCRZTVx5hdgsET712GdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VBWWkWXK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C03B606A31A
	for <iwd@lists.linux.dev>; Sat, 12 Dec 2026 13:08:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VBWWkWXK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797080914;
	b=gwATOpFDtuF3Wp8FOQntFf6a6enUMy3f7Caqcqnd1hsyQB8oh7UVKoaH5MReCWZH1hQJ
	 dg61YfGslgPJdM0P11aSa/oBjdOsl/+Bj8ESgOUVDSUZO4DvA0tAs3Ye4sw5U46ZeKt0z
	 VL7Zb5uNoY3gptGO6mHfZcfpPd+Cyab+Bq3oZWa2TOn12F4buGVqjloJyzKKxmAZaBafN
	 JOdqSsQg/oSobiN9tfMxOABNC0qotA+ydR5kpQ3b9TrVf6kErv5SQrJAFEfLO4NLE/1eZ
	 vDrtOfPLGKMm5wsLWgj8boerx7WZXb3DjLyi9+nPkEK4xQMUxIFgQn6kzKwefeLSxRA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797080914;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=zfpoEYt8DolunWZAIgXeRBmrkF34z1Uz5Q640VqrQnc=;
	b=iTJ1HUdoppCxXHnd2QWtmpJ1axC56g5NRJiFuen9eUO8xs89JDAtLm93MANr6b09qE2U
	 gmsAM5Q7KEUJcaxXHhBOLLYbvYTscuEF4N7bxVCwlzW55UUwW18ZWSrzZMnGJmORRCV59
	 /V7gLiX3mmDjHyJM+e/zIonXfu9H/VIHEB0mqg9GPHDO6IL4aULzdWWau+NqV4HSffyUj
	 YJE+PeVAWHWYCrWYUbgrxHcez0G6+1VXjwcDmfTU3pN6MlQNEMBlgIDeeFDqZFoA1Jm5a
	 2SDix/MB40qmjrMqevCpDBPtpNAYuss4zWLmJGM8vV+DTT/qCCNuSLEUkKvouyTuqCg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 44FCB1F01562
	for <iwd@lists.linux.dev>; Sat, 12 Dec 2026 13:08:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797080914;
	bh=zfpoEYt8DolunWZAIgXeRBmrkF34z1Uz5Q640VqrQnc=;
	h=From:Date:Subject:References:In-Reply-To:To:Reply-To;
	b=VBWWkWXK5fDRV9etFmkECI/f0HDEGdFTsl1ojp7nVLCqithy9Hr8l1FKwqNUWWdgK
	 iinU5yJWdSdZdg4CAnkxRvKSObQtcRY4Yl1ykbP6z5c5MLa6KYvqTq5PQWEEJyKNGi
	 9hx+JwWQ39xjcZCijcng37hudl0VwL3qGR39y7ci2vxzHypEofHqi+sGbSBZGE93vC
	 wZj4u4Q9Cxhz+8jsQ255z8OtmEeXOaj6c/Z2cIvaQxRt6gRRJ8fmgM9hc9ZfM0SYsZ
	 UohGW6kHmy4TuBflUfKwc3S6anlPfFK8ygwKWLJGiUOK2b7CPqtIPSrmfTGLEKvWs8
	 odwGqurxVGEbw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C4DEB52E72
	for <iwd@lists.linux.dev>; Sat, 12 Dec 2026 13:08:32 +0000 (UTC)
From: Joe via B4 Relay <devnull+joe.sudmix.de@kernel.org>
Date: Sat, 12 Dec 2026 14:08:17 +0100
Subject: [PATCH 1/3] sae: treat Challenge Failure on Confirm as -ENOKEY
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
Message-Id: <20261212-sae-ask-again-v2-v1-1-01ca4caf2610@sudmix.de>
References: <20261212-sae-ask-again-v2-v1-0-01ca4caf2610@sudmix.de>
In-Reply-To: <20261212-sae-ask-again-v2-v1-0-01ca4caf2610@sudmix.de>
To: iwd@lists.linux.dev
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797080913; l=1154;
 i=joe@sudmix.de; s=default; h=from:subject:message-id;
 bh=sXGxQpc2CL5loKV1/f+slJxEa6Ft3VQmOZd/Nscrt4c=;
 b=eSr8pAvvq276lSmaMuB0E0Iw5d4o/p6brgs7/b+67GJRVFnilBGI5m/Yd0o+7otAnzeehG1eo
 Jslf1Z6YxShBBJ0tBtEFduJfIra2bN0ht09A225vyeXt1nkPiHmr5nS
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
it has more than one password to try. Both mean that the passwords do
not match, but only the latter was mapped to -ENOKEY.
---
 src/sae.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/src/sae.c b/src/sae.c
index 9ffdf64..c2c0a7e 100644
--- a/src/sae.c
+++ b/src/sae.c
@@ -1236,8 +1236,13 @@ static int sae_verify_confirmed(struct sae_sm *sm, uint16_t trans,
 				l_ecc_curve_get_scalar_bytes(sm->curve));
 		size_t hash_len = l_checksum_digest_length(hash);
 
-		/* Most likely the password is wrong */
-		if (status == MMPDU_STATUS_CODE_UNSPECIFIED && len == 0)
+		/*
+		 * Most likely the password is wrong.  hostapd rejects a
+		 * Confirm that does not verify with Challenge Failure, or
+		 * with Unspecified Failure when it has more passwords to try.
+		 */
+		if ((status == MMPDU_STATUS_CODE_UNSPECIFIED && len == 0) ||
+				status == MMPDU_STATUS_CODE_CHALLENGE_FAILURE)
 			return -ENOKEY;
 
 		if (status != MMPDU_STATUS_CODE_SUCCESS)

-- 
2.53.0


