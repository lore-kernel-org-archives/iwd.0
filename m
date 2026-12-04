Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385852;
	b=zxSIP6xIEBlrdSTLrRXzBowIbuzLsiipz3KcoqzA7o3o7zpPX8pYCdc/bLYS6hLTkY92
	 O3E19a9LOXVXvF8VAvSCAPgD2RsHtZaxLro1YAP9am8yBEPtpVlC+MCnP19YQSNZjwDlG
	 ycKaIIAMoxQ6J/U6UAz2OPwknJG/56fvgNbDOVgpfKDL1/5+EEkXm05Wm2LPb6NqyX65L
	 yvNCHb76khDt/N4wJdspFO466DyVBFsCesqXXIBrpyHeh4iHqBy97Sg11hnHu6OCIcwyz
	 c+6FZDy4csqSZ2sub0E257PBY87Ba0iFL15Z0Z6ZfTFGSXBS6hyrTCcDWJRIxxUNt8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385852;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=KM2TigpkKd6HZPF3fOhfS0ke1jm1P9HR+MWmKIIvtMU=;
	b=sqGdjnybViJLBNOuSxnTCwfOu/f1HoPX3BUhEpmAUOQjTMfHo+XFYs439YGrtpuvtiFW
	 RxbL711jrm5MuujDCPpALbAZWWXaRE8JymJV5fUfWqmkzLN5Ejw1y/LwVwkfgy0ZzFUAW
	 q1ID4TlCurCgK+Tlui5klyrTmx3umsIGZFDCct9mb3San+VdjV8jrzKVnVD3b5J2zm8my
	 LwZ4yhfAdxzWalsiNe8Ho1ywCu0XKopJ05SqDdOxWYudZdVbGZu9KCrsa7TiVFxVgS2RF
	 uA/gIKeG7ueFtRM59IxxNkFvjePPXn/L+EdlETu0pkHukUrplJbbyEw/blUeBybZcgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=iki.fi;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54D76606A330
	for <iwd@lists.linux.dev>; Fri,  4 Dec 2026 12:04:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54D76606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=iki.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c148d4dbfbso695711e87.3
        for <iwd@lists.linux.dev>; Fri, 04 Dec 2026 04:04:12 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796385851; x=1796990651;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KM2TigpkKd6HZPF3fOhfS0ke1jm1P9HR+MWmKIIvtMU=;
        b=GiFw1EYzVO7b6fVy3J5cH5v5lB4YlR5E3ciS8DrDvgeO24v3FLY1lWi5GLg8wgouST
         SPhx3EycSItMRwDwtvbaS/EQyLha+VnQgoAJwbQtcB/2zjzqyJwKMY5xlVzJy+HMRlmM
         2uLVv4Dh5FwSqdzQpzhOfmIHj28bOmCwazublyzF4ZPxZlXm+T97HpVipPqLNm07j2zB
         8cje8HXgGjZ3jJyQxmvM92BRm2uBqDowOkuxcDaDNosS6YtFTn+Sut5Lzw7oOgG0pwDP
         3ZFP15kz5jLj0JjYU/u2lcCOotO5uqm3QdQdqA6HXTXylhlPxKvh1ba43rnJQB/9bpO5
         hlJA==
X-Forwarded-Encrypted: i=1; AL+hErHr0Y1BGteG14pQWBKLDtSZsSKvh7VXeiuXaynSfWtXkrD+DoKztfmBZF+PVCCoN5h+OwA=@lists.linux.dev
X-Gm-Message-State: APuU4Z/I9apTMPlXf9w1R20MoOutn9NEXU5pNbaG50rLDEnaVJFGpGXq
	zdWLS3EoGAT5N7jI3EV2eu8i5yKPjzrt1IzbHGbAEWEA2wn1hxw5FK3V
X-Gm-Gg: AZFdTZfKxqM6qIoG+UzjviErf9U2i8j11bxrr7SJQQBxy6MSq41RP2XRAomI+vQlB0H
	5+HpxYQLEf9xaAg/+HBCk5r8l8UNw0HJuJKsUmN0ARCqi3GU9ntvAXg5A5cJBZ06o5tUn8J96Lk
	650uWANZ3uPldJme/AqaTyHFzpzR/EeGaAuiukCvpVzMzT5fa6h8PmMNRZFxvVk5btCxFdRbMOL
	vV2lSygaOS50Q+GvyMA4qA/dPo6qQxy/ejavFgwPoVgAbFChAOv1GxWH9cWIl6y3L+mrc3CYnR9
	04shg0CZ9D6XfMcqpguK2ryusRXRyYFRn4w67uE02UZ1sTVnfWxIxjEW9SIwWTTjxjY7aOWz9tU
	vutuGjAjcXg9/IA5+kn06xKtGfIdS3q5xHb0Pnk+K5AOyphUEqciQQ+ZruaVQUWbqUFW/94Fbf2
	eAm/D2pg9uPw1lbgqdSaSxj3HJwNet4tylVkZBOfnyITDHas0tsv2SunYKHUz/gbNo+qG8yDwBG
	RzkqJ+4u8f4Rpq2zFaHn7jCNAAie/BxdhZg527wgD/g8VRq39wfcgqsVUivb4MgniB3MP74AYmN
	48f98wWURCwKmLTm5wvgyWbhsc2DKaMMTKVOhlfmtDBMYo2j6oNZdgohd7mZ2CSX2ss07vPLuPT
	MhlrmbCNQFGJf85Zr8BtjYY5b7lYBIdZlb7lRgYt4tw==
X-Received: by 2002:a05:6512:3b23:b0:5c1:4974:c156 with SMTP id 2adb3069b0e04-5c3862020fcmr458075e87.40.1796385850334;
        Fri, 04 Dec 2026 04:04:10 -0800 (PST)
Received: from g14 (2001-14ba-4acb-db00-f424-ba09-a1a0-c3a4.rev.dnainternet.fi. [2001:14ba:4acb:db00:f424:ba09:a1a0:c3a4])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384abe58csm557433e87.84.2026.12.04.04.04.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 04:04:09 -0800 (PST)
From: =?UTF-8?q?Jaakko=20Sir=C3=A9n?= <jaakko.s@iki.fi>
To: jaakko.s@iki.fi,
	iwd@lists.linux.dev
Subject: [PATCH] netdev: cancel CMD_CONNECT with CMD_DISCONNECT
Date: Fri,  4 Dec 2026 14:04:04 +0200
Message-ID: <20261204120404.3536605-1-jaakko.s@iki.fi>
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

