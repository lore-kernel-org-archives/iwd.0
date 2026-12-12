Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797080915;
	b=azE39gk8kU6i3vR38vNC3uo83+8oP3qZwooi3p9Ezt2G66X8BNT4cTS2n1xTGJ1eyzNR
	 oA5nYxE+YZusPK0FIYj1H6pvT1P65YFTQEJPYgh5SlMPDFlVvRKYI2hVFGNzoQ8e3Vc1M
	 CmJKInpGcLlAhgCXj9yXnf9t68K0YFxO8+wrtpoEF5OVcTnAdu3CEtnWlE2R3JEbtaHIb
	 1BsuzSQAe6RSJSCFxozC6HzTaghX45u9CnEXh5TT/smEeYDQl5mSOjVCy+HIDXm0+5YcU
	 qSja6RMP1A4KlYXbylAx1lJVTTuGDIRqfsBGqtfAgIHwXjKcaoTSM53MpTAeZJ6HVbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797080915;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fOMFlnE9M6LF95ZiIM8xHREvywBntB9fmXSoHYk1RvM=;
	b=m8Un1m/kGD3DWMhmmZjkN/1SiUD+zPpF4YTZAYQnmMg4fJW0072vTTjQgCOFPrSd2QPv
	 TGBXCyTz46ujOnfIZhI3SgIWId25JYEPgDd+W1syzwiEqSq/ZBMr3gDHd9d1mVChTsRKb
	 pC9MvC9JsmNOSPUA3NfWTqMCoeBKMGlmv3cZq2EdSuKBhDrf2v3Jg7R58ko2Wt1MiVxqv
	 O4oKmOjhKJcd/PVU78TwsVjpI/5UFhL8RrcS7icU1Ejv4v3Bew4x/oCbBbLytk+lCfwhr
	 yvFN/9mAM3TCx0GvlkyTI79x2P75uqWKxkXxOYiUozJpkw3dhb7MsmGsskjKs/xPT8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TvkeKlio;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20649606A31A
	for <iwd@lists.linux.dev>; Sat, 12 Dec 2026 13:08:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TvkeKlio
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797080914;
	b=sJsxc+Q1KdiGIZNPOXD4ruIPSBrIi9C3P8J6zk66lZali0MyTDrJYcqhSNVVISYvwPGt
	 DhuYSjYJtX8uolIO2OJFlC9uP+kEoMxy1OOw2hr+9TQ/hhWylIW3m12IpcwchfVqYT9Lr
	 hV1dgzVgke1u/m1inA0gU7ZE/r5rm5gfzDI6W0VlbZRgUAr/ZPlMeHirvlyXgFEvMWJro
	 nAdb3IVrbFFw04SzILhK6Ya0dcFytMdrCDMCSxZJGFJbYENRTfAEn74+FH/XJWw/vWC/n
	 Ri1LGorijNP8gatqENWxXzgO7ld9pR/BFu8T5oz5vI6oEc57GAMcGHnhUjl3fihhlSA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797080914;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=fOMFlnE9M6LF95ZiIM8xHREvywBntB9fmXSoHYk1RvM=;
	b=OKQkf26nuzTM8dIJ/XT5tVwdakfsJD1Jtd0sPHPXK9xsJ0fmJSDUHNb1hNbLK21aZgYn
	 ciKU5+2Ad3tZnP8jHIUPwyyqYmn1jQSa2IzkqNEhc5tOnZIjkpRgqNKEyfkYXoFL2odfn
	 oj2BRbl07TwMceG+INQIcdygiIwl5OBFC/dq3UYoET6ec7fW2rU5ZUQiWqUJFISOqG0PV
	 aVxXAxWRuRsmT1NH8q3+Mb2jYRBDfWcbUT/7Jm01Hf6mSXZHGfKH+GkRFC9isMT0GUZkH
	 UXU5tu7v+vRiMkZp4l6r+dZ5KUOPPa1j7F/eTf6mZ8+CbP0rxb6wpBVj3cIKvusVocg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 77C7B1F01564
	for <iwd@lists.linux.dev>; Sat, 12 Dec 2026 13:08:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797080914;
	bh=fOMFlnE9M6LF95ZiIM8xHREvywBntB9fmXSoHYk1RvM=;
	h=From:Date:Subject:References:In-Reply-To:To:Reply-To;
	b=TvkeKlio0aTPHmI0lM+sUxqEkMr2eN8MW/SHmqSiQV1JslQrrzD17tNRam3ytfuku
	 0V76+f8hjSRL3p3j9mPfDFjXNCisRzpkhsPi4Myz6+kppgWIMcIxZrXOc0gXKwPLOa
	 YMl4k++0MLg2tyn1COeo5dDopt+1LJ689LYJQsKKSJsEBsvsEyVGCZT0qZNhO7LCXz
	 Zc1DuwlIv3aQaMjRG/aU2/L3Xc7pKXZTMCxsFSUqSVu8D0RogCu0vyG1uSsomc/7Fn
	 Ljl63TmPN9GuiolpvVqkuzMeh2Qew1UPFkF5L+7xjzIW7lnYWOMjjJW+wTTVn17+g3
	 E3sYcXpXbwn8w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 04FCF52E7A
	for <iwd@lists.linux.dev>; Sat, 12 Dec 2026 13:08:33 +0000 (UTC)
