Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798735852;
	b=naJVrm0XwfavFmpgNN3FDMdYikOceXU8v0GDE/teMtamHQoyH1cfbmKG+eHPRZN8NIg2
	 fN4hwG8+xl7Y6GzzFOycVvwrXOxSLQ4kAAuo+aOf8mW+Xds8/d3qZfrzAeTUnXgWZm3US
	 EJjTZKj0mrTN1Fh5M7yKFrDgZGYBtw+Hg7KU9g8A992+9cuOaD2wuGdYekcfTBEtPK4BP
	 PAINdfhjeB4EJmq/mis1iDgYZhqPV8jRMfXDDyKuj7bX+QSyDBYwmIq+lbEGFXsPcMW3Z
	 FsLGQYNVmjuj26DLTgeHHfXnZ2mY+qNcEDr5eEK2c4ZRy0E9ZnC6ZEqBfFLqDTnkzIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798735852;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=R4h4ytYlHefCTRv3tjYHFiuaPPyRuUk06S7lWLkz1Zs=;
	b=jykowTuaQ14x5PjhidUyrVnOtrwZEjmdbsjgvYaq2mjNI42md51hrvdXY/LuHWuj2VeQ
	 oK06MjupGpCVpAGx3AGukp701+OkAyobsO1rGXlJlO2sr7NeZIurkQd9jTv2fNsbfaaiZ
	 SjYHpXO3UodPQuvZw0qr8xiMhhjAD7AGBzpNaCC3RCVGbnBGS1PiDt931VYBuJQftEIMe
	 FO6LzEEr+NloKhGcuekPd430AcPakpzhszy85JGGpUxEg4nVNo9Jk9NiBn+5CwHidO1qw
	 4+hmT3ZKizOO0KirI9RnDj5usIGmYR3gWeomyduIpULAUWh8SCAyBLoGQd9gxRiWqng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=DFWrbWdM;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25D1B606A31F;
	Thu, 31 Dec 2026 16:50:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25D1B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=DFWrbWdM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1798735849;
	bh=N4yOLsdj7TDup9X+QHM/8HshfC5Q/oTAMVasJoyqkvE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=DFWrbWdMYRJ/h+bMHoP24hee3AZ12paROTVpiYSY+lFU5ZZIM914PW0LC4JFeuELV
	 ZLqzYYb6HEUy0Yr3/Jo4kkj78MU6lEKceRNq/qBi1OvEyZe3fUZXeHmr7lWDivfLsw
	 6WHrpDxzd2IM8edKumV10tr+yfbYXv3RddjIKo8FYYKbiZFyNMinvxNw8DqoE83VU2
	 zozANFpyWAYfxogmHJgY0QtwvxSSN01B5z8ICYL4ZB9LrK4Hw0zfzAvyJnvunQz7up
	 nmakh50LJrO/FMXQCnRdAt7PLxDNe2QqxFCiADLFgt+OKlorL7OEBs8sS4OBIMVkiM
	 bi6ws5e2ty6WQ==
Received: from [100.64.0.241] (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 1051917E0479;
	Thu, 31 Dec 2026 17:50:49 +0100 (CET)
Message-ID: <c8fa0d43-fdb1-4745-bf2f-952105a427ae@collabora.com>
Date: Thu, 31 Dec 2026 18:50:48 +0200
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 06/27] drm/display: hdmi-state-helper: Support HDMI 2.1
 FRL mode validation
To: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
Cc: Helge Deller <deller@gmx.de>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Sandy Huang <hjc@rock-chips.com>,
 Heiko Stuebner <heiko@sntech.de>, Andy Yan <andyshrk@163.com>,
 kernel@collabora.com, linux-fbdev@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org
References: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com>
 <20261223-hdmi21-frl-v1-6-ec4c74878c2e@collabora.com>
 <20261226080445.59967-1-pavone.lawyer@gmail.com>
Content-Language: en-US
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
In-Reply-To: <20261226080445.59967-1-pavone.lawyer@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Francesco,

On 12/26/26 10:04 AM, Francesco Saverio Pavone wrote:
> Hi Cristian,
> 
> On 2026-12-23, Cristian Ciocaltea wrote:
>> +	return hdmi_frl_config_from_bandwidth(frl_gbps,
>> +					      &conn_state->hdmi.frl_rate_per_lane,
>> +					      &conn_state->hdmi.frl_lanes);
> 
> These two can change while the mode, the bpc and the format stay the
> same, for example when a new EDID moves a mode from TMDS to FRL.
> drm_atomic_helper_connector_hdmi_check() doesn't compare them, so there
> is no modeset and the link keeps its old setup. sashiko reported this as
> well [1][2].
> 
> I carry this on top of your branch. Feel free to fold it in:
> 
> @@ int drm_atomic_helper_connector_hdmi_check(struct drm_connector *connector,
>  	if (old_conn_state->hdmi.broadcast_rgb != new_conn_state->hdmi.broadcast_rgb ||
>  	    old_conn_state->hdmi.output_bpc != new_conn_state->hdmi.output_bpc ||
> -	    old_conn_state->hdmi.output_format != new_conn_state->hdmi.output_format) {
> +	    old_conn_state->hdmi.output_format != new_conn_state->hdmi.output_format ||
> +	    old_conn_state->hdmi.frl_rate_per_lane != new_conn_state->hdmi.frl_rate_per_lane ||
> +	    old_conn_state->hdmi.frl_lanes != new_conn_state->hdmi.frl_lanes) {
> 
> This comes from reading the code. I run with the change, but I haven't
> tested that EDID switch by itself.

The FRL config in the connector state is only the initial target for link
training, while the trained rate is tracked separately.  A sink swap resets its
SCDC FRL_Rate/Scrambling_Enable, which drm_connector_hdmi_sync_scdc() detects on
reconnect and forces a full modeset via drm_atomic_helper_reset_crtc(),
recomputing the FRL config from the new EDID.  

Hence, the scenario above should already be covered for any mode that requires
scrambling or FRL.  However, there are additional (mostly theoretical) use cases
which are not properly handled.  I've yet to dig into all the Sashiko findings,
so we might eventually need to extend the atomic check, among other things.

Cristian
