Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797080914;
	b=CqIuEAk6893l0TkDm6fEq9EXdHI1lq4baJXlUUaBPogDVGchHz8AoGvcPCERw+5T5nAC
	 H5AhSsfwmHs6EpuKcT3JUyC4OJ3ZoRSv+wUJewju0+qHekMBdHgbeXPGhX2ejkRP4wVT1
	 hsXpjamYqBPLGTKGIW3Bt7vdncTDCJ/NkomoOBT4IBnSSY49l/2Mq2ceu2k2d6j0VvaRu
	 ihSf8+QW6JRKRdLgNficc3erxo9+ASKht+vhA1Swg1G8NgApXsAhbz0JFot3gye9Ibgpt
	 r2kOvu2qwTaDNbbggAO8bsXQNg5523vBJnH3IHpE1vvrh/lu6Q1PsspFm3F5AWAORrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797080914;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TstYseunm6/Fw+9pAVdIGzjY8elZ+F3bzSC3IC2Y0Zc=;
	b=1l4+VaauYt/+QYJaEDztPqMrjgAKCrsLKy5jBEBTS/9nDawh5xIjlmlCWOLYxPBE8rjl
	 sJBOZIOPWUqsKbjSqsKPXHbTYhWZiaCR+9S7jHKS0Ku5EU62gZcyXQ3xr0GmYyqrEbQYI
	 1aq8KNBuCbFv0PAO3Bt3zx8ASxQZR+h5Iwrf9ds5hqcaGMf6U3+apoeard1SBKlYSO71G
	 qybAbOZJY/KeUb80JadwFDNuIXDOhsjO+nEJfF3NgFMYXy72qOE+4xNJIwLRn5+AaSoQH
	 qeMP9pI3JDeh7f+oDtM2PsSl6nBEM5cRSjiYQxg6JygNIRYRLw3RMKjM5kviynGJ4OA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lwLKLNRu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69115606A327
	for <iwd@lists.linux.dev>; Sat, 12 Dec 2026 13:08:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lwLKLNRu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797080914;
	b=YmcqXO7DEWTA7/fN5wgJgG1fZtvxXMESZj7uVoDJL0Cma6eS16vpyxV5MQI/X+QahqTw
	 UX8ZMvqC5PQes/prPBzYVOksxH8ay0T1krZoBTb9mHTWSuKrBEZBRqfXs8a9p3lr4Bt02
	 SNfpfBt00ZrexSSubeyEr1IPDNrKltj3U5Q3WLTvZMul494JSI5MzdeaoA52W7v2odnIc
	 r4r4GNZCdl6MIErfOtMc5ulJ+8snC0v6DRNn4Eh2TH1JilsV3h4jLOFd+Q8zCW2aAKZpY
	 HyBCuO5Q95nEyS996Z4q8fG9p27eGFEgGd7UmYNKxIcSGIv5wMbcApPllMoev+vR1Sw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797080914;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=TstYseunm6/Fw+9pAVdIGzjY8elZ+F3bzSC3IC2Y0Zc=;
	b=uTd7PpEH6mDQChaGuoRCtACjfvQgFqppkw5hst2ZdLQ5O4EjpNUpBD2t9neysUfq9UpN
	 7aZoJeY1NeLiih66Q1w3WBD8tN47fIJ/L4Ct1hlCCSEMjkcwH5XViybjkpC3/VVy50cx6
	 PVwE1AXvP2QFCmOyNQ9qssCM/5tffDi3126XFrE7u+NQMC24ki0V4rXv4SBm31HtwUBTB
	 2/zm9pn1Z8mdE2RUj1VSRTn+uNurRGEEThoyILdhi4cFwRG1DOb99dw6ZZge0wQ8JZhg/
	 IQXCwkY0XFJMIBP/2NTu+kJ/ODWOo5Q/Y2KavvC477BEqytEMArpE3aQwgsvwScCFfg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A7BE11F01565
	for <iwd@lists.linux.dev>; Sat, 12 Dec 2026 13:08:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797080914;
	bh=TstYseunm6/Fw+9pAVdIGzjY8elZ+F3bzSC3IC2Y0Zc=;
	h=From:Date:Subject:References:In-Reply-To:To:Reply-To;
	b=lwLKLNRuI6R6b9PZRLA9kYE6/pIOPnNRlAU+FxZkCrKW8T67tmpxdZYmQnkpmhlqt
	 yLWXpdjglIyjp77j7eHoBfdVsVQ/uYU7c1TiWWxX2u7LCVD4ZqvqEBuWC5gONVwzc3
	 HVKi8JXIUl7xPzl+8NnxcOEAndufjNONOOpkMj9qQsVA1oMH6GcsajFbDk96XcrjxQ
	 EfSMxts7yP5uKg3TKeBAPzlOHNPLeYmILLuV+tjx3JyVe9xD92RktwXqtPrh0WuHCh
	 rmHHpEX2H19K+VBac1muyKg6ImlDBbsYRvlR3WMqZMuObjMp56OfkcfaVO9pCmLHQg
	 giFYZRU0Wn6Bw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3503652E7E
	for <iwd@lists.linux.dev>; Sat, 12 Dec 2026 13:08:33 +0000 (UTC)
