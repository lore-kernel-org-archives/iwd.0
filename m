Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386604;
	b=TJBybFttEcQeMQpkkjER2shXyhqKMHhm1vThVyuq4GS6MW3e9K3ViXPqXyOttaJZCzit
	 6naGIiwzqiVMfAW4nHsXEHQpxdg2nDm63s3pFKoETtrkC1wAvUK99Vw6DOBSwX6LN+Qcx
	 JhECkxcDRDW8nVVsYpuIkJm1QaLVeK+6GEU9gaNM05pe0+IvR6Wa1viT7L+zudunj0kPK
	 pU55rWIZPn17zf2AnkMkZz5G0C5nl8XLf7YRthvwzsN0kwX/zfdUdJIogNSU91N3q/H5c
	 DM5IPnAAI53jLaMMOCJ59gaVwtKdiGiYcOyghglWeYOofcvDZz09X7yavUfiYtK0v9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386604;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=KM2TigpkKd6HZPF3fOhfS0ke1jm1P9HR+MWmKIIvtMU=;
	b=zsYViGkDbutzvn9y1ncg7ry1VaLBLXZYqaK27e+9WZ+Gf6FtBRjXkzXAGxBYDhEHPwuc
	 Oubeo2kFyllVAeXkF9HLYg0ojytRMgVMCkH5x+ViTGhYreMg7XTY54qxwTgU/TAha8Q6t
	 Xxi8XPHclkwzrTuNQq1eP7yRZQFTIV03Av2jbkdsL/vw7+5GXmuZHGQU4EG1N3f8vPOQA
	 Fwb66wHgAXJ5ee/eOZhHcvsDiA9kMTLaCSJwk4npFLQKwN55mgsE4w642Lg6JLOK3qZfz
	 6GtP6OD5j7cJC2DqZwqs6MdfmhZAroeOpcLPiRwn0zqjXIMarthgXyIyDXMFRtn2rRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=iki.fi;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E15F606A322
	for <iwd@lists.linux.dev>; Fri,  4 Dec 2026 12:16:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E15F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=iki.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3acef9307c7so6599791fa.2
        for <iwd@lists.linux.dev>; Fri, 04 Dec 2026 04:16:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796386603; x=1796991403;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KM2TigpkKd6HZPF3fOhfS0ke1jm1P9HR+MWmKIIvtMU=;
        b=oMNFtI6arj3nRxTJe0cQwbmJdJfimDG1DhBf1mV+wpd8p0yUBkXojgPg/rXQ4PSTMw
         tjVS07gTpwMVKP87/pzIk4ylPIcEzmWtHIoBqOTZneA2DctXngqONoYLexasgad45HMg
         CWN891pHbl8XHEaZdEs1cQ7AjaAQSO1QYdlaC8TPwaGqdm/coGnywZ/+dN8c1cwgccyL
         lB7UkjgLCSyHFq6UC1vJtKTOHNkLK8RxR+chQW93K6B40PbWkQlIXeKX4bLV7qXhzZuj
         Hu3RuTaXMmaL/Lqt3Xg7USok4ZhM3FEsdOQm25euf1mbVZgF4MynQeXP6TRoGKcb5hEs
         eP5w==
X-Gm-Message-State: APuU4Z9HUjiLqoC6oPmvX+JzgfEDsyw3PWv57VeUROeaQPWAMX4TWrR3
	1GmYhR9xW2Ap/zwMN69evSgSpmdrQA+PFAiioLiQzmiPA1O90Lu0MF4BbYmOYy+FsETd+Q==
X-Gm-Gg: AZFdTZeMledY8KdeYEf7q6xF6DUhNFAV8ezQPxOwsYILMqGe2zIUi8ekmEQK0XYqcrL
	WOvVlaf88zWgsm+1nKxDn2mSQ0DjrvmKl2Xlf58cmPT2jtGVj5boa3x7pkq7cW2MMzGuIlJrdVV
	Katol7DNfcrE2ihHATuHT/T27DUgq1kQvTc+hdFd8qf5/STqWdBgdxDJIZdiR+KAKjyaF+04AW0
	2tyXJvHNhgt+HdW3JEqwsTmAgSLTJm2bAdWIeV5Aqriw+tYmxJvMRnh317jT9V0vsGM8oNuFjTA
	C2A2y1LX3jhBqkktPTQP5/BmOPvwSwFDBRt2ZxzOQaq5t3YTVixR60uZBR9yW8VTOpXyxAHgbMY
	+OpMpb0tI6Hw6+Jd/b7CqyJYaDP/lScbUAHdrB9My6qDTtfLY2t2e9tvTWvIjjhyPR8sA3Qa65X
	kvG+zLIPxOnVOegy6udDPd6NZ9g73VeQ+1P+wPzYsK7MgBZeAQPrhea+txAMKoxSVieNgb3XfBb
	fVLPy0dtWb3S0ab4af93WtEjC3PI2/ve0baKuHhfLwpkEq/3CfWZmqfLqMS+52bWDl1Ut7Rhpsu
	m98BxbouNdLuamYi+eBy1fSzJLT8M0SPUUQafmdn21Yg69p1zoFBZ1+ka0dUJv8ZUJnT5p8O57C
	cAKiXwFKJ5WJsIJYcxR/iMWcBwI0MIHisxDZK19cwyQ==
