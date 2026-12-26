Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798272275;
	b=YtZc069SnxXFuMoHs/gWW76RNYN9aENe8v3b9Ht1Jhh+1XuXQt2lf/PSKdpxbS6mN4dd
	 m/4gie9bjuromnFlyhGWQ8KmDUzqBW7XZluqfO2NKiPnmKMFNeuA6W3JB+KmLh32doYnx
	 uIJZ4Do2+z79CkOggcD0S1Bgrs1ZM/ohopQK1q5eRLsR5PHN1XZFtxTa3aIda+lndRfnq
	 v0EXdDk36b5oC2fQSTGB/1cFWqNnPADLgvTxDO1655INxaw7qjfKuQ7vZYEz3qTL92qmc
	 LII1dwYhKHwa/fUnAxovm8v1PaQzT0T+gbUAcn8xdHwxadhjWIo/pSI/JtAI+MlksYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798272275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5OdW0cBPLdPBb5O23Wdy1bN2Wx3Vd+6LMZjf35u+yFU=;
	b=Ru++LM+eoroyqhpm+Lg0A+pcd0UlfjmT0rJ5qKy32FIPeWwGYhh9T2GODefX9sovvVEE
	 7P0yINRVa7jTIGO++k5WSovPtp74XgwpOjx9z7zXU+fk2GqL46hn1nDcrvcAYdCjypIgF
	 sUJmUTVAAUxSuFselP/9lwttpUMOWS04+TTxZ7DDsWZGuaAECRDjlhkoEvO2Jy00Ed9qs
	 ghFD9pn2doqCNLvK5WURShRueAveb27Vbot7fCEsRjd1rFhOn4bd9bSK1bh9UwjhrL597
	 +Z6X/uV7ODwkBSyqdfAEsJphmJsRuH2j++uhs8O0cF13CLGcvyOoAx48uMOX0Omvugg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cbrIzzFH;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE571606A31A
	for <linux-fbdev@vger.kernel.org>; Sat, 26 Dec 2026 08:04:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE571606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cbrIzzFH
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso2270374f8f.2
        for <linux-fbdev@vger.kernel.org>; Sat, 26 Dec 2026 00:04:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798272273; x=1798877073; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5OdW0cBPLdPBb5O23Wdy1bN2Wx3Vd+6LMZjf35u+yFU=;
        b=cbrIzzFHWV4BM+iAStENErhwsBuakYuMLuASZMtIwzitHsgsG1GsLtcJl8KImqgYkj
         xzzTddPkXyIqQKhuOSRkIo9EgE2zQhQQNjnL6vdWms5inJN6I+F41xT5gn7XwRDfSmnI
         EIkv4ioGUiJoY9gWE4ejsnf6uZiucNMDP5z/fdSvJFDugrTdGHd1+Fl3LzTWNChMGz1R
         X6xlrBZF53iTzLApBDLrM3VlZdaqfyL0Y0eTOiR+mXXR4kwbR6vCw1qBZ9Kc93owK0Uj
         Jg6gucO+FzfLDyMXWbVtc8bMnfMJgfH3s2bDivxTc8QNcTdPJSGWI53qqY8VZ0aY47NK
         p6+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798272273; x=1798877073;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5OdW0cBPLdPBb5O23Wdy1bN2Wx3Vd+6LMZjf35u+yFU=;
        b=oWqYcFbeY0iQ94fJhUMe26bGTLxIDx82n9Ov/5WH02XP5nxjF8WhypAnDE6n4c4VO2
         8CpFxIFkBKoo7lVkFdKnIQygeC8JpTwWm84UwxuNgo5XSnJAKyiWQlVz4MT9RL7v9+k/
         3vUUfYTcuY6tGfUyFn/+C5wdgnHXy3La8C3//C0POE7FQsBzBWC1fW4CEi6tdGuhOqfq
         Wk8BNfhE0VPS4J3CxVu3z+RKxqzTLyF492WotRxYBSLnHKfSy0pFvm5ZDv8yJ7wH/9oV
         4c+uGOI3Da2s3WPSWRboQPUl+rFyg/KkQRVCFMcPYuZr0GPnNmoWHz++Qb3vC4syc3ex
         dSrQ==
X-Forwarded-Encrypted: i=1; AL+hErEabKTXdeYyrgffUd2nDs0kRnXqdMnKmzNOUjIAZB2HR+CLlV/nUkuWHIB7gWuyqgboDzKNpRIEtcXyoA==@vger.kernel.org
X-Gm-Message-State: AB4q+uG5VmOyX0bcZvWjPZ2aX6Ox+kEcWWddKmW45itj8bLL7Tdn5xZO
	FpyEoub/RBF4S+7TfjK2SX4v6NqCfyMWwbii5lszck9dMicUx1O6lKk=
