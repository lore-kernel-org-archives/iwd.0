Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797080914;
	b=GIRXtuIA+steJsh30Z6U5zXnx1eeBnkeV3CtcM0w/RO3khPIDOiHW3MyJHmjnCDeatfH
	 SsvSLlE9iYyQBuBmPSMsJ9QbUHw1IVXMvCOaRYZf7xkGBbJ9ksFcAaIyZ+/LOQRh6MIVm
	 wLh9z808cdfUaqLzlUa9/LrdSyfLnNb6DUdY9cv4mfjc3jtsUNHfDdxQf1yG605lK0bKr
	 RwwGIKwTMiNa1dazYQKezMsDTqoKV6sodZ84Xuo/yiqQJgnmO1HXjvEkzyXOKlGugBv6S
	 FgeNsNqHw+y3MofY/hL2U+JhKzaKbhPqklY1zTVgGGIF1Nk2FWjqf/gWa5One2ZKb/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797080914;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=eL9jaQh3thbgOQps0jvhT2MMJpsRPMKDh4B2Ndtuwx8=;
	b=3/HbRUY/3JvLaPKSNPkpy9k/N2oiRTKacjT2grSbcfxmHCrjGIi1ZkRGDrOgblFh+5JN
	 ec6iQY6fmf8FZLp2uPLRMkQcT9648eX9llWJllnhIVFlF+viuTSFl+vy018sn/KpPLnrl
	 Dkb8C5cWht8dPzSpf0gxnw+/SjXiYbyQb/Lz85qhBhOFrySW4mTOzox+ECwjQbUJPQrzv
	 erNwOxhWXS8vzBUrQBnwVPfc/Xzdkbw1FbgShfg3yHn3sT+mumnZuU2edxo2Z81h5hA3S
	 q1mR3BJ7UHmdb1Yt0Bh+xXYeaTPh5FIOnff2wmP9mgqTxBO3oIzBpYuknTMlbpba9Sg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mktUol1c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23C76606A31D
	for <iwd@lists.linux.dev>; Sat, 12 Dec 2026 13:08:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mktUol1c
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797080913;
	b=dLSmCz3iusu6DDWAdyZRhxrFrnXqi1rId7aCJL41ZEWNlOZw8nKjcPaIT0Axv4yLu7a1
	 IHK0vBDdLPvwC/nZamYKxQiEkyK4ht4zE2iv9UkOkVbx6AQq1i6QXza+RUcz/Y7TGqvCg
	 n3G3ud+YevzRBMRYednhHFrYnM9iIo3R9O4ktPYkRN4eamzUNpm58J5OHYkeaOu3oriSO
	 lnfPsq+U2Mk96RQYqqJ7jY0s9CeDArDkZqx9hLiBJzt8fh7G58VvmEJQEXn5u4jl41G6D
	 oM/GHkHnuT/pLn6/3rKkekw9bHZTWi34aSCyHYGJWprT6EOvA0qbX+auRz3B3a9xVPQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797080913;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=eL9jaQh3thbgOQps0jvhT2MMJpsRPMKDh4B2Ndtuwx8=;
	b=ndBgJjtjoyB2M4DApd7WXfGXiHkxPDp1tPj5uYuBwSscmmUKVn3uLq1vJZn6Xc70HIMh
	 ZQyvNQspa/vihaDWCp88A+I2Mv7Su7vwtYqJbeH0lpIJCejK/wszz0Gaa4/0jRUEtGcah
	 NF2+uojAsxPl1VURScQfNgLLh/8oSPg27M5urGtdIfhnNf4aAMoTfYEUuevcXpD63dyHU
	 PGIzx4W+EtvHCb9VtfrmM3opqh6VZfAJ8E3GA7pWCmZx3M0O4b+C7jS9eujMrUv89ZWcS
	 V0ltv9FnhBza6NmkhBbXGMjs8699J5X6SnOopPafJBiKBbBWlhSlthKJUypGqWEeTyg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 332231F00936
	for <iwd@lists.linux.dev>; Sat, 12 Dec 2026 13:08:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797080913;
	bh=eL9jaQh3thbgOQps0jvhT2MMJpsRPMKDh4B2Ndtuwx8=;
	h=From:Subject:Date:To:Reply-To;
	b=mktUol1cpEPN/a/bcPXPe+7kthRQNwbCa/CHzuX0oEDUZ83jYLQ3rVTXW1gmlpp79
	 Q1gGrT7526hJSQHYZAvRQaoeFbEd7FPOD3AWk5In8xYlfo0p41oh9yUUnVprdaSYQ0
	 H5vXZKmQxNMtyRzMZlMAjzry/RoCAYvXzNmp8/zvVDEVKojev2/DXHjPXh/RXEhF4J
	 yFc8RXHkXM//QPRrydPX3pIYoSvs9MCx2YySEjoyWYPP1bpIxAqzIh81AEc3pUi4Pn
	 URU+GWeH1LRKczVSrPYJtKY5+4CjjotkDm77t5C+naBveaqWafKBPhZWRjoqBW2Re7
	 ltO5ht1wTWfeA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8782452E76
	for <iwd@lists.linux.dev>; Sat, 12 Dec 2026 13:08:32 +0000 (UTC)
