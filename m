Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797173489;
	b=5d3anLguvmI+GLu7grRw5CKHf5nhU3BMDMPLMSGt7GKVZF5wBl4ur2DJTcz0U8vH1+11
	 VvsXMcFI86SNo2V41cvrlTDMP9rv6iEKQhGrf7YBdIJWUeKSdIJSDyKY7sD1OdMBvjJOx
	 Ux+LfwNxpbJlWh0uUyZJJHz3Q5hOnF3qXecNzD49X2o6JS15SdbO5LEkJHooQ3A+vDDxr
	 MShfSfatAjjiOKwFGJLvuT5GXP/0icgjoCrmgy5UIzp0Rfz7lyqF6OZ5p+J0WRExUrwbM
	 MjC1zcVAgCTCms6Qba0Lb69e/L5V5KVhtMTBS2uo/62doCM6wpSPg2fOI6Hp1GzWA7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797173489;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nuc7gttVAPrjlr31WSuH4l6AKIsSkevVGLE/bpDQliM=;
	b=F/2osd4fVtZ1OS59dUSm9KIAU4RzqSVwDIUIuCezobYjOq7vZbzgpuch7YNCc85nvysD
	 PSgsnlFl/9egYuwKRZ17OHHKyx0Vxd6PPOkfr5zEeibyVlWqR4Ab91KfXRMYYOKPiCN8i
	 8KPksl2XAo8wK2OzDnSodoNcB+2LVeG5ErPa0rJwzyXANCxuagFsymvRHpstUJfOZ28bu
	 YozbVKly4w6s4Yy35i9GRrK15d8jv6l+3hOgSYqGmL8gl3KOkfyjYt4NMaQCCk38P+k9K
	 Y34VYNg59vS98ZV2ZN4j7LVLq51tVz/h4K0t+dFWVZom+ouU9c3O+xurUMNvde9Cf7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FHxqQwC6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB41C606A33A
	for <iwd@lists.linux.dev>; Sun, 13 Dec 2026 14:51:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FHxqQwC6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797173488;
	b=bjR13ZMk864YIrYcjE3p6aGMHeY+2v9caL5Pao1Z0bmgDH4tQ/Wcd2WMVI9c0fr0LQzd
	 dglTe1Vhw0Xp7PtT8JftNECA25MgTHRBas10a1fQDIzv+kboYM2SJ3IESXKeVLJ8Hz7pM
	 fpGN6wz8Cto+067V29DTZ7LoSB+WyEhCl90BW2G5bxOy+nLdOEbaqEOjn+ir80bRJZNj9
	 LjEIxH+8kiwG9hvlv/3a0goFpMHxKTAux8niAx+PYAd2nTPq/wIySNZ/UoZiTA2Mpoyhj
	 Z+lGvWOEaYg6aTug0DAuPWRVL7TD7wJL+iLLrNXhXSMnyhh5OpmfvoKiCH1Pmf9T9oA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797173488;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=nuc7gttVAPrjlr31WSuH4l6AKIsSkevVGLE/bpDQliM=;
	b=fjuAqnhqRax4QbLDi42DMJCUDgSsP6g3pNhFBuvXZNqOaAN61tXkLOaO7Eg6CHXt5ia4
	 iuFyAAN3UkPJRVPuSMrBicIgXhNlaPImt1EaeYMeE6QoxAAPAY09b12nsQX0BiqOdrMtD
	 8PCUEBgqOltoyby9AR+AEEz2CAl1Y8T/D/qV9bnzqxf9LzRBx2LUV23ek6Hk6LTmk/9Wv
	 3HpXx9zoymr2b8vCTb/mi9nhq79fvJhif9Iho5Aegpx1FqQIPlAxQO5y5gzewVxsxmFsh
	 FDX/enUWYmBVSNn220IafM1PK5oi957K+D8Rmvd5UnPOoiV7vl0FG4QIzBAeNk4Tw+Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 99B1D1F00936
	for <iwd@lists.linux.dev>; Sun, 13 Dec 2026 14:51:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797173488;
	bh=nuc7gttVAPrjlr31WSuH4l6AKIsSkevVGLE/bpDQliM=;
	h=From:Date:Subject:References:In-Reply-To:To:Reply-To;
	b=FHxqQwC6WTrDtkGIXNJDG8Yio/NaZqdKNVP/3GhS8gohcARnIEOMGIQ4lsCRXzeCj
	 ZEcwkkSmZdOU42DAdEUeogwifKUy0QwYKCvfBlLSAvy26FEmGwmWYr9/lsAr7Jt1qa
	 UCnlWd5rssL+w1DzEa9i/F+Xrm2BrzmSGicTlR8fl2M+tSl6H6MfciGYDavNRMAWK1
	 mA6HTNpuDG63/Ov3KYW5RhuSUoN2vf5yZhNssqpZIJo5pWF1ZMqgyn7YLjI+zTWJKt
	 mPUiJ7ik8rZ4uHUQpWuGybw3jDz2sae0slEgyCfT86ybOe5RJLMlGthPnoTBWMq7od
	 OIebfyYJUzS6w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C0EC05352A
	for <iwd@lists.linux.dev>; Sun, 13 Dec 2026 14:51:26 +0000 (UTC)
