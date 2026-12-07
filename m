Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796627928;
	b=OlpbXHTZhPlpXwqR/pt50+fRWhQ3f+QfXPb/2+IHWm0SylZgyUnuBb4CkAQsH1iMXPED
	 1Pdzv4qAe+dsYs6ishfj29iZal3vtucVFEZ0sEv4b6nDKUOGtGRY7ZBNkCMky5QVOEa6r
	 miEyUK/ctCIon/lfLtQq6nxHQg0XnFIccpC4996Yh41aXEChh4evz4O4eEzpN4avbmH2z
	 SP98xJ9yRG3TsZmL2Vuy8KOmSq4URKh6iGSU7k+v8sM37N+shkmBJtuNkhaQeq/sZiorV
	 gBjYLbbPT1stk+2+A8hsv5dv6KY4Nz4Q5LAyTWvGdXOcOhttZ00ZC+ypJIUsO//xdZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796627928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=fZ8KaKHzeU8HVeqwAJnikphFWQqjTXnbGr9j4Vq0uJY=;
	b=FJZsrR4kdSgEjrE9mid1FyFOiuBDqfPa2r7qGTt53RZf/7dKPh67BW1mLgbAo/eGX05k
	 45GxRaAIJo3FQ3H7A9G74/+O3+D1BLg+zvJfMKLsDkj9lMs+FBrSiLNBAh9JCBi14IzOw
	 AAjY4BGiKy3b/9OuqDNpPcZ3XRi+cWUKhIegkDOVDFsmAYUdxg0YcMGnNhJ7JgUk/FOzE
	 YJw5/XrXBljcmwiMmFBdBxbfNj3Spo0/frcjWVLPqRVp63so1pE1YLjlESrXIAbtgkIOY
	 eAMmIsB09vxNZT6P/tdTNM2JcaX22gazLw3vlU1zO+ZK9pjb1NJiMgqTXuyLJZD2AzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OkZNrKbs;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E72D3606A31D
	for <iwd@lists.linux.dev>; Mon,  7 Dec 2026 07:18:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E72D3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OkZNrKbs
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so1200849b3a.0
        for <iwd@lists.linux.dev>; Sun, 06 Dec 2026 23:18:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796627927; x=1797232727; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fZ8KaKHzeU8HVeqwAJnikphFWQqjTXnbGr9j4Vq0uJY=;
        b=OkZNrKbsN+Q1mFqem3Sa9oBk5xSlijOLCoApFUH5B0vFEIdwCch8QD7/7n8+mgrfOj
         7NzpGHMl5Lvxz5maYTUQBonukBacJJdzxMPZj3NWVRzWLhX4hBeqp/t2gmUUcp0T5t5y
         fuK+YoKIM9FmDSidRJ6dg2pZ3QDScIQbjhaKQSFMHo6ugqSRP3mLPUFgNQTLxGux1xV3
         sUpWHEtV/Vw62EIsq8FvG+A2ZppHohODrwdkRE8clhH6jNZIBONu9kTSd9wr0RgoiNCD
         Eaogueu/2q6gvZoYGylt93MwOX7mk4qjPHiQF54I10pB5cZjv8+csZxKe8hQU93MFoln
         +yWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796627927; x=1797232727;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fZ8KaKHzeU8HVeqwAJnikphFWQqjTXnbGr9j4Vq0uJY=;
        b=q7lXgG+NTy1EJcdpS+l73bYUCVwhZ7ANNZXkFwhT3Mb4VPUrYRu2bxNSPB83OwAnUH
         n3rYGE1y/3psb1C2Orot8y66NI48iOJ4p4e+jnlEsri+f9DLDlt9Fh4zkB4/jX15nKuS
         4cpKHTqdtYDgBCO8TZSZVJf3wXJV1qfGfqd5ZN0Fd6aaFTAr9/NzeA+tKiQJxGwwr7Ea
         BTfK6xhRI6OmvjAekTZe7dB3MxJUM9CUkrhjDP02S/3b+fdTmEg0WbOhTxaCDQWw+Mvm
         zjlUejddNQlXv2wfZIph2baydN4Rqyz0lsMCzQzckRA38rHGA3l/y7/+q35swwjoVC4L
         z7fA==