From: Joe via B4 Relay <devnull+joe.sudmix.de@kernel.org>
Subject: [PATCH 0/3] Ask again for a changed WPA3 password
Date: Sat, 12 Dec 2026 14:08:16 +0100
Message-Id: <20261212-sae-ask-again-v2-v1-0-01ca4caf2610@sudmix.de>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MMQqAMAxA0atIZgNtsA5eRRxCjRqEKg0UoXh3i
 +Mb/q9gklUMpq5ClqKmV2rwfQfx4LQL6toM5Gj05AmNBdlO5J01YSGMMvIaogthYGjZnWXT51/
 Oy/t+S2teL2IAAAA=
X-Change-ID: 20261212-sae-ask-again-v2-ce6ad5c0554a
To: iwd@lists.linux.dev
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797080913; l=1520;
 i=joe@sudmix.de; s=default; h=from:subject:message-id;
 bh=6kePcDvqtBTcdTHk0k3U3eQnL11KHAg/whZgBmBxnMQ=;
 b=4xyeXttpSUY5x6MWeXwtz9fe93ZEwj0otQfLiug/67tRzAGaCaFxQwRLBqq4udlSH2Qd3pQhj
 9JBWgIPIVtkDZRJNJRB4rFRuW8w9M63OdatoiElY303Mq7Cy8vI9DXR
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

Patch 1 treats the Challenge Failure that hostapd sends for a Confirm
that does not verify as a wrong password, as Unspecified Failure
already is. Patch 2 reports that as a handshake failure, so that
station asks for the passphrase on the next Connect(). Patch 3 adds an
autotest.

All testSAE autotests pass with the series; the new test fails without
patches 1 and 2. Run on its own, timeout_test.py
test_sta_confirm_not_acked fails here with and without the series
(UML, Linux 7.3-rc6). To run on this kernel, tools/hwsim needed a local
change, as it refuses radios with more than two addresses in sysfs.

---
Joe (3):
      sae: treat Challenge Failure on Confirm as -ENOKEY
      netdev: handle SAE -ENOKEY as a handshake failure
      autotests: add SAE test for a changed password

 autotests/testSAE/password_changed_test.py     | 70 ++++++++++++++++++++++++++
 autotests/testSAE/profiles/ssidSAE.psk.changed |  2 +
 src/netdev.c                                   | 13 +++++
 src/sae.c                                      |  9 +++-
 4 files changed, 92 insertions(+), 2 deletions(-)
---
base-commit: d003d0e593323b3de427f01284ede81ba61e9dcc
change-id: 20261212-sae-ask-again-v2-ce6ad5c0554a

Best regards,
-- 
Joe <joe@sudmix.de>