X-Gm-Gg: AZFdTZcgeZp79YWk6V+Kd9LvP8sHnDxhK/Inrao3m6PQEKUoTCzt0quyzRpFj70gqd2
	4TACrt61EpqNkDLxMK+NDrRyg51bsXgEcHLAQeCn+oydzzWKW2Y5lvzxv242KIfgH0+E5iqUbDW
	iA5DG6EoXYdx5LyPRUF422jEXxLb4iyY15DNZEfh7u2BliF9PV3Z7phb38nUbdoGcziS0C+k7MF
	eg3EhLfUUAqMhOTHmYhY22Bel5JyOcI0R8QOmbODTXh0n9ArdA+R5osWc70arg7D5hdLJm4OgFS
	MUelVWqJxZlPaaqMxqkV7Pz+aCcq036GZSoE3Q23awGLdAWRpS5W28uB4qK9bBaVgnr+eIObPt6
	uqUXblL4JWE9lkTIIhvtVO8BSkS7tkvPzuJXm3Z3lyoHNvu2q6KIx+Ag9Z8jMB3kn0xOI0TpQW9
	yH86k27b1TQYdddKU9StW28ZETpOwCz3sQ7hmD3osQsIguGsKOGRwQOBGKkiZXz1sznxb/wXhoD
	m+F6gh+JQ2wu0TuP4sTiv4xaAvstLPbs1qgFyPEhSpyIMqJ6n17wMqycXO4Q5JQRJjafbLTym87
	q7XXNkOrCPnyxjUsDM0afCME2zzPP2t4ovAJKsLxjEhv4apr0tBCFBd4rP8SR/44egjnnq1q0ir
	HJhp52a9wM9NKhHpUIoq9kX+5QD6slQ==
X-Received: by 2002:a05:600c:e554:b0:4bd:c1eb:19a1 with SMTP id 5b1f17b1804b1-4bdcf8cd934mr166942135e9.22.1798272272849;
        Sat, 26 Dec 2026 00:04:32 -0800 (PST)
Received: from localhost.localdomain ([151.57.14.6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101cc59sm507405395e9.4.2026.12.26.00.04.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 00:04:31 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
To: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Cc: Helge Deller <deller@gmx.de>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Andrzej Hajda <andrzej.hajda@intel.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Sandy Huang <hjc@rock-chips.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Andy Yan <andyshrk@163.com>,
	kernel@collabora.com,
	linux-fbdev@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 16/27] drm/rockchip: dw_hdmi_qp: Wire up FRL operating mode
Date: Sat, 26 Dec 2026 09:04:09 +0100
Message-ID: <20261226080411.59917-1-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261223-hdmi21-frl-v1-16-ec4c74878c2e@collabora.com>
References: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com> <20261223-hdmi21-frl-v1-16-ec4c74878c2e@collabora.com>
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Cristian,

On 2026-12-23, Cristian Ciocaltea wrote:
> +	if (conn_state->hdmi.frl_rate_per_lane) {
> +		s->frl_enabled = true;
> +		mode = PHY_HDMI_MODE_FRL;

On a ROCK 5B+ with an LG C1, sway going from 2560x1440@120 (TMDS) to
3840x2160@120 (FRL) failed every time I tried:

  FRL LTS:3 timed out
  POST_BUF_EMPTY irq err at vp0

I tested your branch of 12 December, not v1, but this function is the
same in both.

wlroots tests a mode with DRM_MODE_ATOMIC_TEST_ONLY before it commits
it. The test switches the PHY to FRL and updates hdmi->tmds_char_rate,
but frl_enabled is set in a state that is thrown away. The real commit
then finds the same rate, takes the early return above this hunk, and
keeps the old frl_enabled. So the frl-enable GPIO stayed off, and
ACLK_VOP stayed at 500 MHz.

What works for me is to fill in the CRTC state on every check, only call
phy_validate() there, and move phy_set_mode_ext() and phy_configure() to
atomic_mode_set(). With that, the same switch trains at 10 Gbps on 4
lanes and runs at 120 Hz:

https://github.com/beryllium-org/linux-beryllium/commit/49cdc635ea37

It needs a small fix in the PHY driver, where validate() ignores
submode. I'll send that one separately.

sashiko pointed at the same code [1]. This is how it shows up on
hardware.

The early return and the phy_configure() in atomic_check() are already in
7.4. Would you rather fold this into v2, or should I send a TMDS-only
version first?

I worked on this with the help of an LLM (Claude), which also ran the
tests on my board.

[1] https://lore.kernel.org/all/sashiko-outbox-286167@kernel.org/

Regards,
Francesco
