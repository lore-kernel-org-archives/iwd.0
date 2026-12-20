Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.36.144.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797771241;
	b=1MP8I6DtcLHHTFUUlXI5PkqhHCpjcYQTlj40kzVD/5BaZu9UjSZgNNAcmxqHR1lnV3j7
	 yP+BVGxDxVbrPENEkHoomJWbBNSXiHhUrDhPaazORkqVD12U35ELZ0R51giRjejf/0XX1
	 tOZsRrNZ3XrUt9cEgqwLcD1WLW7tvrvh+JaYttwz2sjiR8tUNZO1808yBmaEn/BRByAHL
	 GHNedVO/zqOopIznQo0JOkeSb4ciOZj16nmgMJMboGg28kG9/gmQRk3wAYJ4mdxJdSCcR
	 4T/tB8m6gz/JB+tOollb9AZeNAqpiiKyG6/af0yv6auaqzMDugOwKr6OZWLPd4QgAeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797771241;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=rFvc5tYOoUP5kjAvfyMSRyWLaVgbtBeG0TXk1XaETSw=;
	b=huI5UfTyNHKwb03jomCXdAPul0GJym57vEV1kiO+u8BdJfPxgkh1VtuBF7RcjbzIaXtH
	 wuAJ+z5OjaHbxYPZnBSiUaOBET+xN7wULhA1NWfzFzzUPACEcsmr/DltHb2EowjaqlE8v
	 BiahyXM946jIkN9d+32Jo65CODuV84wEGpRwhoy9sWc/m4Oq5RB8rHIxwiRtm8RTMbvkZ
	 26l/13BqFyFF7WwBvW0y5G9zSGQxpKcA5lSNIHGiTxQVOHppEQvn3q8tuIo9TPQMK7mej
	 QNCL0VGA3WA8ZTHDz1kKWWG7UKwI95NOzWBfFzyx2tiyrK7P66AvRIiAwCy7yqbQFDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yoxcu.de;
	spf=pass smtp.mailfrom=yoxcu.de;
	dkim=pass header.d=yoxcu.de header.i=@yoxcu.de header.a=rsa-sha256 header.s=dkim header.b="J+wuF/Jx";
	arc=none smtp.remote-ip=194.36.144.171
Received: from morty.yoxcu.de (morty.yoxcu.de [194.36.144.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1045E606A31A
	for <iwd@lists.linux.dev>; Sun, 20 Dec 2026 12:54:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1045E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=yoxcu.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yoxcu.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yoxcu.de header.i=@yoxcu.de header.a=rsa-sha256 header.s=dkim header.b=J+wuF/Jx
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 184111D824DE;
	Sun, 20 Dec 2026 13:53:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yoxcu.de; s=dkim;
	t=1797771238; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=rFvc5tYOoUP5kjAvfyMSRyWLaVgbtBeG0TXk1XaETSw=;
	b=J+wuF/JxGQbZ+YpxeWacX/xYGUbRxokqfGXigYbuLAjRD/lMrSpFSr7ZUrcDkcQqrRo2Uv
	G6M1sbNAHv25ckHF+DTEVZpU1N0AmZuuTyay9+GfqyObgKoeUyy4YYhGbvjySGyAGu34kU
	IP8ugqtIFnWS08ETHqyBDPtM1fdsadvFkLtRMa0eji1OEOJ4XIQe8w4EThTbNOCMgWELKu
	rLFEsooFStVUFcZzbOH9K1P07VQOxf2kGceaKDOxquIFFof0w5W3E8yoEa0gbzhOUygLrG
	Rx7wCvAnT3nOcEyaMSg/0KpRhM16xfOvBrVSPj1lDiwAArCLaTkUmJ2d33ZW4A==
From: Michael Auer <mick@yoxcu.de>
To: iwd@lists.linux.dev
Cc: =?UTF-8?q?Jaakko=20Sir=C3=A9n?= <jaakko.s@iki.fi>
Subject: Re: [PATCH] netdev: cancel CMD_CONNECT with CMD_DISCONNECT
Date: Sun, 20 Dec 2026 13:53:53 +0100
Message-ID: <20261220125354.2501114-1-mick@yoxcu.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261204121428.3542476-1-jaakko.s@iki.fi>
References: <20261204121428.3542476-1-jaakko.s@iki.fi>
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
X-Last-TLS-Session-Version: TLSv1.3

Hi Jaakko,

I hit the same bug on different hardware: a OnePlus 6 (WCN3990, ath10k_snoc,
mac80211), Linux 7.1-rc1, iwd 3.12, NetworkManager with the iwd backend.
A connect cancelled during authentication ("aborting authentication ... by
local choice") left every later connect failing with "connect-failed,
status: 1", with no kernel activity, for 22 hours until iwd was restarted.
NetworkManager reported it as "no-secrets".

I repeated the cancel on the phone (connect, Station.Disconnect after
30-150 ms, then a normal connect), 20 tries per build. The two builds
differ only in your patch (3.12 plus three unrelated local patches):

  without the patch: 10 cancels hit authentication. After 9 of them the
                     next connect failed (iwd logged "Unexpected connection
                     related event -- is another supplicant running?" and
                     connect-failed, status 1); 4 times the link stayed
                     down until iwd was restarted.
  with the patch:    12 cancels hit authentication. Every following
                     connect authenticated and associated at the first
                     try, with no connect-failed.

Tested-by: Michael Auer <mick@yoxcu.de>

I used an AI coding assistant (Claude Code) to analyse the logs and run
the tests. The results are from my phone.

Thanks,
Michael