From: Joe via B4 Relay <devnull+joe.sudmix.de@kernel.org>
Date: Sat, 12 Dec 2026 14:08:18 +0100
Subject: [PATCH 2/3] netdev: handle SAE -ENOKEY as a handshake failure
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
Message-Id: <20261212-sae-ask-again-v2-v1-2-01ca4caf2610@sudmix.de>
References: <20261212-sae-ask-again-v2-v1-0-01ca4caf2610@sudmix.de>
In-Reply-To: <20261212-sae-ask-again-v2-v1-0-01ca4caf2610@sudmix.de>
To: iwd@lists.linux.dev
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797080913; l=1428;
 i=joe@sudmix.de; s=default; h=from:subject:message-id;
 bh=jmPhgC3m/zKJ+R1UTLF+AGaMDKNnO0UviF3m4SslyDQ=;
 b=h0BxieH8/GYTo0M6tHZDivv/bOzgoNDdHhIzPjSrwe18XwmmnuWPvSBp1RQF23BJdAjimuX6r
 +jdtY2XvgZ9BptbDFjJJMTaxSOGVU6agP30B50L55Fz0AePTVZGFFTt
X-Developer-Key: i=joe@sudmix.de; a=ed25519;
 pk=vaX11uVm57me/1N8otNmzMMnsE+f0U3/Hi9TCPbnvZM=
X-Endpoint-Received: by B4 Relay for joe@sudmix.de/default with
 auth_id=1151
X-Original-From: Joe <joe@sudmix.de>
Reply-To: joe@sudmix.de
Content-Transfer-Encoding: 7bit

From: Joe <joe@sudmix.de>

When the password of a known network has changed on the AP, the AP
rejects our SAE Confirm. This was reported as an authentication
failure, so station did not set ask_passphrase and every later
Connect() used the saved passphrase again without asking the agent.
The user could not enter the new password without forgetting the
network first.

Report it like a failed 4-Way handshake instead, so that the next
Connect() asks the agent, as it does for WPA2-PSK. Autoconnect does
not set ask_passphrase and is unchanged. Rejections for other reasons,
such as an AP without room for another station, happen before the
Confirm and are not affected.
---
 src/netdev.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/src/netdev.c b/src/netdev.c
index e639a1f..7d831db 100644
--- a/src/netdev.c
+++ b/src/netdev.c
@@ -3189,6 +3189,19 @@ static void netdev_authenticate_event(struct l_genl_msg *msg,
 					MMPDU_STATUS_CODE_UNSPECIFIED);
 			return;
 		}
+
+		/*
+		 * The AP rejected our SAE Confirm: the password is most likely
+		 * wrong.  Fail as a wrong PSK fails the 4-Way handshake, so
+		 * that the passphrase is asked for again instead of the saved
+		 * one being retried.
+		 */
+		if (ret == -ENOKEY) {
+			netdev_connect_failed(netdev,
+					NETDEV_RESULT_HANDSHAKE_FAILED,
+					MMPDU_REASON_CODE_UNSPECIFIED);
+			return;
+		}
 	}
 
 auth_error:

-- 
2.53.0