From: Joe via B4 Relay <devnull+joe.sudmix.de@kernel.org>
Date: Sat, 12 Dec 2026 14:08:19 +0100
Subject: [PATCH 3/3] autotests: add SAE test for a changed password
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
Message-Id: <20261212-sae-ask-again-v2-v1-3-01ca4caf2610@sudmix.de>
References: <20261212-sae-ask-again-v2-v1-0-01ca4caf2610@sudmix.de>
In-Reply-To: <20261212-sae-ask-again-v2-v1-0-01ca4caf2610@sudmix.de>
To: iwd@lists.linux.dev
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797080913; l=2955;
 i=joe@sudmix.de; s=default; h=from:subject:message-id;
 bh=jA/ZufMq4LRQCeo4W1COzy7Sv0lEbByK2tGyG0l7kYs=;
 b=R2sBNGgOrmNw5M+2tspJQz8qkE+xUrwjUSGUHjJmUBHcFEuiPiHlF3mh40tvXggzKNx1yCzc7
 gZp/LFtst8jCN1I3mR/yHGpvR6foKU4/yydFR/KSY2QtGBWQBdVEnjo
X-Developer-Key: i=joe@sudmix.de; a=ed25519;
 pk=vaX11uVm57me/1N8otNmzMMnsE+f0U3/Hi9TCPbnvZM=
X-Endpoint-Received: by B4 Relay for joe@sudmix.de/default with
 auth_id=1151
X-Original-From: Joe <joe@sudmix.de>
Reply-To: joe@sudmix.de
Content-Transfer-Encoding: 7bit

From: Joe <joe@sudmix.de>

A known SAE network whose saved passphrase no longer matches the AP's:
the first Connect() fails without asking the agent, the next one asks
it and connects.
---
 autotests/testSAE/password_changed_test.py     | 70 ++++++++++++++++++++++++++
 autotests/testSAE/profiles/ssidSAE.psk.changed |  2 +
 2 files changed, 72 insertions(+)

diff --git a/autotests/testSAE/password_changed_test.py b/autotests/testSAE/password_changed_test.py
new file mode 100755
index 0000000..85e758d
--- /dev/null
+++ b/autotests/testSAE/password_changed_test.py
@@ -0,0 +1,70 @@
+#!/usr/bin/python3
+
+import unittest
+import sys
+
+sys.path.append('../util')
+import iwd
+from iwd import IWD
+from iwd import PSKAgent
+from iwd import NetworkType
+from hostapd import HostapdCLI
+
+class Test(unittest.TestCase):
+
+    def test_ask_again_after_rejected_confirm(self):
+        # A known network whose password was changed on the AP
+        IWD.copy_to_storage("profiles/ssidSAE.psk.changed", name="ssidSAE.psk")
+        self.hostapd.wait_for_event("AP-ENABLED")
+
+        wd = IWD(True)
+        psk_agent = PSKAgent("secret123")
+        wd.register_psk_agent(psk_agent)
+
+        devices = wd.list_devices(1)
+        self.assertIsNotNone(devices)
+        device = devices[0]
+
+        network = device.get_ordered_network('ssidSAE')
+        self.assertEqual(network.type, NetworkType.psk)
+
+        condition = 'not obj.connected'
+        wd.wait_for_object_condition(network.network_object, condition)
+
+        # The saved passphrase is used and the AP rejects our Confirm
+        with self.assertRaises(iwd.FailedEx):
+            network.network_object.connect()
+
+        self.assertEqual(psk_agent.passphrases, ["secret123"])
+
+        # The next Connect asks the agent instead of retrying the saved one
+        network.network_object.connect()
+
+        self.assertEqual(psk_agent.passphrases, [])
+
+        condition = 'obj.state == DeviceState.connected'
+        wd.wait_for_object_condition(device, condition)
+
+        device.disconnect()
+
+        condition = 'not obj.connected'
+        wd.wait_for_object_condition(network.network_object, condition)
+
+        wd.unregister_psk_agent(psk_agent)
+
+    def setUp(self):
+        self.hostapd.default()
+
+    def tearDown(self):
+        IWD.clear_storage()
+
+    @classmethod
+    def setUpClass(cls):
+        cls.hostapd = HostapdCLI(config='ssidSAE.conf')
+
+    @classmethod
+    def tearDownClass(cls):
+        IWD.clear_storage()
+
+if __name__ == '__main__':
+    unittest.main(exit=True)
diff --git a/autotests/testSAE/profiles/ssidSAE.psk.changed b/autotests/testSAE/profiles/ssidSAE.psk.changed
new file mode 100644
index 0000000..ae5caf4
--- /dev/null
+++ b/autotests/testSAE/profiles/ssidSAE.psk.changed
@@ -0,0 +1,2 @@
+[Security]
+Passphrase=secret-before-change

-- 
2.53.0


