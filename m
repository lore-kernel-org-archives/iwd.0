Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.36.144.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797774112;
	b=JjwOSnRsuFKO1DyThIK0pKSPRAW6Y+896UiEcMwGM9EnNHmzSmzItZk0C3WpUkgiIgsx
	 kFScejNRGUzAovl7E/3vvJNicFVWQjJ7AjpIZtI/nOXbo7Y2NAA40kmCKlr9rgulfJLLo
	 eK9+/57KNfxlIXtExRap/iN5oW4y81JJCeA5uYLXfI34guXnsrn4xcMqylIExqZMln9qk
	 znDf9J8FGR0jGnB7/9lymQ1gfLRBbAr4e0iZa/sQ/gj0H14B3CqPfXzxfrtzXKxnFdZp4
	 JhENEJtBNmyZvIFWSYH46FJ+6QFwXcajE6GM2qDPvfM/vzeOsRGbW+8giK228zXA6xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774112;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=DEHh5jieEns6XeJSNDUCPZ9kMAxBSz1XnKQKvnR+Qb4=;
	b=xWRaYSfNoXC/LYime5wq4WuYuREb8wkOhmGbk9GpzFo9zVy4GOHFLQ+3a+0PLKKU6O5X
	 ZRUrOZves+IXGerfmQxtc69Xq+DdCf9+w9d0Ggl338TjUpDtoFaJ+ldXhdKZsaw/Q9kM/
	 RQ1THR/RSKl8tgp3Rf4FWktcgEHw6mug4sLMnWkexpfhbe9BlAwTGwSCXxsRGHDSxJst/
	 LtIEHJyiHIvdvVu+E3A9+ylGf2ZeyDaYidbihbVhpNMyCyGXhBQXVNyzXgkxclFztQJ+6
	 1Z3QWXOo1wEWBDdJpO1k/aBnYI19Ig2AhhtdhahAMI46KLiPbpSaVM0qD5gsqXdwtcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yoxcu.de;
	spf=pass smtp.mailfrom=yoxcu.de;
	dkim=pass header.d=yoxcu.de header.i=@yoxcu.de header.a=rsa-sha256 header.s=dkim header.b=HI9XBmZp;
	arc=none smtp.remote-ip=194.36.144.171
