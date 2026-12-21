Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797874175;
	b=Hyid9VLK793jXkPiYIHNdcgY/QH+RP3N3PKjBlFOImPHBIg+oozqYbO/R/6tT7U60+U+
	 +jr8EPleY4oHkVnGjgxiJHF/duRoYUFDKm5ylBm+afmT5UKZL1oq300DHeVaPIHBv4+SG
	 GXrNDF0YgF0rRgJs9H4RJe5RkeKrbvC7oyocD0Eheb8FUq6xWw5fBRmmH0BvmxhooXe4i
	 pCVZPXlMIAhUsWhl6GNhBvLgOG4srCdn193NfpWNURdYJwUNn47z9/0habJDBLgT96knq
	 4wYAS+6MOXZX7v6WJcZ7ydcyfQiHnQFu/Gu3vDOgtGZKY6mMbbs4bMNs4lQCocfSUWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=/k9NoZgjI82rBQUCjxzB+Fe3q8YvSjYfDc6TO8nB1oU=;
	b=M84k2ycX5tXRjN+gYMKweYu/ZvtvRpM/aQ1M/dE1Lhbx/cL78PaChWhj2kjicJn8+2W3
	 yVHStWkz4ZI8zpWIUUCdvglP01LhBm0F/eBqUdgviBhgGCgpey4o3qwzQ/mbf2UX0uEyE
	 c+u8kh/Gd1BfhSj9S1aXwEAvyqIOMuLkqmivJ4RLujh9nDzuCCrtZrtZNwGSDcFHv4mel
	 XQp/FU0guQmPbpI58IpGNWvgcefRWfYAXHYGJjX4bsZ/dEhx0ikq7kD2lrN/8rgNu20UT
	 DDch811OytCT7MzwcGSbK+IBUQoPm4PatgexsW5v9nOiRFOTF4p5UD6l9p1hgsKvf5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="h/1SPNI5";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15961606CBBE
	for <linux-fbdev@vger.kernel.org>; Mon, 21 Dec 2026 17:29:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15961606CBBE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h/1SPNI5
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so3211130b3a.0
        for <linux-fbdev@vger.kernel.org>; Mon, 21 Dec 2026 09:29:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797874174; cv=none;
        d=google.com; s=arc-20260327;
        b=fO/41ybiq6euEyOsosAbEJuKho3GFk3G7Jh3ZRLiKV+g+azD5WV6tp7ceJhksuIazu
         w7QBcWs7BXJL0lZ/KnYfF7xeun1f/CAMeaHYdJvGz56IPmKsihiim7crzlP3I9SUjvAm
         RFHYWbJmjHWLsgR0ezmfru45KJAQmZsMBZobPJf44qTaNnlO6dKnhIVj6wpl32WziHo5
         JlP/CQaz6dEfJwHO+g81u4INtPgsMUgqLkqD0yB7IrJwNHq8+VUva2WMCA/VSPm2Y/z2
         +oGpeGWXvxsY2HDa2EfixGglpFFtzSnD2uct4EOs1tSJ1L2TFQE8XI21TL3cA6Ou9qoW
         CDRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=/k9NoZgjI82rBQUCjxzB+Fe3q8YvSjYfDc6TO8nB1oU=;
        fh=5SXM0EzaxtuG+TSzBl+QxXqPY0Oyxmh+SLQMzRhaXUI=;
        b=Hr1h9OHecprEEOnWkVf1KTEIvWMjQ7nxzo47X59Q3s3jh9zpxaPAZPdYOH97HBirbc
         UkC/XpbB/UlUhe3ce1PgdiO2WJODLVIXbqgO6l+DieHnTtbl+m4ShbIHj5kHCkI837Wu
         vwWKQPo1fv+t292nhubOG62I98bVaixZvd/aQG8hrJ42GgN/xyzJQgm3SIPl/SxAl5aG
         Y4KM0Sxvg6suNnOGuYFA8WBvGInvv2iZjYwxsO0bLEsPc9XF+ul7g0hkho9LXG2TLOdh
         IqEVAwjztmez8TMIIZP2n7Hm13us3D+N4m5a5I2eXnIpTKaRuE9KA4PzWnYZRsAHWQei
         TKfQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797874174; x=1798478974; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/k9NoZgjI82rBQUCjxzB+Fe3q8YvSjYfDc6TO8nB1oU=;
        b=h/1SPNI5mcevzNSsI1YS8acvKRidDyNMG8lHXo4lxFSjQ5sZzvoy6YamctnwzRINhi
         VQ1HV2U20oZBa99DtL03PAb4FlhUZCWxZWqV1+7Ib4DY+wecS7EgprIozJf27Zg5sUw5
         CV7cQ7ZA3XcEfn4ASjXllUs5Dph3fisnXV5pIbHkzUQCdFBCRXuJP+wx29lEXwK0nozP
         bcsM+xX0sF5QLvLLGGxXC4F59D6GaayLuaTg1vzkuUn5r7FNCww/d/yHpdt7tYrrha/P
         FRF3OsY4ZRX83hDXuOR3L/rarwRBrvyhNwJX/a7v4TawgJLn9KF8qLDKU14Dep9vgg1I
         PWbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797874174; x=1798478974;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/k9NoZgjI82rBQUCjxzB+Fe3q8YvSjYfDc6TO8nB1oU=;
        b=kU+TUwfeuQb4qatgC4mq/5RyAEtjFvOWH39/34Ftyae3JRrPRlXyyVXDPrSl5DDE81
         Bm+sgJ5YmqLefNRhOVsS9d8DprmQ1nZJrwzSLCzf0Yjlmu0U3lsEaoIj7mgHBPPlpGJX
         ZmhBQmRj3Uy9EdH2BCd+Ix0OwNDm2apAAOaMFknZyh8Ru1/PZVKjyoEc/oeZsTyI9Qoe
         V/eCaQhlS5ORHkUeu3UUNQVZ9VX6d5ypNGI3ICc07rrXrW4/Zwufxqkc6zT/Adzgw+Xk
         sWR1No/qciAhWMr+dXcM44gPRcoBt/FQ4IC0qxs7ZPLDhKHnawUQ31G4vtPeyz/RlrMN
         lFJA==