X-Gm-Message-State: APuU4Z/DP/cTDvwuLCZtLWeX8Rxl7yZBatMA1TL28BkJJnvuW7P+g59S
	NxqDfxJasalTDDLeBLGr3yca1X7IlHvaAQdZp1DnI2lvnGbmdLl1nxgL0tTmS2c7
X-Gm-Gg: AZFdTZcLypPRi1waQfSUfAfgKEK0q9pnnlFNpZOA21S8m/IEVAdyh5FHFuSl2aQqgzX
	X1imao0n+hHQFI0kwIjlvkEwu+PfE/G8/hQsMioKYbIvUlnGmcDBSN+pOd3ZPsjMn4GXnSeoGTr
	aHa+Lu/mhtfqd+sWZZkCkD7PxSjGRiUCqRt+47h64/MPlL3f9NEQUlAzPCXrNdvsz/R8uKfy08m
	P0k+2k4VLbUlIqWpBjQT8OpWgVnCSOHM9ImtG5zf8QsBl6l5XxYSEDgDRFMipbsN0TaVrZDQJsv
	nqlskcLf07GShTksQ3MKPbofy4sUUSU5SqzhBDaeM79mDuXh56mnGjq09i4VCgPh8s9xuYcF8f/
	/Ahu+5+htJ05VoS0C+lbkMegehi+JAnYm+vySniFv7VGKqOH27Bw3346QcbXhgS1d/PezQAxtwz
	sg8CsDXu4viFZuuO4tgOXeFaPvHfS2rhaR2V335tvKju7gt2se9NNynow7voumjKp+amYQVOU1N
	CTgHlH5yht+IWxKgdw2uvxPecv/IwFmJfou0LVQeos2hy/QSndIt+GTbnwtRVl6FJop9ygJ87N7
	3EXLT4xM8iqF2W9DmASrvfN0Qxh70T/s+PF2hC0zoqmHer8jKfGj/39F4iHRRjw2DZwcHGlvs5J
	G0bEHFvwBilmmLcHrJdj02O7VdR47M26tuVfcIqrJvEpdKVGvNesdGynlpgqr
X-Received: by 2002:a05:6a00:2d1c:b0:8b5:f313:9f54 with SMTP id d2e1a72fcca58-8de2eda8efcmr9042305b3a.56.1796627927033;
        Sun, 06 Dec 2026 23:18:47 -0800 (PST)
Received: from quaternion.wireless.ubc.ca (dhcp-128-189-64-146.ubcsecure.wireless.ubc.ca. [128.189.64.146])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de12eb05d3sm5274187b3a.38.2026.12.06.23.18.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:18:46 -0800 (PST)
From: Kenneth Shen <keneneneneth@gmail.com>
To: iwd@lists.linux.dev
Cc: Kenneth Shen <keneneneneth@gmail.com>
Subject: [PATCH] netdev: reset SA Query state on roam
Date: Mon,  7 Dec 2026 00:18:20 -0700
Message-ID: <20261207071820.122319-1-keneneneneth@gmail.com>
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

* Clear an old SA query on roam so it doesn't disconnect a new link
* Allow only one SA query at a time
* OCV channel switch cancels a pending SA query and schedules a new one
---
 src/netdev.c | 98 +++++++++++++++++++++++++++++++++++-----------------
 1 file changed, 66 insertions(+), 32 deletions(-)

diff --git a/src/netdev.c b/src/netdev.c
index e639a1f..a213d4b 100644
--- a/src/netdev.c
+++ b/src/netdev.c
@@ -141,6 +141,7 @@ struct netdev {
 	struct l_timeout *neighbor_report_timeout;
 	struct l_timeout *sa_query_timeout;
 	struct l_timeout *sa_query_delay;
+	uint32_t sa_query_cmd_id;
 	struct l_timeout *group_handshake_timeout;
 	uint16_t sa_query_id;
 	int8_t rssi_levels[16];
@@ -831,6 +832,20 @@ static void netdev_preauth_destroy(void *data)
 	l_free(state);
 }
 
