Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796919566;
	b=AsVzgsWV1gCFednBh4BW52bQCffub+uM2hBms4SjmH+QZbscreRJg7QvLFFZQvONvUOL
	 +SLQC4z/8L93NRfFPEVstUFiM0FdpSn3DU9cYdyhVIFxiYh8pYdoEpieiW6DW+aB5ECzz
	 PQ1++Y9hQXTQnZWeosnFRCIS9zMfbx26czxMTuKW0sE/7Dgo9eoZhoTjqwBWTAJgHb5R1
	 brYJmSTGT5xmX67Xia71YQZJrmkM3Y+esgZ4wdR9cW3qxg52mjnYcY1w5if5Q1ywOqr5H
	 +/m8w/6jnH8T1Qrgw6JQPKe+pu1zbfxoZBAHkfpKO3Lf/mo7GKm+1vt36LM2jvrY3cA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=Fud4sI+ZEma8CNW5s69SKH4Q9ZhV6jsw+428mti/e+I=;
	b=qkithVA9wXIystSXRQ9zeSG6SFEogA8jwE6hULIyyPQYc44wbFD2U44LVCQZF436p8C5
	 ozZFXKZ2lg26VY6ZS40EUaIlr03wgUZaXAMu2vX8CgrsZLW4h4Y6wGAnIDGy9Uz6KGzEY
	 5dv9De/fSuxqvkmVLtA675gChQe7beRN+tGglZRdWINTxAS1+f1o4k3WMmyLDu4Q6AofN
	 OR8sxmuvQerCUJyu++PLPPok0IjpPrxV5Epq67N7tBycfvhsOufJupeVOJbNtpTW6RhYS
	 v3gAoP4JpSTBa69vKeoW9kwKMJIG3+dup+310u31s2q/z+ouRGe/+SNAOyU0PHn3/cQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VtpPAU0E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78F59606A33C
	for <iwd@lists.linux.dev>; Thu, 10 Dec 2026 16:19:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78F59606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VtpPAU0E
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b887ca9f5cso3520415a12.0
        for <iwd@lists.linux.dev>; Thu, 10 Dec 2026 08:19:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796919564; cv=none;
        d=google.com; s=arc-20260327;
        b=jUpv5N7Aqc54GLZptNihbJrkSzSYSfI9S70/0qTb16j63R4L+cjTWzK7JmJ08j7l1v
         KeSW21AQxNU0LgpEZQc0pCGNwD3fFsAaQ0GB8WDiy9G2bCcQf2BuLkP7qGxQEo8Owv5W
         tFgMSfEa2qYJGO+2Yy9P6VZSuAoXoBYsDyCi/wDjiXckfGw2Gw4mqLL9vU1DZK/INZcW
         7jqWUyclk5Teik2/K29oDJsTUdquXm68g9d1MCHk1MyLLbMbeinUwZZ7vjK+sfRJfUsR
         YavVguRm1XIn7EbrHM/6Vpb/7iarFrw6+S1PNjcCE93jIA+5/umyZlUnAYGRwnziYJP/
         qcCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=Fud4sI+ZEma8CNW5s69SKH4Q9ZhV6jsw+428mti/e+I=;
        fh=LVwSdJJT2poHpWJpvI73c3fFqaJVA08Td3ZAiex6+kI=;
        b=ctlHHClCvLy6nYRXvVxrW368RpF2kkZKnXE87Kxicg7hV/F0m3bv/eknWuedLeedl/
         gdd2kemVAPk/S+rNZpUQCV0lQZKCmbgClfbfMkKNZEMiIOmBfU293NIFoFTSFxgmqOXU
         tdZUGTQ7yqYvOQaERrloNjy4xgtTUs2pn1pGLYWiHp8BaOF3yM5F4Y+8sefATcgKFcVv
         yGY3XfGao/9xd/T0m7tBxK79s7KqGQV6vEBweRzkwEK156sxEyON96A3RnMcVbEmFoa3
         JCo1lhzqRRp9q/vV3NCOjv8eOylanrXy5sfPsFfApjynE1S9u/8wjJK1kBk70mydaVI+
         IFRQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796919564; x=1797524364; darn=lists.linux.dev;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Fud4sI+ZEma8CNW5s69SKH4Q9ZhV6jsw+428mti/e+I=;
        b=VtpPAU0EmHjYa2hFK4oGRulxhDCuYTJjm4SRu5aln/ppRMFBjCHRn0jWi4l9vZ0bZZ
         lTobcNnx9e39BVafh4IwQnkmzTPZbOf/sugOpwVinAs5uNF8q0PssGBvhLuOb+Cx8MHx
         HVK6BXEUxDTdSXgsJ+sE/PUYjgn2vmJtIXSNt79dPb4tPsMQX0W8Q9lrn3P+rYrVjIQV
         eNnzHEqcIbUOD4074ldLN8MOLvNyoxDt0oaLbb80K6zroY+QU/ZaMy+E0tVns7BNlOJx
         FLlGh5yYaCo+3xRzxyxsHL4/r5124zxGSfIek2YlHK3TQHJaGf4cBwNBV+Z4fpZvCACb
         EitQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919564; x=1797524364;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fud4sI+ZEma8CNW5s69SKH4Q9ZhV6jsw+428mti/e+I=;
        b=JNb9vgWQKAvAUQwqKgrXrUFhQg+6IWRd0Ri9QMJtUIePd6HNapA5foionTIePWg1Fs
         N+HDB1NIUXomsoDFF8k6Gi5yaAHK7vBhxqtORIw8buxUocoogmcX1b1ZnqKP7zCb0h/Q
         3OO/eV2RxoXo07OY1VuULSd4/Nn7SoHv889jEZPGdoAmKXEMDf5fU+AFGDmA+n7aQUmf
         nGvNULmmX50dvPMmZg9bnZX6Ug65BBEPnWXn9cCWo62k77csXcyjyA0mzczqkgN6QBm/
         SRRIZaZVtjOvyiDGVl1C2ywrkbnoV2B9CtWpkPgWLbKmEJcUldvf7iNLL9X9b0zjEFsH
         tbcw==
