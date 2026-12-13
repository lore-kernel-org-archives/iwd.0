Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797173487;
	b=fWxCqsLHNcL17fJ+2KfgkBXxhwHQnLjiZSH0YgCGw9hw1oc7yd9FmbKUsStwLhQGpzci
	 hBJJb6fEbFqi88K/xOcKmqIOqTv4gKK8FL0zuQeHWBu1XDl9/1/FTIt0yb2z10soeueQK
	 um3nngYJ24+JiXkY6Yqweq1umSQHp4pMJ+yHLaMqAyoCP0aWwduf2Nke1uqQ39A96ZLPl
	 eQEoBPtVTce+cIKjXR1oBSLHKVDX1MK8tU6R+/NItp5BXYpmTDu4iCbjohHCNFmemYAzc
	 k44AJpxIiozadTNkcoQ8o74Z+iuvT6f+WAPQEETclZLJManc3UxXT/jLTAPIGyxGSrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797173487;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3ciF3tmqb7WYQRoHvSQcTbrptGrpqlwideVQTI8lHcE=;
	b=GZRa/42rsRZH5rs7jPs9kdmVpFQy9CgrjWDpGKBEnsl0d8fHs4jLedDmxK1EWyzs1c5H
	 v7BjYmWTiOUcaLHRaWvBoDWzR44rNq3bY2jtYn/pmD4juqytsHqQVKsbTtt6yNQLTSSeB
	 EUXPxUxwaoIp7QlclIHgwpRIUmqXQ0DqpYcUMWynr75NIXURHrpG1/lObTa2g6b2XF1Ep
	 T3AkRiDdVKN59LjU5Ylsbq1YSSv6VUPYmWOQUARZ8dsRwjlfsu9BeP8xqaftkZ+7RqJyF
	 5L4CWKRu+Bb9SvJUgu5Qn56iL9+ruuh22VmtQjRYA79CKiXCyQyOHRoJh+OFKHTcnlg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UW7UQviZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD53A606A32D
	for <iwd@lists.linux.dev>; Sun, 13 Dec 2026 14:51:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UW7UQviZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797173487;
	b=i42OMqd8Rg6Clj7Xw4qpUyOfGc8qs4YTRuVKct7KhEjBgIRpxD08VtgP30uC+5RIFhZb
	 VUpCr6W+eA+YQGwrOJbQJ7Y91csREkd2bK6DUsQ/WKc/3bIP5WpRt8bUD2+a0vJcFcasE
	 WPTO4LKOAYgKorRMSAYdgjXaYcrN1hEIamcYKBM/Ram+TmpyuQpkWQfdJ0GnWVzdrtTrG
	 muSBalIYl9Be0EC7oQDs/OBnxjWpwatp22PGon8AlOooLLSupvkklYgjkt1gNrWwKKPTR
	 0suW3iR5hy9wI/VDs85rb8+B+OlYQudZy+Ard7dx+/QJReBbCXGws4tAlykkSWceC2A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797173487;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=3ciF3tmqb7WYQRoHvSQcTbrptGrpqlwideVQTI8lHcE=;
	b=G7ov+EbVXpGPVTkR3vmyQHGIsNOI5NK4wydQ8rE/pyVPSc8N3depZgUUgQ0tev4reL64
	 Dy4gj7ZXsPy0Bv78DFBWa/nBNiUXGB1oQqCVd2DVkd/y/K+awDRjwg4k2Mkr36NMQR+dr
	 BMANaPA34pbsHakHuNZcJBrgVu6txDrELRKbKwkDQ4lJRjn1P9fGezCrMXKc79PP08q9s
	 29+91gnI23MqY7oSbSbCXBrzXczPXdonbrfDttHmjqLPNQPdNYkW0Rgz3y+tSQDr0yQem
	 S2uIndt4d+KlJMNxGgg9h4f6oJrB3pYM8m2t0m0T48LYL/6TUnHQn0BQuxgNhn6Klug==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D665B1F01565
	for <iwd@lists.linux.dev>; Sun, 13 Dec 2026 14:51:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797173487;
	bh=3ciF3tmqb7WYQRoHvSQcTbrptGrpqlwideVQTI8lHcE=;
	h=From:Date:Subject:References:In-Reply-To:To:Reply-To;
	b=UW7UQviZ0xiqB+nROGMGgcIr6FxQny18IYHmDJ1Rp04o0d5fEG3surmlqvHXfVqdO
	 oQAS7hGMukuqsSvE3YqKFzbkFwSPZwI62GPKyG+H/xKwYE0/KEhrHAmDXnXmoKKRtI
	 9CFo3hib9vg09B9r3FtxJt3ZJuVdGnuJd3xhDIynBPbtdL0glWiK1RcX7lEykRMJw3
	 kFwR6pp+bOpfsHo0glo7HlFRz7mAjJwgKDKsTjXkvVn7pWthcalYlgCvTAwEboaKmf
	 uFRrphocTxsJgeGjZ70EMJ2z9hyN++w/kZ/O2bv20NijX2LlnDda5KI8jZP1rBN6+f
	 RQVU1pvha2U6Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6563653522
	for <iwd@lists.linux.dev>; Sun, 13 Dec 2026 14:51:26 +0000 (UTC)
