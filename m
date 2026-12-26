Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798272298;
	b=AR8IOdlJsA/2TdjFEl01V5+YQ/yIwZd21AVwGH5gzO+ZvNkKO1kX/unxCicAKe5nU2hc
	 30JF5wQ7oDHlD8OhVLKw04zxzkT33v/xPdOREK/p3kwgddL+ZGkvTH8XFQzW2FRYLvRfs
	 cY9oGb3Q0M9z3sqHdNCLM0OpffNYiu9o/20WDuXKq4sfaNKR2b5v951o7raEMU2WhdmZN
	 z8PPCIi1av9QC2XowYDPpHJCbPYdhRCBE78UQX4pKLuDcfAf/MDGiHApyjyar3GbM71XG
	 unDRiNGjzpRpdzguk6pfLZBZJab+miIOD1FWzW+9SN7WmoLxfA6z/Ln9xjemRfyfiVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798272298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cYKenBFilRPtVDmx349MtMVwGeOnbCAFBwCD3m79aMg=;
	b=VurylzHJMfaO+alJrMEoyYgZsK5dOHU+0U0nTm4fKF5pk6MNtsIDVO5KZpL7NyQUzzcX
	 WmF9DKKuCDO9cGm5r7+GdstSABJHXXLW3poAYIL7oUZREvQPlDpvbLvuEGRpaA6O2NC3s
	 ahnMI+XfxGwXZICxxXqruaDy67MbmuiOVjXc+M6YdxYsOLn1malePA5t0poGdh0SRQXsG
	 FuAL/NWbr6qrnK/UT0c3b8+ycD21nu6Bnq0q+BdMM6Y53jYdqnOHSAeiKSRpuSg7cx2eX
	 FeH1b+583gnwsiJguH7vDDtLgibzbcqwMhm9OABOSPiglYQtIxztBZ+wvECkG/OrN/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FUcIaatI;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59433606A31F
	for <linux-fbdev@vger.kernel.org>; Sat, 26 Dec 2026 08:04:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59433606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FUcIaatI
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so35666285e9.3
        for <linux-fbdev@vger.kernel.org>; Sat, 26 Dec 2026 00:04:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798272296; x=1798877096; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cYKenBFilRPtVDmx349MtMVwGeOnbCAFBwCD3m79aMg=;
        b=FUcIaatIg325MdVnZIvTql/AXQ0H0/iVI6qmWDr8AJIb7KUqUVdu+ikcCBf1LxUU4D
         w/mY3/5ZkVoa8/guFA7aQlWcuUSwUJVS58Ew5ld/Ea0R6LvLk8AnsIS5Nr+5VTFB3yGO
         bs9JRN5TFDG1HhokHuWQazIyk+hN2JLw4iar6Zd5VSf9kztGJe3K2E6OV9294ndF68Pp
         qWMGYS9OoPi9vJrSvLT75oBCTvekeEpRlN84Q5VEVtV2+L9XGn5ufqG5txVlVdF0/BZ3
         oiOCT40sVxM1tXcwpYAacrq7rjyO/obPhhymw2LtweR0gyGPxQiP+E+rLGj36ydXQvJV
         6Rxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798272296; x=1798877096;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cYKenBFilRPtVDmx349MtMVwGeOnbCAFBwCD3m79aMg=;
        b=h6VQ/eoI1uJxkZIgnKdaRHGSsCR8bJOkwCjR9owIwIltwO+Kuik4GGiLVkaLknKlqp
         tHeHVSR0VTmAa28Xpy64rCBPyqR9M10Bxr5yESdcKV2H44jc/cdwcpT6ttY0Wi85hK6F
         ZaSowVNMFXaJQtMBompI4+XCl61+ZWwIPp4CEEdXtjTf7cc4YMjqhtFPdH6FQTT/geKw
         ZrPwEzZ1iu/xq/UpFuyUbtNoO0n6QO9cCrgZreGw/8i1YkH26OwRHK/zUuKeHQ8skb7v
         hQSf9reJY3WODTdBFAZfbl63c1B3I/GLrdnglR/FFNNDoihSO5JN6fuvWlFcwyNfH5AE
         YEOg==
X-Forwarded-Encrypted: i=1; AL+hErHGRGhDv6wQaRBtmehCGMUgrRWs8+fLTdl/itMcWE59qPFEdom3EY8J5jqy1QwDfdnFTcWmsV88zU4p0A==@vger.kernel.org
X-Gm-Message-State: AB4q+uFD6dRzfOIW1jWTy+SemXmUziUMsyDXuTYI7golreV6qLfLAZKg
	TDALZGsvedTn90Hz2FJeE0FMR9tygbA8UIUj4VUAioJM1tm3HND5K04=