X-Gm-Message-State: AB4q+uEWmBSc8zIs7PIJZIYZZ0Nv9cIxYICYmaBClygZFx7YTcM7VLGt
	jil86dIufmUGpFsFlASeWta3QnO9uxXBUMM3/pxwK8xXOdXc5uQ4aZbnEPJfen59kDBEyR4l5Ci
	pXpwx/KaPW8PwPVBmNuzTgVvR1AzpAFS6Oa7pb+lgYA==
X-Gm-Gg: AZFdTZeTl3C5FTEw6i5PpDBV7Ka+a2TomtL+SsEk8QQmSGRXtssJBEBzC4heTJBnLio
	ijM95WHVV6l+/SIyEgRs3RCvAgK9z3IHsUmH+wifbVhpnw8IDOBei3U9RED1jaGngyly8c3uk9J
	CegOPcS7vTsrY8OcWjixXDfUPlhT3d7Ucbbs4IWrCxXt5PbRC6pmEF4lu+88ZTWx6CFrdcWGuMP
	05bdy8c2c+2EyygDuKKclhhwSTdXQEdg/19+QvOPLzlj1GpwZU8hWIBWoMVhmZLiht8DKamqpIT
	JwV8vE2wQtZQTVSVjTsImUXCuqbLBZDOdzrekfKWoafoNBHFEW9xZaXaiNmIR7MJ7qxW+qtB3zT
	xTEHVt2LyQjYYL3WUBshaMYSpy/z70m6LrQrKGs5Za/B29B+s+5Sc3F11qYs=
X-Received: by 2002:a05:6402:c710:20b0:6bc:9144:7918 with SMTP id
 4fb4d7f45d1cf-6be65e54267mr2732934a12.20.1796919563762; Thu, 10 Dec 2026
 08:19:23 -0800 (PST)
X-Mailing-List: iwd@lists.linux.dev
List-Id: <iwd.lists.linux.dev>
List-Post: <mailto:iwd@lists.linux.dev>
List-Help: <mailto:iwd+help@lists.linux.dev>
List-Subscribe: <mailto:iwd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iwd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iwd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Fouad beh taher <fouadbehtaher@gmail.com>
Date: Thu, 10 Dec 2026 18:19:11 +0200
X-Gm-Features: Aa3M54riHUUuW4nQWRM3GDZmU3ZevYQI0PmYxArTI5YkcFpjcaaIs2CUmQ6goYQ
Message-ID: <CAM1n+LqbFFOY5vanNVEUgn8B8Ofd=1cPpF0F3unLecNE482SjA@mail.gmail.com>
Subject: [PATCH] ie: reject FT subelements that overrun the IE
To: iwd@lists.linux.dev
Content-Type: multipart/mixed; boundary="0000000000004a02a6066249f077"