From: Joe via B4 Relay <devnull+joe.sudmix.de@kernel.org>
Date: Sun, 13 Dec 2026 15:50:54 +0100
Subject: [PATCH v2 3/6] netdev: handle SAE -ENOKEY as a handshake failure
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
Message-Id: <20261213-sae-ask-again-v2-v2-3-0867ff984377@sudmix.de>
References: <20261213-sae-ask-again-v2-v2-0-0867ff984377@sudmix.de>
In-Reply-To: <20261213-sae-ask-again-v2-v2-0-0867ff984377@sudmix.de>
To: iwd@lists.linux.dev
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797173485; l=2474;
 i=joe@sudmix.de; s=default; h=from:subject:message-id;
 bh=9OQEP2RvYsHukVMTVr+1VvUl599f3Tp0AN6TdlwLZ48=;
 b=OmnJtZwR+Sz9D/JR6gFXdBihGNBZd89yKla/TTQKHJLMYfbzehQHlWK/kHgPhe+UGSfkFaAKD
 PODBR3eVdQGCr4VMGJbRVYvzB7jFc4YMUZCQKl3Bcqw7M+zGoECriR1
X-Developer-Key: i=joe@sudmix.de; a=ed25519;
 pk=vaX11uVm57me/1N8otNmzMMnsE+f0U3/Hi9TCPbnvZM=
X-Endpoint-Received: by B4 Relay for joe@sudmix.de/default with
 auth_id=1151
X-Original-From: Joe <joe@sudmix.de>
Reply-To: joe@sudmix.de
Content-Transfer-Encoding: 7bit

From: Joe <joe@sudmix.de>

When the password of a known WPA3 network has changed on the AP, SAE
now returns -ENOKEY: the AP rejected our Confirm, or its own Confirm
did not verify. This was reported as an authentication or association
failure, so station did not set ask_passphrase and every later
Connect() used the saved passphrase again without asking the agent.
The user could not enter the new password without forgetting the
network first.

Report it like a failed 4-Way handshake instead, so that the next
Connect() asks the agent, as it does for WPA2-PSK. Autoconnect does
not set ask_passphrase and is unchanged. Rejections for other reasons,
such as an AP without room for another station, happen before the
Confirm and are not affected. This covers SAE done by iwd through
CMD_AUTHENTICATE; with external auth or SAE offload the firmware's
connect failure is reported as before.

A forged rejection or Confirm can now make the next Connect() ask for
the passphrase, where before it only failed the connection. The same
is already possible with a forged Deauthenticate with reason 4-Way
Handshake Timeout during the handshake, and SAE does not reveal the
password to the peer. An AP that derives the key wrongly because of a
bug would also lead to a prompt instead of a plain failure.
---
 src/netdev.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/src/netdev.c b/src/netdev.c
index e639a1f..6e3dbb9 100644
--- a/src/netdev.c
+++ b/src/netdev.c
@@ -3179,6 +3179,26 @@ static void netdev_authenticate_event(struct l_genl_msg *msg,
 		if (ret > 0)
 			status_code = (uint16_t)ret;
 
+		/*
+		 * The password is most likely wrong: the AP rejected our SAE
+		 * Confirm, or its own Confirm did not verify.  Fail as a wrong
+		 * PSK fails the 4-Way handshake, so that the passphrase is
+		 * asked for again instead of the saved one being retried.
+		 * After the AP's Confirm (status 0) the kernel considers the
+		 * authentication done: deauthenticate to drop that state.
+		 */
+		if (ret == -ENOKEY) {
+			if (retry)
+				netdev_deauth_and_fail_connection(netdev,
+						NETDEV_RESULT_HANDSHAKE_FAILED,
+						MMPDU_REASON_CODE_UNSPECIFIED);
+			else
+				netdev_connect_failed(netdev,
+						NETDEV_RESULT_HANDSHAKE_FAILED,
+						MMPDU_REASON_CODE_UNSPECIFIED);
+			return;
+		}
+
 		/*
 		 * We have encountered a fatal error, if the kernel wants
 		 * to keep retrying, tell it to stop

-- 
2.53.0