X-Gm-Gg: AZFdTZeTVfFXrleXlC9kB+8n2bP/FiGWgYS7GWlWuomcTw4i0bSUK/i0vZe6XImMgo0
	AalN6M7ndbg0i9V177sT1Dir9tzfNjdKtM5mm/c7XT2TAIrVkHU04SZTxdkZatd4blD/FfdjIUW
	/UCLhfN+FfYFG5mvPZ8jH9YYYt127Nlyd19fgBFXxDcHek69Tkfyd42k4Ayq7v+uOqUs6PMWX2d
	ZD3xr1lUCBgIZb+O32HvN6H2hLZtZoFnyQzLeC/sGWqf1f9M3stMMxUSq4EzdlrMrw3gR1Y6rmi
	HExht/hf49dMgd2T3VPfVQ27PDTNOt0tYKrttQrD6bEv61iT8WwITywCSYUtA/g5O7wF3qv4BS8
	p81GbF48wr6EHLG0fLJMgAiSe3R5oSkqbR047oPREDalJCRmHHdtpf8ttv7yF4/sB6vwf6y8GpB
	0rh2dahWga7LreQRcJsDhpUZzeSlb3OJhaw5FZ23koLCNkJ6VUM/OB5iUJ2f9/T1Q5/lXLSPzus
	bDEsT612/JS71fBKvRvDGONn597RwG5uqKWX02ZlgJrm9sEMb8qJG7PpCK7/IETQgsBauA02y48
	Hx85PU4MhIntKmT6C8LNvt1xBVWdLjlnXY/40MjvaL3je267gkykK0SfyOXvbPE8/1d7s6rkwPb
	escU724vev0Gybnjc8NSTPpZoJjtzxw==
X-Received: by 2002:a05:600c:3b01:b0:4bd:c003:33a4 with SMTP id 5b1f17b1804b1-4bdcf85ea4amr230080135e9.1.1798272296392;
        Sat, 26 Dec 2026 00:04:56 -0800 (PST)
Received: from localhost.localdomain ([151.57.14.6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm537674155e9.3.2026.12.26.00.04.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 00:04:55 -0800 (PST)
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
Subject: Re: [PATCH 06/27] drm/display: hdmi-state-helper: Support HDMI 2.1 FRL mode validation
Date: Sat, 26 Dec 2026 09:04:43 +0100
Message-ID: <20261226080445.59967-1-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261223-hdmi21-frl-v1-6-ec4c74878c2e@collabora.com>
References: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com> <20261223-hdmi21-frl-v1-6-ec4c74878c2e@collabora.com>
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
> +	return hdmi_frl_config_from_bandwidth(frl_gbps,
> +					      &conn_state->hdmi.frl_rate_per_lane,
> +					      &conn_state->hdmi.frl_lanes);

These two can change while the mode, the bpc and the format stay the
same, for example when a new EDID moves a mode from TMDS to FRL.
drm_atomic_helper_connector_hdmi_check() doesn't compare them, so there
is no modeset and the link keeps its old setup. sashiko reported this as
well [1][2].

I carry this on top of your branch. Feel free to fold it in:

@@ int drm_atomic_helper_connector_hdmi_check(struct drm_connector *connector,
 	if (old_conn_state->hdmi.broadcast_rgb != new_conn_state->hdmi.broadcast_rgb ||
 	    old_conn_state->hdmi.output_bpc != new_conn_state->hdmi.output_bpc ||
-	    old_conn_state->hdmi.output_format != new_conn_state->hdmi.output_format) {
+	    old_conn_state->hdmi.output_format != new_conn_state->hdmi.output_format ||
+	    old_conn_state->hdmi.frl_rate_per_lane != new_conn_state->hdmi.frl_rate_per_lane ||
+	    old_conn_state->hdmi.frl_lanes != new_conn_state->hdmi.frl_lanes) {

This comes from reading the code. I run with the change, but I haven't
tested that EDID switch by itself.

I worked on this with the help of an LLM (Claude).

[1] https://lore.kernel.org/all/sashiko-outbox-286157@kernel.org/
[2] https://lore.kernel.org/all/sashiko-outbox-286165@kernel.org/

Regards,
Francesco
