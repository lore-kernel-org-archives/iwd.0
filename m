Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797173488;
	b=EIyoTUlPprAV/4qRwZ3jYISJdZIbUbs5Mh3V3Cn7P3vNTVXgwTJxHk4kIW89vlxte8wF
	 /iO0vI0WFneaXeaKCSHanlWc4ZPp//QMkN+ivUCvqpn+eQ1sXnls6nYY0EukbWddxBAGn
	 JRZFW1i3iM6zMFwrZIbGv2DNYQBOYwwTLWlSHBFe+hpUsrZC9xw1fqYoeLpOX+z2bppId
	 4K2htST3I23HKnH9/SlOIjKw6K36cpkZsz4r7TSd4koAXJlDFCirCnPmLvgPqHNsSJp6M
	 cxoRog9xuzLOYHyiR4XduLf4CLm8FDGySt7+IpSIIwz9wlaAV45EQU1xSko7AnV/lzg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797173488;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kL3BbQ/ci7jkTG2qgIhTgOdic2dEllYqI+bhLcR95/8=;
	b=d9/Pf5dPJv7xt96Vd3IOqQCJHnDD0xQce9L1nPazG4ylpEgJqkUTDVTcpGOykrNiIGFe
	 Dy0cZbG4Qe9ZCDAmVLwwmbc+pvEJdS22BtGHZeYfImFcTGkpD879uz10VvpCevRR8ghkD
	 k5lCsXu9XCNIQ1aKHhgR2/BTv+X1PLlknK+5mHYeffFuhKjVMitsiu+ChcHsmSyU3LwwW
	 KPQi+24cjQw2mE1k2cJ+JYH1qs1/BDE3Z6aCmLV5BMGOJzvJnDkyDl668XjMC4YcZYs8N
	 BbLAMTa2sD/couooO2s7KnS2HvvFDitVMhPtlr91tixO5/2fvjUkNeLU6w9UVS7ffGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VWb7DgtQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 838A9606A32D
	for <iwd@lists.linux.dev>; Sun, 13 Dec 2026 14:51:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VWb7DgtQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797173488;
	b=dstA4tAD0Tl2S8RwYwyHDc3dKEcz7DNP7zMMhdPfYwgcjjVPMGbHTH2UkI8bdfcGh5x+
	 q9ToxGflDpXZJKiXbDdZaQY4MEan6mdoB0MgBORdKmKSpS68gOuKJpN83rlWn+Zz3XwZO
	 lWy/Ez6bz7FJIO7B23DA/g1hOY4bLYfp9i8PbCUYIC/J0AW5Zmt9blnfYp/1lRQtQCi0p
	 bum5vnS2uI2yybJt/W31Z5SB2oaRhz17Wq1diek7FIbxFUN2T1aJzLL7CosOP+Xqp33pn
	 5tXKzxaAk5bmHKOiVRZc5OJoJ1xqXL6zxcmpdIiEGxKhPJ8gpIIIsOnYC6G1JD8YKLw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797173488;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=kL3BbQ/ci7jkTG2qgIhTgOdic2dEllYqI+bhLcR95/8=;
	b=F7pVBvrZU/em87JIHy0nMlU5uqMeEyfOeKNmjZwT6ZBLX0xUnyaCIzovPKiQ+eCv8PDK
	 m+Dr7BnC/JGfOlt66gqInGpESXXzYyDOUkFKAv56LwLcjeWnfEninyOMnOtyvmHDQuQY2
	 hg6p/CY9N/+0O8BQCL8VH20AOfu+ge4H3WK4t0z4UAXDvX2TTuz+b4lT9NfGQx5o42f+g
	 doOwWz2beefCV/daV56wn7SuSKT4ivu5SK5iBykHXivYaryA9thXklFRkiHbAEteQ/QgV
	 SrSjNJ1qQfS8DiOu1GU25t9pKVOL7BNGy4+BiyszTom0G3lMP5tvIogYJg+w23996ZQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9BED51F01567
	for <iwd@lists.linux.dev>; Sun, 13 Dec 2026 14:51:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797173488;
	bh=kL3BbQ/ci7jkTG2qgIhTgOdic2dEllYqI+bhLcR95/8=;
	h=From:Date:Subject:References:In-Reply-To:To:Reply-To;
	b=VWb7DgtQtfcgx1dVRVR5UCSgIWQyU8LWRhqIlTK6rMZ/+LougrKUPqYK6SzNl/RgO
	 GeK3ZMXBigIRvCEQunKqAt6/YYVKCip2y+ibvnE6fc6HKnAsp+6cUQj9h/WXpSYztx
	 IMDNEsg5bY9BbyQRGXlYidTqVcQxJ4IMkecawIpgj5WUChJsaNc9VDGAnA1I2YgFU6
	 gpnV6BhKniso+vu5RI7+ZZ71Ilh35114oL/XGDISjJ0HaIQ+4LZfPJfEcCEpLt1pNh
	 yq44ftM6sG37SPVvUoN8hQpTExuHklr/LU3ZDUXslPKllN9Oxl9PiBwlF18SJVb0cI
	 mpPCZ9wRf3f8g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F166D5352E
	for <iwd@lists.linux.dev>; Sun, 13 Dec 2026 14:51:26 +0000 (UTC)
