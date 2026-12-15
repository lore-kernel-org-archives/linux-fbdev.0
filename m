Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358099;
	b=vIEvRcbECyTecwbgx0CsavSXpv5J4L5QU0k7ei2WmGfZY01sUBVX54BWdfK6CqLWHhx7
	 Ij1IaFfn92EHIQw8+VzYryfaCt8W/WjStEldSZRSewCF2b0ov5c9WYXzLaIElyt0dfBvM
	 NIyelT/6k5qkYQw72TXuhpmLOZ83YJjD17yOdV7qRvyvuSgbfOw3+UpYmA3IjWOG5Kdtb
	 iFHUFBR31b9Vxv2u37q+2IHS6aXFH/2lZyiLtRukaowUKh7CuQFuDU3NkDVld1M21G0s7
	 QInXu4MDHLK50XacQz8TXGk7ZlGLiuoM6VezQRJsaTDzjsaIq6L6pcM0LgiDKf7/Rdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358099;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:From:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Vq83UKD9lJgxI10NwL6QlSwob0vH28wp7tW8qNXXW3k=;
	b=4yCm6TOHUgyLL3ZFitF4+oG7DGonuRTXQWeVHjHG9ORsUQeUDGahFI/GJKQAkO0lMEKF
	 v4WCBx2uOJi82T6euI7F1dktuyPjbehWgynG69e1ba18X2vPd7KwoZWV+W585lcLhHv7O
	 oMDx2fs16ZirAfHCozR6R8u5Wo96j/2eTFitZsoHCGNb8EOq7ygY+dVXBBaa3CyxUB6vX
	 yrF6vOqxwZVrKMoVi14QAB1puBj/Hf7m5wJV/2ITxNNI2/zurUapZFKmI4/BO3N8Ni4F7
	 bJmfzUBSNeNS0IXQKjZYt9gL2bUuaA5DOeidnN638STst8Cp+uTwShnj+NW7VNnX7rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ehxFdfSm;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6881E606A31D;
	Tue, 15 Dec 2026 18:08:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6881E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ehxFdfSm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797358096;
	bh=6DNvYy9noeTBo3J5eR1k2DdRW+F89q9wA3wg9YuStck=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To:From;
	b=ehxFdfSm1G2K/P/9SXVxdO7tT9sGKDujdZWOlF3vOQf0KwdjeosD2ST6c1Fie4hdR
	 IBq/TTwHUBU7VJxN72G96MDAmWAr5GVMgegZjC6VfkwlFTS2vDbxqvhRY5aM/EtT8b
	 ivBukLcudBxZLfzmyHiYjLfrO5VVhcwN1x6z55dP4awIss5sWbAKnCItsRzRDk/VV3
	 tE4UOMTJqvNqDq8DehTDWnVkk8qk6Wa4bjsVsrLfYu/s8QpbbAkF/hmM6Gp0/pPLLn
	 6fVZhMgA7SRaFDdLoWRpV7e32+uqzH3fROpPlSYMYITNn2fNvOiGJqPGBglsSdQzOW
	 LkrwJJUB/7YmQ==
Received: from [100.64.0.241] (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 01B2617E02FC;
	Tue, 15 Dec 2026 19:08:15 +0100 (CET)
Message-ID: <25a4b0d1-3e15-481a-bb94-9de6d1cc0e97@collabora.com>
Date: Tue, 15 Dec 2026 20:08:15 +0200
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
Subject: Re: [PATCH v2 04/25] drm/display: hdmi-state-helper: Reject
 connectors lacking HDMI funcs
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
To: Helge Deller <deller@gmx.de>, Thomas Zimmermann <tzimmermann@suse.de>,
 Sam Ravnborg <sam@ravnborg.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: kernel@collabora.com, linux-fbdev@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261202-drm-conn-hdmi-cleanup-v2-0-ba7d32550ea4@collabora.com>
 <20261202-drm-conn-hdmi-cleanup-v2-4-ba7d32550ea4@collabora.com>
Content-Language: en-US
In-Reply-To: <20261202-drm-conn-hdmi-cleanup-v2-4-ba7d32550ea4@collabora.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Maxime,

On 12/2/26 4:19 AM, Cristian Ciocaltea wrote:
> Connectors not initialized via drmm_connector_hdmi_init() may still end
> up in drm_atomic_helper_connector_hdmi_check(), e.g. when a driver
> reuses parts of the HDMI state helpers.  Such connectors used to fail
> gracefully: with max_bpc and supported_formats both zero,
> hdmi_compute_config() found no usable format/bpc combination and
> returned -EINVAL before hdmi_generate_infoframes() dereferenced
> hdmi.funcs.
> 
> Upcoming changes replace the max_bpc and supported_formats fields with
> drm_connector_hdmi_funcs counterparts, which would cause a NULL pointer
> dereference in hdmi_compute_config() for such connectors.  Preserve the
> existing behaviour by returning -EINVAL early when hdmi.funcs is not
> set, along with a debug message, instead of running the format/bpc
> computation only to have it fail with misleading messages.
> 
> While at it, fix an indentation issue in a later drm_dbg_kms() call.
> 
> Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
> ---
>  drivers/gpu/drm/display/drm_hdmi_state_helper.c | 14 ++++++++++----
>  1 file changed, 10 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/gpu/drm/display/drm_hdmi_state_helper.c b/drivers/gpu/drm/display/drm_hdmi_state_helper.c
> index c50cedc7fa65..37f4810db7c6 100644
> --- a/drivers/gpu/drm/display/drm_hdmi_state_helper.c
> +++ b/drivers/gpu/drm/display/drm_hdmi_state_helper.c
> @@ -676,12 +676,18 @@ hdmi_compute_config(const struct drm_connector *connector,
>  		    struct drm_connector_state *conn_state,
>  		    const struct drm_display_mode *mode)
>  {
> -	unsigned int max_bpc = clamp_t(unsigned int,
> -				       conn_state->max_bpc,
> -				       8, connector->max_bpc);
>  	enum drm_output_color_format fmt;
> +	unsigned int max_bpc;
>  	int ret;
>  
> +	if (!connector->hdmi.funcs) {
> +		drm_dbg_kms(connector->dev, "Missing HDMI connector funcs.\n");
> +		return -EINVAL;
> +	}
> +
> +	max_bpc = clamp_t(unsigned int, conn_state->max_bpc,
> +			  8, connector->max_bpc);
> +
>  	if (conn_state->color_format != DRM_CONNECTOR_COLOR_FORMAT_AUTO) {
>  		switch (conn_state->color_format) {
>  		case DRM_CONNECTOR_COLOR_FORMAT_AUTO:
> @@ -701,7 +707,7 @@ hdmi_compute_config(const struct drm_connector *connector,
>  			break;
>  		default:
>  			drm_dbg_kms(connector->dev, "HDMI does not support color format '%d'.\n",
> -				conn_state->color_format);
> +				    conn_state->color_format);
>  			return -EINVAL;
>  		}

Just a kind reminder on this one, so that we can merge the first 20 patches of
the series.

I'll resend the remaining 5 patches once the commits mentioned in the cover
letter land in drm-misc-next, since they're required to get some of these tests
passing.

Thanks,
Cristian
