Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797173487;
	b=jFCG+l+cZIKUvK8BFA9Re7Cs/5+ZiUNCd8UFvYr85nKcwlLvc7LV0yB/kHmGa0TXAO9K
	 gGGtum7WXIqnvr8oMxJqThkMOR7fTTGdOv4iSOUcJwEH03Nh+kDVNpDmpDsDslSE2ZUwJ
	 f2kLMjezz0/pZaNfNwCDOQb635sMIIxq3F2Uj6zvqpiM69xLRrm0URXaP5jMMhf7B1YR9
	 cSonIE7LV/bgY42eVQPsZ5JLEBPbt0MwY4U/SMxo0QN87UQ3LNRlbakSx75JhH1wAgUFN
	 fdUFwfbxlz5V87ttfLNKso0a15az7d9JWaj/8BrSjzBZAI+c34ZJTqZKnq4+OObJ/HA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797173487;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=oxCUFH8xEzgx0WIlELjRk/LBkKF4xCpZPu7glp4gGqM=;
	b=ehO89I94FKUQoGe5ZEe1vOEomc393GdGy0oSGf5muKVviziT3oXhxGb9V5CA4FmTR0Tp
	 RAkuV1HOj3tzZYteEL2BNiiZdNA2x2Y3PD+c8UCjKdQkhXyq7g1PvbEFLfS74zbj9OXV1
	 wtymglnMiOOr6VgKknxfPzT0LixJl7k743W8p9VwiBM9L3koGUw9tDejoa9q2A8wttkeB
	 P7cO0oIzt4PVPjz4cGFDKRlwm7VVdwN0BVuzFLX9VVTKKtZZGAg/mMU2pm2tWtfS9vvho
	 BN06PY7j8tgOmJ0jB/t+ZVU6PvqSc1XpKwocIYTtjXX0netoxCe95twjeK0+wNVZtVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XuLcl94u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF6AD606A32F
	for <iwd@lists.linux.dev>; Sun, 13 Dec 2026 14:51:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XuLcl94u
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797173487;
	b=lTFVVyNzNOHIQzFrCwWnqTbljjYD0gvpWvWAT5zc/yTa6jdq28jzB4y3XaLChqZW/vqp
	 oH/PfZU82wy8u+lyltgLA53PEHKp6kkiAWN537vIWak8CRgLMBNowh3QAIvFoDSeCnXR0
	 +jWobM1CDlbyXAtLxQAToavbeRNmVWFZMpImohMeGKaRZkMxyUOb6kd+jjo2Bp2x9nWCQ
	 Edf9KP0+/ua2Nui2jHLIQ4YfG4NR+D0rYHJgbYhIXjkozkE3L978PKZ1AZ6Nuq4+kXuBA
	 jAMnDDfAQFsn8oIFvVibLE6hBD0ZJmUkAWD7y0sxh+SHQzv2NiulYaEEFVws/yRkPtg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797173487;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=oxCUFH8xEzgx0WIlELjRk/LBkKF4xCpZPu7glp4gGqM=;
	b=kgJPWeVE7fh3YhqfiCl5WNP7AkSRhiWCawoWZ3xT+gTvdQ3ut+25G0sJoOveKIsQV0oP
	 LrFD/mSspLYYk/1LT4g3NJswOu3mOytzS15Ym1QQcX2XbjKgOXpbjus8WnV2O1AUDUn2n
	 eFU3nkrjRN+gvDK6XarjxnkLJcB7gvHA7Jjy0dJaDiJi/Yz7cJo31+bpV3mUvZBM54COE
	 64omHeKgH89Vjytk9EtWfRj1n8e8LxYIh0ma9tsQqV9ENcJeNPjAnVutx4J/ijDUNg1Dw
	 RzHG7CD7UMdfElVPbJU36FW0Ziy9juQG3b/uE+QTB5b5voS1UtpN6hWQHXSbSqF+Fmg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 102B91F01566
	for <iwd@lists.linux.dev>; Sun, 13 Dec 2026 14:51:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797173487;
	bh=oxCUFH8xEzgx0WIlELjRk/LBkKF4xCpZPu7glp4gGqM=;
	h=From:Date:Subject:References:In-Reply-To:To:Reply-To;
	b=XuLcl94uujxe+2+5DbK5V0bvUWM+DJGbziMXItUNPCFQ3Q0PMPXR956+xzpF3rzUh
	 85QIlFX8nthI0GU/agadS9jxNLLjgU1ZBUw28MmRjHSYt1w9iGNgmIBVwSqtxHhAtt
	 RjvG86qY8dhc/2G8RqJQvYwsrAle/aEePBuMhWkiD01G8QJvy1Fw1Ial/1WaWsG4Pi
	 c2rdPWzLFFMvooS4bATMDSk8+MT8nNKg5DTP9o470TlF+og7V+3lPQbOwC+GQ2Q9wD
	 +UdSWQgTrsTAPbz5euwkVaxF/EJ5/tiHVk/BPK81bhuOgZ8Cg85wGYDTf9WJ9xxYUC
	 Qq6Iv9NQU17aA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9352C53526
	for <iwd@lists.linux.dev>; Sun, 13 Dec 2026 14:51:26 +0000 (UTC)