Received: from morty.yoxcu.de (morty.yoxcu.de [194.36.144.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4C44606A31A
	for <iwd@lists.linux.dev>; Sun, 20 Dec 2026 13:41:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4C44606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=yoxcu.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yoxcu.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yoxcu.de header.i=@yoxcu.de header.a=rsa-sha256 header.s=dkim header.b=HI9XBmZp
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id EF9131D87D9C;
	Sun, 20 Dec 2026 14:41:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yoxcu.de; s=dkim;
	t=1797774109; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=DEHh5jieEns6XeJSNDUCPZ9kMAxBSz1XnKQKvnR+Qb4=;
	b=HI9XBmZpuOcMs3OUScfh2U78+ew/2n6/T0aAVbXSJ+QnFUwjrRaEGFW3vY9UujPFdX5B4W
	Hx65lTO9UA942FanqIUsM2fNcsldzITgz7627B67+cqjWN36HBkUNvvshNK58MheGx2/yO
	G/2Sb7SOE+1jHnAPaXNgwvbnIrPEFWu1JwAz9Z0/esEC9Ju9rtBmVwsZevvuShShE1n7jH
	pE1Drj3VdAS6p39iP/wDU+y6+6roRPr2QWoIqH6zh31jriGylpLXH7QB9JSU0tZyWu9Lge
	CzTmHNnBQfwI/4wVe5zp/GyqmsGDTqMqtAOIqQqmBOA2igSCF/ec5h3Ewr2lJg==
From: Michael Auer <mick@yoxcu.de>
To: iwd@lists.linux.dev
Cc: Michael Auer <mick@yoxcu.de>
Subject: [PATCH] netdev: station: don't blacklist BSS on CMD_CONNECT error
Date: Sun, 20 Dec 2026 14:41:19 +0100
Message-ID: <20261220134132.2515111-1-mick@yoxcu.de>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: iwd@lists.linux.dev
List-Id: <iwd.lists.linux.dev>
List-Post: <mailto:iwd@lists.linux.dev>
List-Help: <mailto:iwd+help@lists.linux.dev>
List-Subscribe: <mailto:iwd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iwd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iwd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

An error reply to CMD_CONNECT means the kernel refused the request,
not that the AP rejected us. It was still reported as an association
failure, so station put the BSS on the timeout blacklist.

If the kernel refuses CMD_CONNECT for a while (e.g. -EINPROGRESS while
cfg80211 still holds an earlier connect attempt), every BSS of the
network gets blacklisted, and autoconnect can skip the network for up
to 24 hours, long after the kernel has recovered.

Report such errors with a new result and log them. station then skips
the BSS for the current attempt only, as when disconnected while
connecting.
---
Seen on a OnePlus 6 (ath10k_snoc): after a connect cancelled during
authentication (fixed by Jaakko Sirén's "netdev: cancel CMD_CONNECT
with CMD_DISCONNECT"), cfg80211 refused every CMD_CONNECT for 22 hours.

Tested with mac80211_hwsim under UML on master, with the kernel
refusing CMD_CONNECT through a pending "iw connect" (-EALREADY) or the
state above (-EINPROGRESS). Without the patch autoconnect reconnected
after about 90 s, when the blacklist entry expired; with it, at the
first scan. I can send the iw case as an autotest.

Open points: nothing throttles autoconnect while such an error lasts
(the blacklist did that by accident), and CMD_AUTHENTICATE and
CMD_ASSOCIATE errors are still reported as AP failures. I can add a
backoff or a follow-up if wanted.

I used an AI coding assistant (Claude Code) to analyse the bug and
draft this patch.

 src/netdev.c  | 9 ++++++---
 src/netdev.h  | 2 ++
 src/p2p.c     | 1 +
 src/station.c | 8 +++++++-
 4 files changed, 16 insertions(+), 4 deletions(-)

diff --git a/src/netdev.c b/src/netdev.c
index e639a1f8..2f79e7df 100644
--- a/src/netdev.c
+++ b/src/netdev.c
@@ -2682,10 +2682,11 @@ static struct l_genl_msg *netdev_build_cmd_connect(struct netdev *netdev,
 static void netdev_cmd_connect_cb(struct l_genl_msg *msg, void *user_data)
 {
 	struct netdev *netdev = user_data;
+	int err = l_genl_msg_get_error(msg);
 
 	netdev->connect_cmd_id = 0;
 
-	if (l_genl_msg_get_error(msg) >= 0) {
+	if (err >= 0) {
 		/*
 		 * connected should be false if the connect event hasn't come
 		 * in yet.  i.e. the CMD_CONNECT ack arrived first (typical).
@@ -2697,8 +2698,10 @@ static void netdev_cmd_connect_cb(struct l_genl_msg *msg, void *user_data)
 		return;
 	}
 
-	netdev_connect_failed(netdev, NETDEV_RESULT_ASSOCIATION_FAILED,
-				MMPDU_STATUS_CODE_UNSPECIFIED);
+	/* Rejected by the kernel or driver, not by the AP */
+	l_error("Error sending CMD_CONNECT: %s (%d)", strerror(-err), err);
+
+	netdev_connect_failed(netdev, NETDEV_RESULT_CONNECT_CMD_FAILED, 0);
 }
 
 static bool netdev_retry_owe(struct netdev *netdev)
diff --git a/src/netdev.h b/src/netdev.h
index 4ac1de40..a557cbee 100644
--- a/src/netdev.h
+++ b/src/netdev.h
@@ -44,6 +44,7 @@ enum netdev_result {
 	NETDEV_RESULT_KEY_SETTING_FAILED,
 	NETDEV_RESULT_ABORTED,
 	NETDEV_RESULT_DISCONNECTED,
+	NETDEV_RESULT_CONNECT_CMD_FAILED,
 };
 
 enum netdev_event {
@@ -95,6 +96,7 @@ typedef void (*netdev_command_cb_t)(struct netdev *netdev, int result,
  * NETDEV_RESULT_KEY_SETTING_FAILED - unused
  * NETDEV_RESULT_ABORTED - unused.
  * NETDEV_RESULT_DISCONNECTED - MMPDU_REASON_CODE
+ * NETDEV_RESULT_CONNECT_CMD_FAILED - unused
  */
 typedef void (*netdev_connect_cb_t)(struct netdev *netdev,
 					enum netdev_result result,
diff --git a/src/p2p.c b/src/p2p.c
index 33a4269f..737b3935 100644
--- a/src/p2p.c
+++ b/src/p2p.c
@@ -1366,6 +1366,7 @@ static void p2p_netdev_connect_cb(struct netdev *netdev,
 		break;
 	case NETDEV_RESULT_AUTHENTICATION_FAILED:
 	case NETDEV_RESULT_ASSOCIATION_FAILED:
+	case NETDEV_RESULT_CONNECT_CMD_FAILED:
 	case NETDEV_RESULT_HANDSHAKE_FAILED:
 	case NETDEV_RESULT_KEY_SETTING_FAILED:
 	case NETDEV_RESULT_DISCONNECTED:
diff --git a/src/station.c b/src/station.c
index 8fcf8c70..4aebaf9c 100644
--- a/src/station.c
+++ b/src/station.c
@@ -3694,7 +3694,13 @@ static void station_connect_cb(struct netdev *netdev, enum netdev_result result,
 
 		iwd_notice(IWD_NOTICE_DISCONNECT_INFO, "reason: %u", reason);
 
-		/* Disconnected while connecting */
+		/* fall through */
+	case NETDEV_RESULT_CONNECT_CMD_FAILED:
+		/*
+		 * Disconnected while connecting, or the kernel rejected
+		 * CMD_CONNECT before the BSS was contacted. Only skip the BSS
+		 * for this attempt, a local error says nothing about the BSS.
+		 */
 		network_blacklist_add(station->connected_network,
 						station->connected_bss);
 		if (station_try_next_bss(station))
-- 
2.56.1