--0000000000004a02a6066249f077
Content-Type: text/plain; charset="UTF-8"

ie_parse_fast_bss_transition() walks the FT subelements without checking a
subelement's declared length against the bytes left in the IE. `len` is a
uint8_t holding the remainder, so a subelement length larger than the
remainder makes the memcpy() in cases 1-4 read past the end of the IE, and
makes `len -= subelem_len + 2;` wrap: the loop keeps walking while the bytes
it reads keep len >= 2, so how far it reads depends on heap contents rather
than on the IE length.

An AP can hit this with one (Re)Association Response or FT Authentication
frame carrying an FT IE whose last subelement declares a length it does not
have. ie_parse_fast_bss_transition_from_data() is called on AP-supplied
frames from netdev.c (assoc response), ft.c (FT authentication) and fils.c.

In the running daemon the frame sits inside ELL's netlink receive buffer
(genl.c: unsigned char buf[8192]), so the read normally stays inside that
buffer: garbage in the r0khid/GTK fields at worst, no crash. Without a
sanitizer the parser simply returns success on such input, which is why the
missing check is easy to miss.

Reproducer, with the 2.3 source built with -fsanitize=address: a 123-byte
association response frame with the FTE as the last IE and subelement 3
declaring 48 bytes with 2 remaining:

  ERROR: AddressSanitizer: heap-buffer-overflow ... READ of size 48
    #0 __interceptor_memcpy
    #1 ie_parse_fast_bss_transition src/ie.c:1880
    #2 ie_parse_fast_bss_transition_from_data src/ie.c:1925
  0x... is located 0 bytes to the right of 123-byte region

An unknown subelement id with length 0xf0 gives a READ of size 1 at
src/ie.c:1844, 238 bytes to the right of the same region. The driver and the
ASan logs are available on request.

Fix: reject a subelement that does not fit in the remaining IE bytes, before
the copies and before the len update. Valid FTEs built by
ie_build_fast_bss_transition(), and a hand-built one carrying all four
subelement types, still parse to the same values.

Signed-off-by: Fouad Taher <fouadbehtaher@gmail.com>
---
 src/ie.c | 9 +++++++++
 1 file changed, 9 insertions(+)

The patch is attached as iwd-2.3-ft-bounds-099a4d4f.patch.

--0000000000004a02a6066249f077
Content-Type: text/x-patch; charset="US-ASCII"; name="1-iwd-2.3-ft-bounds-099a4d4f.patch"
Content-Disposition: attachment; 
	filename="1-iwd-2.3-ft-bounds-099a4d4f.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_mxhrhfa80>
X-Attachment-Id: f_mxhrhfa80

LS0tIGEvc3JjL2llLmMKKysrIGIvc3JjL2llLmMKQEAgLTE4NDQsNiArMTg0NCwxNSBAQAogCQlz
dWJlbGVtX2lkID0gKmRhdGErKzsKIAkJc3ViZWxlbV9sZW4gPSAqZGF0YSsrOwogCisJCS8qCisJ
CSAqIFRoZSBzdWJlbGVtZW50IG11c3QgZml0IGluIHdoYXQgaXMgbGVmdCBvZiB0aGUgSUUuICBX
aXRob3V0CisJCSAqIHRoaXMgY2hlY2sgYSBkZWNsYXJlZCBsZW5ndGggbGFyZ2VyIHRoYW4gdGhl
IHJlbWFpbmluZyBieXRlcworCQkgKiBtYWtlcyB0aGUgY29waWVzIGJlbG93IHJlYWQgcGFzdCB0
aGUgZW5kIG9mIHRoZSBmcmFtZSwgYW5kCisJCSAqIG1ha2VzIHRoZSBsZW4gc3VidHJhY3Rpb24g
d3JhcCBzbyB0aGUgbG9vcCBrZWVwcyB3YWxraW5nLgorCQkgKi8KKwkJaWYgKHN1YmVsZW1fbGVu
ID4gbGVuIC0gMikKKwkJCXJldHVybiAtRUlOVkFMOworCiAJCXN3aXRjaCAoc3ViZWxlbV9pZCkg
ewogCQljYXNlIDE6CiAJCQlpZiAoc3ViZWxlbV9sZW4gIT0gNikK
--0000000000004a02a6066249f077--