+static void netdev_sa_query_reset(struct netdev *netdev)
+{
+	if (netdev->sa_query_cmd_id) {
+		l_genl_family_cancel(nl80211, netdev->sa_query_cmd_id);
+		netdev->sa_query_cmd_id = 0;
+	}
+
+	l_timeout_remove(netdev->sa_query_timeout);
+	netdev->sa_query_timeout = NULL;
+
+	l_timeout_remove(netdev->sa_query_delay);
+	netdev->sa_query_delay = NULL;
+}
+
 static void netdev_connect_free(struct netdev *netdev)
 {
 	if (netdev->work.id)
@@ -870,15 +885,7 @@ static void netdev_connect_free(struct netdev *netdev)
 		l_timeout_remove(netdev->neighbor_report_timeout);
 	}
 
-	if (netdev->sa_query_timeout) {
-		l_timeout_remove(netdev->sa_query_timeout);
-		netdev->sa_query_timeout = NULL;
-	}
-
-	if (netdev->sa_query_delay) {
-		l_timeout_remove(netdev->sa_query_delay);
-		netdev->sa_query_delay = NULL;
-	}
+	netdev_sa_query_reset(netdev);
 
 	if (netdev->group_handshake_timeout) {
 		l_timeout_remove(netdev->group_handshake_timeout);
@@ -1435,6 +1442,10 @@ static void netdev_connect_ok(struct netdev *netdev)
 					netdev_operstate_cb,
 					L_UINT_TO_PTR(netdev->index), NULL);
 