From: Joe via B4 Relay <devnull+joe.sudmix.de@kernel.org>
Date: Sun, 13 Dec 2026 15:50:57 +0100
Subject: [PATCH v2 6/6] auto-t: test SAE password change, early Confirm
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
Message-Id: <20261213-sae-ask-again-v2-v2-6-0867ff984377@sudmix.de>
References: <20261213-sae-ask-again-v2-v2-0-0867ff984377@sudmix.de>
In-Reply-To: <20261213-sae-ask-again-v2-v2-0-0867ff984377@sudmix.de>
To: iwd@lists.linux.dev
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797173485; l=1446;
 i=joe@sudmix.de; s=default; h=from:subject:message-id;
 bh=uWrxns29JVj/slrSOhi/tI1ybPI59u7TdwmP4e4R7yA=;
 b=frX8QmbjlVHjEy3xtQOCfu6gq09aQ9IBvVOdWhnagg1QCDJwCQcvlnrzfqUZF7j4KXKT7KfAo
 cJbUE218EHqCYyhFoP5OOlO93NzU+/fDQW9Sf1hZrpC7h7XBUUUnXrg
X-Developer-Key: i=joe@sudmix.de; a=ed25519;
 pk=vaX11uVm57me/1N8otNmzMMnsE+f0U3/Hi9TCPbnvZM=
X-Endpoint-Received: by B4 Relay for joe@sudmix.de/default with
 auth_id=1151
X-Original-From: Joe <joe@sudmix.de>
Reply-To: joe@sudmix.de
Content-Transfer-Encoding: 7bit

From: Joe <joe@sudmix.de>

The same with an AP that sends its Confirm without waiting for ours
(sae_confirm_immediate=1). Its Confirm does not verify, and its
rejection of ours never reaches iwd. HostapdCLI.set_value() needs a
default in the config to restore, hence sae_confirm_immediate=0
(hostapd's default) in ssidSAE.conf.
---
 autotests/testSAE/password_changed_test.py | 6 ++++++
 autotests/testSAE/ssidSAE.conf             | 1 +
 2 files changed, 7 insertions(+)

diff --git a/autotests/testSAE/password_changed_test.py b/autotests/testSAE/password_changed_test.py
index 346fccb..259edc4 100755
--- a/autotests/testSAE/password_changed_test.py
+++ b/autotests/testSAE/password_changed_test.py
@@ -56,6 +56,12 @@ class Test(unittest.TestCase):
         # The AP rejects our Confirm
         self.validate_ask_again()
 
+    def test_ask_again_after_unverified_confirm(self):
+        # The AP sends its Confirm without waiting for ours, which then
+        # does not verify
+        self.hostapd.set_value('sae_confirm_immediate', '1')
+        self.validate_ask_again()
+
     def setUp(self):
         self.hostapd.default()
 
diff --git a/autotests/testSAE/ssidSAE.conf b/autotests/testSAE/ssidSAE.conf
index 4ec254a..0faa4d8 100644
--- a/autotests/testSAE/ssidSAE.conf
+++ b/autotests/testSAE/ssidSAE.conf
@@ -9,3 +9,4 @@ sae_password=secret123
 sae_groups=19
 ieee80211w=2
 sae_pwe=0
+sae_confirm_immediate=0

-- 
2.53.0