From: Joe via B4 Relay <devnull+joe.sudmix.de@kernel.org>
Date: Sun, 13 Dec 2026 15:50:55 +0100
Subject: [PATCH v2 4/6] unit: check SAE results for a wrong password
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
Message-Id: <20261213-sae-ask-again-v2-v2-4-0867ff984377@sudmix.de>
References: <20261213-sae-ask-again-v2-v2-0-0867ff984377@sudmix.de>
In-Reply-To: <20261213-sae-ask-again-v2-v2-0-0867ff984377@sudmix.de>
To: iwd@lists.linux.dev
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797173485; l=2913;
 i=joe@sudmix.de; s=default; h=from:subject:message-id;
 bh=T/XzNI/srdIhwZ0YU4SinzhyDZzScqt8kdp6/rwcPw4=;
 b=EMvNYDGx1n8lYCZsSHhmAUNxpncQ1WJDvpCk9vjZFcEi+TmZy5bNC9H64cJk5JO4QVjqogpjp
 vD3DczLqqlmB+ozvkIAWL0BHzb9yjSusrk0CS9I13od2QarDeV9nwu0
X-Developer-Key: i=joe@sudmix.de; a=ed25519;
 pk=vaX11uVm57me/1N8otNmzMMnsE+f0U3/Hi9TCPbnvZM=
X-Endpoint-Received: by B4 Relay for joe@sudmix.de/default with
 auth_id=1151
X-Original-From: Joe <joe@sudmix.de>
Reply-To: joe@sudmix.de
Content-Transfer-Encoding: 7bit

From: Joe <joe@sudmix.de>

test_bad_confirm ignored what the station returned for a Confirm that
does not verify; it is -ENOKEY now. Its check of td2->status was
always true (the status is never written) and is replaced by checking
that no association followed. Add a test for a Confirm the AP rejects
with Challenge Failure or Unspecified Failure.
---
 unit/test-sae.c | 44 +++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 41 insertions(+), 3 deletions(-)

diff --git a/unit/test-sae.c b/unit/test-sae.c
index 00ac5b3..fe525dd 100644
--- a/unit/test-sae.c
+++ b/unit/test-sae.c
@@ -456,10 +456,13 @@ static void test_bad_confirm(const void *arg)
 	td1->tx_packet[10] = ~td1->tx_packet[10];
 	frame_len = setup_auth_frame(frame, spa, 2, 0, td1->tx_packet + 4,
 					td1->tx_packet_len - 4);
-	ap2->rx_authenticate(ap2, (uint8_t *)frame, frame_len);
+
+	/* a station takes a Confirm that does not verify as a wrong key */
+	assert(ap2->rx_authenticate(ap2, (uint8_t *)frame, frame_len) ==
+					-ENOKEY);
 
 	assert(td1->tx_assoc_called);
-	assert(td2->status != 0);
+	assert(!td2->tx_assoc_called);
 
 	handshake_state_unref(hs1);
 	handshake_state_unref(hs2);
@@ -467,11 +470,45 @@ static void test_bad_confirm(const void *arg)
 	ap1->free(ap1);
 	ap2->free(ap2);
 
-	/* sm2 gets freed by sae since it failed */
 	l_free(td1);
 	l_free(td2);
 }
 
+static void test_confirm_rejected(const void *arg)
+{
+	static const uint16_t statuses[] = {
+		MMPDU_STATUS_CODE_CHALLENGE_FAILURE,
+		MMPDU_STATUS_CODE_UNSPECIFIED,
+	};
+	struct authenticate_frame *frame = alloca(
+					sizeof(struct authenticate_frame) +
+					sizeof(aa_commit));
+	unsigned int i;
+
+	for (i = 0; i < L_ARRAY_SIZE(statuses); i++) {
+		struct test_data *td = l_new(struct test_data, 1);
+		struct auth_proto *ap = test_initialize(td);
+		size_t len;
+
+		len = setup_auth_frame(frame, aa, 1, 0, aa_commit,
+					sizeof(aa_commit));
+
+		assert(auth_proto_rx_authenticate(ap, (uint8_t *)frame,
+							len) == 0);
+		assert(td->confirm_success);
+
+		/* the AP rejects our Confirm: most likely a wrong password */
+		len = setup_auth_frame(frame, aa, 2, statuses[i], NULL, 0);
+
+		assert(auth_proto_rx_authenticate(ap, (uint8_t *)frame,
+							len) == -ENOKEY);
+		assert(!td->tx_assoc_called);
+
+		test_destruct(td);
+		auth_proto_free(ap);
+	}
+}
+
 static void test_confirm_after_accept(const void *arg)
 {
 	struct auth_proto *ap1;
@@ -892,6 +929,7 @@ int main(int argc, char *argv[])
 	add_test("SAE malformed confirm", test_malformed_confirm);
 	add_test("SAE bad group", test_bad_group);
 	add_test("SAE bad confirm", test_bad_confirm);
+	add_test("SAE confirm rejected", test_confirm_rejected);
 	add_test("SAE confirm after accept", test_confirm_after_accept);
 	add_test("SAE end-to-end", test_end_to_end);
 	add_test("SAE pt-pwe", test_pt_pwe);

-- 
2.53.0