From: Joe via B4 Relay <devnull+joe.sudmix.de@kernel.org>
Date: Sun, 13 Dec 2026 15:50:56 +0100
Subject: [PATCH v2 5/6] auto-t: add SAE test for a changed password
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
Message-Id: <20261213-sae-ask-again-v2-v2-5-0867ff984377@sudmix.de>
References: <20261213-sae-ask-again-v2-v2-0-0867ff984377@sudmix.de>
In-Reply-To: <20261213-sae-ask-again-v2-v2-0-0867ff984377@sudmix.de>
To: iwd@lists.linux.dev
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797173485; l=3077;
 i=joe@sudmix.de; s=default; h=from:subject:message-id;
 bh=BojeVYoYqYtSE7aLJIEQjxAn2wzqSbou02gF2OPlEU8=;
 b=Sq7w3Z37czQKV8fg8oP2qtTje9lhWiMyfzP9Vqxm3s0obSndZ03UrY/M4xoENFsoXhif16Egr
 pa6Wmw9KyWHDFBjJrT+DFlQoz53b06hhsqFUxpPvgFVwkQXnHTM0gPI
X-Developer-Key: i=joe@sudmix.de; a=ed25519;
 pk=vaX11uVm57me/1N8otNmzMMnsE+f0U3/Hi9TCPbnvZM=
X-Endpoint-Received: by B4 Relay for joe@sudmix.de/default with
 auth_id=1151
X-Original-From: Joe <joe@sudmix.de>
Reply-To: joe@sudmix.de
Content-Transfer-Encoding: 7bit

From: Joe <joe@sudmix.de>

A known WPA3 network whose password was changed on the AP: the first
Connect() fails with the saved passphrase, the next one asks the
agent and connects. The AP rejects our Confirm here.
---
 autotests/testSAE/password_changed_test.py     | 74 ++++++++++++++++++++++++++
 autotests/testSAE/profiles/ssidSAE.psk.changed |  2 +
 2 files changed, 76 insertions(+)

diff --git a/autotests/testSAE/password_changed_test.py b/autotests/testSAE/password_changed_test.py
new file mode 100755
index 0000000..346fccb
--- /dev/null
+++ b/autotests/testSAE/password_changed_test.py
@@ -0,0 +1,74 @@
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
+    def validate_ask_again(self):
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
+        # The saved passphrase is used and fails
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
+    def test_ask_again_after_rejected_confirm(self):
+        # The AP rejects our Confirm
+        self.validate_ask_again()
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