+	if (!netdev->operational && netdev->sa_query_delay)
+		l_timeout_modify_ms(netdev->sa_query_delay,
+					1 + l_getrandom_uint32() % 5);
+
 	netdev->operational = true;
 
 	if (netdev->fw_roam_bss) {
@@ -4400,6 +4411,7 @@ int netdev_reassociate(struct netdev *netdev, const struct scan_bss *target_bss,
 	if (netdev_handshake_state_setup_connection_type(hs) < 0)
 		return -ENOTSUP;
 
+	netdev_sa_query_reset(netdev);
 	netdev->associated = false;
 	netdev->operational = false;
 	netdev->connected = false;
@@ -4619,6 +4631,7 @@ int netdev_ft_reassociate(struct netdev *netdev,
 	 * At this point there is no going back with FT so reset all the flags
 	 * needed to associate with a new BSS.
 	 */
+	netdev_sa_query_reset(netdev);
 	netdev->frequency = target_bss->frequency;
 	netdev->handshake->active_tk_index = 0;
 	netdev->associated = false;
@@ -4967,6 +4980,8 @@ static void netdev_sa_query_req_cb(struct l_genl_msg *msg, void *user_data)
 	int err = l_genl_msg_get_error(msg);
 	const char *ext_error;
 
+	netdev->sa_query_cmd_id = 0;
+
 	if (err >= 0)
 		return;
 
@@ -4983,6 +4998,10 @@ static bool netdev_send_sa_query_request(struct netdev *netdev)
 	uint8_t req[10];
 	uint8_t *ptr = req;
 
+	if (!netdev->operational || netdev->sa_query_cmd_id ||
+					netdev->sa_query_timeout)
+		return false;
+
 	ptr[0] = 0x08; /* Category: SA Query */
 	ptr[1] = 0x00; /* SA Query Action: Request */
 
@@ -5001,9 +5020,12 @@ static bool netdev_send_sa_query_request(struct netdev *netdev)
 		ptr += 6;
 	}
 
-	if (!netdev_send_action_frame(netdev, netdev->handshake->aa, req,
-			ptr - req, netdev->frequency,
-			netdev_sa_query_req_cb, netdev)) {
+	netdev->sa_query_cmd_id =
+		netdev_send_action_frame(netdev, netdev->handshake->aa,
+					 req, ptr - req, netdev->frequency,
+					 netdev_sa_query_req_cb, netdev);
+
+	if (!netdev->sa_query_cmd_id) {
 		l_error("error sending SA Query action frame");
 		return false;
 	}
@@ -5174,6 +5196,17 @@ keep_alive:
 	netdev->sa_query_timeout = NULL;
 }
 
+static void netdev_send_sa_query_delay(struct l_timeout *timeout,
+					void *user_data)
+{
+	struct netdev *netdev = user_data;
+
+	netdev_send_sa_query_request(netdev);
+
+	l_timeout_remove(netdev->sa_query_delay);
+	netdev->sa_query_delay = NULL;
+}
+
 static void netdev_unprot_disconnect_event(struct l_genl_msg *msg,
 		struct netdev *netdev)
 {
@@ -5188,7 +5221,7 @@ static void netdev_unprot_disconnect_event(struct l_genl_msg *msg,
 		return;
 
 	/* ignore excessive disassociate requests */
-	if (netdev->sa_query_timeout) {
+	if (netdev->sa_query_timeout || netdev->sa_query_delay) {
 		l_debug("SA Query already in progress, ignoring");
 		return;
 	}
@@ -5227,7 +5260,12 @@ static void netdev_unprot_disconnect_event(struct l_genl_msg *msg,
 		return;
 	}
 
-	netdev_send_sa_query_request(netdev);
+	if (netdev->operational)
+		netdev_send_sa_query_request(netdev);
+	else
+		netdev->sa_query_delay =
+			l_timeout_create_ms(0, netdev_send_sa_query_delay,
+						netdev, NULL);
 }
 
 static void netdev_station_event(struct l_genl_msg *msg,
@@ -5367,8 +5405,6 @@ static void netdev_roam_event(struct l_genl_msg *msg, struct netdev *netdev)
 
 	l_debug("");
 
-	netdev->operational = false;
-
 	if (L_WARN_ON(!l_genl_attr_init(&attr, msg)))
 		return;
 
@@ -5388,11 +5424,14 @@ static void netdev_roam_event(struct l_genl_msg *msg, struct netdev *netdev)
 		return;
 	}
 
+	netdev_sa_query_reset(netdev);
+
 	/* Handshake completed in firmware, just get the roamed BSS */
 	if (is_offload(netdev->handshake))
 		goto get_fw_scan;
 
 	/* Reset handshake state */
+	netdev->operational = false;
 	nhs->complete = false;
 	nhs->ptk_installed = false;
 	nhs->gtk_installed = true;
@@ -5412,17 +5451,6 @@ get_fw_scan:
 					NULL, netdev->user_data);
 }
 
-static void netdev_send_sa_query_delay(struct l_timeout *timeout,
-					void *user_data)
-{
-	struct netdev *netdev = user_data;
-
-	netdev_send_sa_query_request(netdev);
-
-	l_timeout_remove(netdev->sa_query_delay);
-	netdev->sa_query_delay = NULL;
-}
-
 static void netdev_channel_switch_event(struct l_genl_msg *msg,
 					struct netdev *netdev)
 {
@@ -5456,11 +5484,17 @@ static void netdev_channel_switch_event(struct l_genl_msg *msg,
 	 * zero and 5000us, and then initiate the SA query procedure"
 	 */
 	if (netdev->handshake->supplicant_ocvc &&
-					netdev->handshake->authenticator_ocvc)
-		netdev->sa_query_delay = l_timeout_create_ms(
-						l_getrandom_uint32() % 5,
-						netdev_send_sa_query_delay,
-						netdev, NULL);
+					netdev->handshake->authenticator_ocvc) {
+		uint32_t delay = netdev->operational ?
+					1 + l_getrandom_uint32() % 5 : 0;
+
+		netdev_sa_query_reset(netdev);
+
+		/* A 0ms timeout is disarmed. */
+		netdev->sa_query_delay =
+			l_timeout_create_ms(delay, netdev_send_sa_query_delay,
+					    netdev, NULL);
+	}
 
 	if (!netdev->event_filter)
 		return;
-- 
2.56.1