X-Received: by 2002:a05:651c:a203:20b0:3b0:85f:cffe with SMTP id 38308e7fff4ca-3b0085fd130mr1729361fa.19.1796386602562;
        Fri, 04 Dec 2026 04:16:42 -0800 (PST)
Received: from g14 (2001-14ba-4acb-db00-f424-ba09-a1a0-c3a4.rev.dnainternet.fi. [2001:14ba:4acb:db00:f424:ba09:a1a0:c3a4])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0037de54bsm6619521fa.31.2026.12.04.04.16.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 04:16:41 -0800 (PST)
From: =?UTF-8?q?Jaakko=20Sir=C3=A9n?= <jaakko.s@iki.fi>
To: iwd@lists.linux.dev
Cc: =?UTF-8?q?Jaakko=20Sir=C3=A9n?= <jaakko.s@iki.fi>
Subject: [PATCH] netdev: cancel CMD_CONNECT with CMD_DISCONNECT
Date: Fri,  4 Dec 2026 14:13:59 +0200
Message-ID: <20261204121428.3542476-1-jaakko.s@iki.fi>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: iwd@lists.linux.dev
List-Id: <iwd.lists.linux.dev>
List-Post: <mailto:iwd@lists.linux.dev>
List-Help: <mailto:iwd+help@lists.linux.dev>
List-Subscribe: <mailto:iwd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iwd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iwd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

netdev_disconnect() currently sends CMD_DEAUTHENTICATE whenever
netdev->handshake is set and the station is not yet associated, which
was intended to stop the kernel from retrying userspace-driven
authentications (SoftMAC SAE/FILS).

However, that condition also matches connections started with
CMD_CONNECT (open, PSK, 802.1X, OWE, SAE with PMKSA, FullMAC, etc.). On
SoftMAC drivers using cfg80211's SME, sending CMD_DEAUTHENTICATE while
authenticating aborts mac80211's auth_data (deleting its timeout timer),
but cfg80211_process_deauth() returns early because wdev->connected is
false and never calls cfg80211_sme_deauth(). This leaves wdev->conn
stuck in CFG80211_CONN_AUTHENTICATING and wdev->u.client.ssid_len set.

Every subsequent CMD_CONNECT attempt then fails immediately with
-EINPROGRESS (same SSID) or -EALREADY (different SSID), reported as
NETDEV_RESULT_ASSOCIATION_FAILED (status 1). On FullMAC drivers without
deauth support, CMD_DEAUTHENTICATE also fails with -EOPNOTSUPP.

Restrict CMD_DEAUTHENTICATE to SoftMAC connections driven by an
auth_proto (netdev->ap && nhs->type == CONNECTION_TYPE_SOFTMAC),
matching netdev_begin_connection(). Use CMD_DISCONNECT for all
CMD_CONNECT connections so cfg80211_disconnect() runs
cfg80211_sme_disconnect() and cleans up wdev->conn.

Diagnosed, reproduced, and drafted with assistance from OpenAI Codex
(gpt-6.2-sol), then reviewed and refined against upstream iwd and
cfg80211/mac80211 sources.

Fixes: ccd702f7da4b ("netdev: use CMD_DEAUTHENTICATE when needed on disconnect")
---
Observed on an MT7922 (mt7921e) laptop after suspend: once a connection
was canceled mid-authentication, every subsequent connection attempt
failed until iwd was restarted. A standalone mac80211_hwsim reproducer,
with logs from runs before and after this patch on top of 3.12, is at:

  https://github.com/Jaakkonen/iwd-cancel-connect-repro

 src/netdev.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/src/netdev.c b/src/netdev.c
index e639a1f8..1fa4c98e 100644
--- a/src/netdev.c
+++ b/src/netdev.c
@@ -4343,9 +4343,21 @@ int netdev_disconnect(struct netdev *netdev,
 							netdev->work.id))
 			send_disconnect = false;
 
-		if (netdev->handshake && !netdev->associated) {
-			memcpy(aa, netdev->handshake->aa, 6);
-			deauth = true;
+		/*
+		 * Only use CMD_DEAUTHENTICATE when IWD drove authentication
+		 * directly via CMD_AUTHENTICATE (SoftMAC auth_proto). For
+		 * CMD_CONNECT, CMD_DISCONNECT is required so cfg80211 cleans
+		 * up its pending SME connection state.
+		 */
+		if (netdev->handshake && netdev->ap && !netdev->associated) {
+			struct netdev_handshake_state *nhs =
+				l_container_of(netdev->handshake,
+					struct netdev_handshake_state, super);
+
+			if (nhs->type == CONNECTION_TYPE_SOFTMAC) {
+				memcpy(aa, netdev->handshake->aa, 6);
+				deauth = true;
+			}
 		}
 
 		netdev_connect_failed(netdev, NETDEV_RESULT_ABORTED,
-- 
2.56.1

