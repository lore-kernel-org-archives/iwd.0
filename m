Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796960158;
	b=asyxN2PiT2SShQB3FTMH82ShBLIJojbZqgDLpJ9zy2MsKJiiqhHQbi6t9e9vr1YAr553
	 WVA+ggOUsuQJA3THdmcRY0vx9fL7tC6FW1qCvRpZisrieLhI1FOmLbN5nYyuiem7++7zz
	 MYLpPrW+2H+RxUvldn0CREl1hWZOP+0aRx+1LKgsyDugzqN63VIrvUS7FjZsICTOruZsm
	 9yqWXv3lo2gB6j6XisOfbTdshCrJdNi13BULctTEWbBGs0x9DUyDV6si5aJh4rMiozYt3
	 gD0GxwcrGWrxq20twRBNAF56ujmFWpyKLyHyrLA6Bx3jdxyBHHAR0uJdPF0CVriwU8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960158;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type;
	bh=88wPSagCperSiUN/HiCapmXyXip+E5jUVKG+Pj44hz8=;
	b=OrRbybskv4KFZHgAr4okWZrcbMi7BdyFfmLJTNPIFey000XBFPmrJc38StR/8Cu/iTGr
	 DOtIivZfNKqLHVoFjkvyVRAzdxJ0ngfjLkli/WR2gl2jlMQRF/D3gMSU6GFTo2Dwgf8o2
	 nPUWdcK4hg5r+eOUSa5T0yYngD7jAQ5Ydb9db4ee6X5eHfscr5G+SpdYCoV5Bnv9s7AXF
	 Yewy5XKx3rLcl8xp0fn8gTgML5t8vtqdW/z+lqU6izj7yX8FTAgSfCo85hLGTSAiQv4eF
	 vbJr3J3uuE2K54ZkvXzSkkpD3pKrfO8qd9oLEdeBuBccoClvmYcI1S26VShRHojBolA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pcad.it;
	spf=pass smtp.mailfrom=pcad.it;
	dkim=pass header.d=pcad.it header.i=@pcad.it header.a=rsa-sha256 header.s=protonmail2 header.b=j+Ivtjpb;
	arc=none smtp.remote-ip=79.135.106.24
