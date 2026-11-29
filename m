Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795995335;
	b=dAZ1UfzZr8WhO6P5hN/Hd8uPe6efOwP36IrFiZdjAaltgkLEXux7kV3UTVI8bOs/N/fU
	 IB/QNV/5tYQEpk5vXEK9dDuT1j8bma0duvEP570+kh8HfKWuZR4m8TL8Z/atl+Aj128Yn
	 uqXZg4LAPCQSDxX+Y23hq/enXqYFj0f2L6CMSUqrxN2pmG+qx/qDS9YWiN1LeTrJnsKoz
	 9fVQdAOaSotN1/b48mzmjFrB1SDDEcbC3BLhtn5wDBRKncTafObHcHnhBibfHMKC7wjpe
	 FijXLUsdp5X2gaY0Kq8E9eJJdB4CsVXeg2QqWlR0cjNPVRnbF7xHkJIn6qMy3FA+o6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795995335;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=wjunn4+x2QEs4HRrQcozT7INn2DM0lGSHIZkmkDz3T0=;
	b=qffg/bSmPdazW4Fnni7D7aQW250bl4ih/LtZjGWgIXQKKP6zQcXG4RURHqM7cF8bwyTb
	 Y4DItwptbOMfkwI0Sz0zbZ/wriVbY1B/Df3dY/WlPJ9r6Et3hxDeSYEsvMGHNwxvRoHGz
	 5e7fjK74RaBbwKqG2QsaHD+HE74EfSsSz6K9MhvNK6U0UWYsFp91TrWslJdVZsWR9JgdO
	 6Bla0SjHmElPYH6lz2rPSpx13BalSMH2WXm7Df1WjQOyYjbiFNKu7fHWgIiDFtx1ptKzA
	 WcBVecfTrwhgtprZPiYGwX55A4HowHsmNHtCUYEOMzC+mWNRcAYiIYEkGXEkN1vugYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D8qrEEV3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53073606A31C
	for <iwd@lists.linux.dev>; Sun, 29 Nov 2026 23:35:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53073606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D8qrEEV3
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-33fb4680717so1011901eec.1
        for <iwd@lists.linux.dev>; Sun, 29 Nov 2026 15:35:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795995334; cv=none;
        d=google.com; s=arc-20260327;
        b=Nd9lvKma3ttOgPtpqLf6rmx7gxNQQgVSthqCIQB9jHa9gQehiyBc5UKEZXRHMs1TSs
         lsln43Ned9mVhfSEmUy3a80ZBiL/PmX+982HWrgyNoAz8HYgWdUndI+ioG3lkkq3Gh9u
         OBufHkRLJUfjRPob1s2ElgyuFodWPtedaCbYzCjtvatCLWdjH9xpvkQ4PFf0Y+FqvjM/
         snMxrMv9ZHCGAYptSIjcTZuJrNFRDpaYd710iueaVrUsGi1oGttBVm7bxvALk0Q9fKoP
         VIKEgDwwK2gJBOFu61K7lIvqIzTpqaXxqARcyct33gvXXPG13zm0ajz04KbhuFqVk9V2
         3/yQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=wjunn4+x2QEs4HRrQcozT7INn2DM0lGSHIZkmkDz3T0=;
        fh=LVwSdJJT2poHpWJpvI73c3fFqaJVA08Td3ZAiex6+kI=;
        b=mWlA4B6+RmOmAQIx5YwFzQd/r6UFSIua9fs2UCARlbaT1r93BN5GKZGbWqMZVEEPvh
         jAQSwEsKN+ZhE1DEWFR8YD0gATMLMmFfaH0uSVgs19IrLb/YA838sWDNyIajvNGp/7AN
         vBBbnnExgUPOt9HgOIJWCw7amSHzwaB9IIdRWDG1fTAcy92QK/ELvME8048G5V2ysRgz
         LE8ChZ3qTK+eXeel5HfcPjWbaOEQHS5cYFH6zPCvPIlloZLMOVSlezqvxeopqrmAJ4PG
         91+nIyQjrgwVj8l7Ews8lOroNvlq8BUhiIRVVLFcDLslawaav+BzQ4LNOuB6NfM5GXxL
         Lseg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795995334; x=1796600134; darn=lists.linux.dev;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=wjunn4+x2QEs4HRrQcozT7INn2DM0lGSHIZkmkDz3T0=;
        b=D8qrEEV3L2m/Ox/HRxRFLCTgY7vMkgECHluTxyHho7zI6YVgB3fde+3Jz3KiNiX83J
         HcyTj4HF5Y9QSe4x38+vF8GQSVRqTWf7GjtA2yOUbA+7kVWV4ERKhCPAYqvfntx3gC8j
         NuOXuri8Mv3tvsfaKI/FwDOW5PTgK43tYmhFqmX4TxxjT/Zgm5vJhOtAUZryPKrWAJFA
         TN67OmIke0O8sWUt+tPyEsYOkAFvSLqd7lo9lzZxrl9Al2J/rbF7foSMF0VGqoHOPtk4
         W1ntqSuRYo6LMqj2pseMvjgup6Xi/ny6wA8Zv9qeGU4Xqksexbz91PHyzF0e9ms7E/UM
         piLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795995334; x=1796600134;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wjunn4+x2QEs4HRrQcozT7INn2DM0lGSHIZkmkDz3T0=;
        b=YTefWWtZDFBiRdMDgePERqC8htQao2Y7FjfSKe+jkxMRfYWKpeZIXX7dqBuJJIktLz
         1pRsJfpRnlRX0MzPlPnG00w2iD2okQJ2kemrcddEfq/0+pOibWc+rl/Os2byU0uzIRV/
         XGktup+mB8YccnJ+7gQ8i9XMA6e/xYkX5oviGWx18RMkvyoJz+Jgpm2vauKw3Un0+yFf
         lQuVtE/XePC0Z9/dJVlPUNetYYEzp4DoknIzlBqoyIV6BnpGgy9Qn28tTrjyTGPZoGbV
         /cK1/U8KgJhvSHr6RhGeXZh3rlmDKYgraXDWlXtL149qACY0eSKSFhb3tHRx3RshBCn/
         npGQ==