X-Forwarded-Encrypted: i=1; AL+hErEEjdsaXpVPFt2YPAvd4IS1GKCF0rlSPxAVuxDtNPV3CYjLxsMzs+wZMy2gxsQbU/T0pINUTDsm9H2Npw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEZevz/DBTeqqT+2DpuKdyAXWwjap5KXTPs9hq7WoC3aCjRhaXD
	V03nLVwwcxfKlM1re9/yFnJrJsBpuGS4c5QaAmIEvzYPr5tg7Ow46wY9CeaMxQxSaHXzw4EkLJm
	61ofh385wXoyd6hgRiuaZEbXatwOeyDY=
X-Gm-Gg: AZFdTZcNXjgXw80zs4etMnXUtnszURB7gMaoxoxLbz3j9J0tNwUsnxRpRx2NnmY7Aai
	B4EpffADCxWgsZy257e+yfRCVS49CFglevFZ+P3c/LStXKoRO9u34Bl6wFS+QdxTTRc/knIOkNK
	cVPKNrnAAZXh8yb4nPcxFAK9MPdnxAa4z3lBPOMg6xKznbTEPaiDEuVFJ/KGflEvEeCyUcCY9lz
	KlzLEyEs+WkDuqFakFCpe/wkDenGegYWX5DhqU3wTvvMAWCC8eu/sUSLIonpv/jA0mZooIeC6V1
	VbiUmLwMhJWCu5jfjyjJokCMo6RXhRFBdxEbE8CVz8nk2iBwzVu5OAdc5b2DmIT0gj+au59hWNF
	2LhX5lfjvQkATJ2/PRIXlu5KnnFTIlUPXlS8p7fdeGP4YmMbiaxd82WBJ1fXq5ryOxQ2n/D5mzr
	kLX4Vgs/VX27UHeHM=
X-Received: by 2002:a05:6a00:2d95:b0:8e3:8263:7cd8 with SMTP id
 d2e1a72fcca58-8f246085a39mr6888073b3a.20.1797874174342; Mon, 21 Dec 2026
 09:29:34 -0800 (PST)
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: John Mehawej <john.mehawej@gmail.com>
Date: Mon, 21 Dec 2026 11:29:23 -0600
X-Gm-Features: Aa3M54q6xWAf7XGbAKal4VkbTr2kJePPnO02plkUi8oXMhjGp1gtYMsr9t94kcQ
Message-ID: <CAEdMny6Uonw-scd-vHecywKqhJYrD2tp4T9PerxumzyE7PtWcw@mail.gmail.com>
Subject: Re: [PATCH v5 0/3] drm/fb-helper: Keep blanked outputs off across
 restores and pans
To: Anush Veeranala <j@gnu.org>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, Helge Deller <deller@gmx.de>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Rob Clark <robin.clark@oss.qualcomm.com>, Scott Wells <gscottwells@protonmail.com>, 
	dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Anush,

I tested the v4 version of this series, backported to 6.18, on real
hardware.

Setup: Haswell i5-4210U laptop, i915, eDP-1 only, text console with
consoleblank=300, serving headless. Jellyfin VAAPI transcoding opens
/dev/dri/renderD128. Closing the last render fd ran the fbdev restore
and relit the blanked panel. fbcon still counted the console blanked,
so it never re-blanked, and the lit pipe held the GPU awake.

Before the patch, closing the last render fd relit the panel,
bl_power 4 to 0. After the patch, same test on 6.18.68:

- Closing the last render fd: panel stayed dark, bl_power 4. The
  restore still ran. The log shows drm_client_dev_restore
  returning 0.
- Unblank still works. A console poke lit the panel, bl_power 0,
  and a forced blank darkened it again, bl_power 4.
- Real trigger also passes. A Jellyfin VAAPI transcode ended with
  ffmpeg closing the render node, and the panel stayed dark.

The backport only moved the files. v4 targets
drivers/gpu/drm/clients/drm_fbdev_helper.c. On 6.18 the same code is
in drivers/gpu/drm/drm_fb_helper.c, and every hunk applied with the
same context. I have not tested the v5 split itself, including the
fbcon blank-state patch and the oops_in_progress check.

One request: please consider Cc: stable. My server runs the 6.18
stable series, and I am carrying a backport locally until the fix
reaches it. The bug is old and the change is small, so it looks
like a good stable candidate.

Side note: My apologies if you received this email multiple times.
I was struggling to send the message as plain text via gmail.

Tested-by: John Mehawej <john.mehawej@gmail.com>

John