Received: from mail-10624.protonmail.ch (mail-10624.protonmail.ch [79.135.106.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6159606A31A
	for <iwd@lists.linux.dev>; Fri, 11 Dec 2026 03:35:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6159606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pcad.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pcad.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pcad.it header.i=@pcad.it header.a=rsa-sha256 header.s=protonmail2 header.b=j+Ivtjpb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pcad.it;
	s=protonmail2; t=1796960154; x=1797219354;
	bh=88wPSagCperSiUN/HiCapmXyXip+E5jUVKG+Pj44hz8=;
	h=Date:To:From:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=j+IvtjpbusrxxOsFD3AZnmLNLVgDNOGalG0W5d3ebydkm592lUX8I9MMC+qbg7OOF
	 rULrpu9j7RU+fg3MvovtsavmZSmk34vchkwQX62b3/liunO1dUtwXHdGX2989aI6Uh
	 1WqH065j3ofPXMJr9nnXRmcmxLWYmytNB1fkLsV2npQODdGkG0MFjDLr/0HgKVJCEl
	 vC+9StY0Ij62b9Evopy6+5eeiZrKqwUzNLmLW/RIwyL8WElYG3CbDpqrhIFfFNIXuy
	 SxkHmy0Bv27s3W/l7hVk0kQtJNS749Kdo+kgADYOb9/DS6SX8FvP4mVLAqpEn549A2
	 0J4NkzQd3+dYA==
Date: Fri, 11 Dec 2026 03:35:50 +0000
To: "iwd@lists.linux.dev" <iwd@lists.linux.dev>
From: Pier Carlo Cadoppi <dev@pcad.it>
Subject: [PATCH] netdev: clear in_reassoc once the reassociation completes
Message-ID: <80Uy7pYBJw_Bef_TCn8QYu97NfnptHsDUkvFtBqYHYyEKVd5igxYaFKEqg7MCfMVeuzGBA__9ids28eP5g31oUOvcD-jmvDXQR6oWZyzS6Y=@pcad.it>
Feedback-ID: 200571071:user:proton
X-Pm-Message-ID: 437ec8485dda4a1eac6ace4cfa68b3443e050a3e
X-Mailing-List: iwd@lists.linux.dev
List-Id: <iwd.lists.linux.dev>
List-Post: <mailto:iwd@lists.linux.dev>
List-Help: <mailto:iwd+help@lists.linux.dev>
List-Subscribe: <mailto:iwd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iwd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iwd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; protocol="application/pgp-signature"; micalg=pgp-sha512; boundary="------39a837facac8f164602159f50b57030e8355b6b60c7ce123c85531fe8417ef39"; charset=utf-8

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------39a837facac8f164602159f50b57030e8355b6b60c7ce123c85531fe8417ef39
Content-Type: multipart/mixed;boundary=---------------------027a98cb21f00fba3ec455bd4fd1589d

-----------------------027a98cb21f00fba3ec455bd4fd1589d
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;charset=utf-8

After iwd roams to another access point on a fullmac driver, it
ignores any later disconnect that the access point did not send
itself, for as long as that connection lasts. If the link is then
lost, for example because the signal disappears, iwd keeps believing
it is connected and never reconnects, so the device stays offline
until something outside iwd steps in.

netdev_reassociate() sets in_reassoc, and netdev_disconnect_event()
ignores any disconnect not issued by the AP while it is set, because
CMD_AUTH/CMD_ASSOC produce such an event as a matter of course. The
flag is only cleared by netdev_associate_event() or when the
connection is freed.

On a fullmac driver, a reassociation that takes the CMD_CONNECT path
(PSK, SAE offload, or SAE with a cached PMKSA) never produces an
associate event, so after a successful roam in_reassoc stays set for
the rest of the connection. When the driver later reports a locally
generated disconnect, such as a beacon loss, netdev_disconnect_event()
drops it. The kernel has torn the link down, but iwd still believes it
is connected: station stays in the connected state and nothing
triggers a reconnect.

Seen on brcmfmac (BCM4387, roamoff=3D1, WPA3-Personal with SAE offload):
a locally generated disconnect 5 seconds after a successful roam, and
another one 3 hours after a later roam, were both ignored. Each time
the station stayed "connected" with no link until an external
watchdog cycled the radio about a minute later.

Clear in_reassoc in netdev_connect_ok(), as is already done for in_ft.

Assisted-by: Claude:claude-opus-5-5
---
I couldn't trigger this on demand. A deauth from the AP takes the
disconnect_by_ap path, which the guard doesn't drop, and switching a
band off on my AP (a FRITZ!Box) sends a deauth too. An
"iw dev wlan0 disconnect" from outside iwd gets -EPERM, since iwd owns
the connection (SOCKET_OWNER). The evidence is therefore from real
events.

Unpatched 3.12, with -d:

  02:52:10 netdev_mlme_notify() MLME notification Connect(46)
  02:52:10 netdev_connect_ok()
  02:52:10 station_reassociate_cb() 2, result: 0
  02:52:15 netdev_mlme_notify() MLME notification Disconnect(48)
  02:52:15 netdev_disconnect_event()
  (nothing from station until a watchdog cycled the radio at 02:53:12)

"iw event" reported that disconnect as a local request, and there was
no Associate(38) event in the whole boot. The second outage (06:17:02)
has the same shape; the last connection change before it was a
successful roam at 02:53:25.

Patched 3.12 on the same machine, over the following night: three
locally generated disconnects, each 7 to 30 minutes after a successful
roam with no disconnect in between, so each would have been dropped
before. All three were handled and iwd reconnected within 3 seconds:

  00:21:28 Received Deauthentication event, reason: 0, from_ap: false
  00:21:28 event: state, old: connected, new: disconnected
  00:21:31 event: state, old: connecting (auto), new: connected

Joel Reymont's out-of-tree series for full-MAC reassociation [1], which
I haven't seen on this list, also changes this guard (its patch 3/7
stops ignoring local disconnects during a CMD_CONNECT reassociation).
This patch only fixes the flag staying set after the reassociation has
succeeded.

[1] https://github.com/joelreymont/omarchy-mx-wifi-drop-fix/tree/master/fi=
xes/iwd

 src/netdev.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/src/netdev.c b/src/netdev.c
index e639a1f8..0c2351d2 100644
--- a/src/netdev.c
+++ b/src/netdev.c
@@ -1451,6 +1451,7 @@ static void netdev_connect_ok(struct netdev *netdev)
 					netdev->user_data);
 		netdev->connect_cb =3D NULL;
 		netdev->in_ft =3D false;
+		netdev->in_reassoc =3D false;
 	} else
 		l_warn("Connection event without a connect callback!");
 =



-----------------------027a98cb21f00fba3ec455bd4fd1589d--

--------39a837facac8f164602159f50b57030e8355b6b60c7ce123c85531fe8417ef39
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

wrsEARYKAG0Fgmsbb4gJEIRNRGyspnDsRRQAAAAAABwAIHNhbHRAbm90YXRp
b25zLm9wZW5wZ3Bqcy5vcmeLrL3GAVIi/LfZPi+wqQvMnUeHSto7UAHe28T0
JsOp4RYhBEJ8eQ3D+l69GhVwaoRNRGyspnDsAABCXwD/Sr/lSgfSAUoGH82t
/n/xcpq8Ox9CVAdCIPz/YCz43B0BAK7wR2XCHEB3KoTzyHlvVFr9TQ73OtdC
fNhchP8jWMoA
=RJp6
-----END PGP SIGNATURE-----


--------39a837facac8f164602159f50b57030e8355b6b60c7ce123c85531fe8417ef39--