X-Gm-Message-State: APuU4Z/fvz15SwYyObKW0AMxoaawKDZkEV+dpVj7ntN5tiWGtpRhwV2l
	gcYi6UOV8OfHB3/FwG8SXriq4zgwIWwUsyZkmCTZWaG95seo8RYbDQY84MPI/GcXMi8y4bkA7fL
	vgnucvixdFG3CDePgvC5peD3aM+Wwi7JJVA==
X-Gm-Gg: AZFdTZfRMYUBkZdrKXgXKBGmf/EJoJx2kCDb+aQwytLDrMMZnd2jTPZ9JCnnOaFHXLt
	TScEdgfVkedGBBW0q1OqfT0oKlePRnTAVl3DoA75Aw6hsFXPoTMXk5yjnDkCPphUrZWPxnOmTjA
	NyiIvvvPZYIxindmd1G7RpmCOqtkPelLtrzMlw9Ie/vjNdtkLbNib5xnXRsNB9YA2WDYhzUEocZ
	R50tjlkh6MXI4s4drlRgSyrO4KDL+uncri2KKKVi8pTcmui59+aPpZykheNk+Okc6DJA/oO5AZh
	LqXKtv7osuZ88HhaiB1YAHHJkIn9chAkVGUZ9S4WhzwVrDQNsfuiiVc5eiLC/c8GmWLpKZD/aSs
	oyL+bSEKLP8ClB70c/bl8CA74rQRgaeHD+wyGTyDs7Kkfr2jDgSWeNsb5fw==
X-Received: by 2002:a05:693c:88c7:10b0:386:b3aa:77f0 with SMTP id
 5a478bee46e88-386b3aa7d6emr22269649eec.18.1795995334346; Sun, 29 Nov 2026
 15:35:34 -0800 (PST)
X-Mailing-List: iwd@lists.linux.dev
List-Id: <iwd.lists.linux.dev>
List-Post: <mailto:iwd@lists.linux.dev>
List-Help: <mailto:iwd+help@lists.linux.dev>
List-Subscribe: <mailto:iwd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iwd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iwd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: KeithG <ys3al35l@gmail.com>
Date: Sun, 29 Nov 2026 17:35:23 -0600
X-Gm-Features: Aa3M54q_dH7LMlpFdvtj2qq4ehOOx5VG8blxu3qRY6eUc7RgNsKTd3HWVrnpbvY
Message-ID: <CAG17S_OdR3qW4FX3BXXmerX7b4yk279-_r83kd+69-6gqvA5pQ@mail.gmail.com>
Subject: unsubscribe
To: iwd@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

unsubscribe
