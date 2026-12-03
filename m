Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294373;
	b=EV7nlEBmk3blA6IdZct9enhdHqG3RgtOC6i4D2A+ARtdtUh1Vwoq18HBQ/SjTKsfVQam
	 notoYDwCPoVp630x3d9JjSqxmOSwWB11+bl8yldzxQnTpmj4hQtZ1HTv6todL2F7FPFR1
	 wymVYt26/y+4HOFKAx+ZlebA3i6uYZVH3T/v3DNLNL1YHMixB2lIZmqfr5qlDAHTJMbFf
	 IwsLWlqJiBPvEz1jET4xFH9Kv/agP4RWx1qJK0mJp0pymIf3gpmcLoqGKyVu36bp2UvuK
	 x2pJk40Uqg9PoMtwuT74jfcSSZhjlAY2uUK8DO9m5Q2Og5wI8WQ/DC/C9szJhdC+uoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=rL8i6f9DVZ4DOqTx7LGohGWOjHb8gB3K7zSvbcVRknA=;
	b=bxSUu6/SkF45ogaCF1CKL5b34AbsTvUaMjJOce8vq5DRfATfHjhKUDJguDE4C8tLXtWM
	 JZjQ1Mj/1ZKprNaNGKljRxTMAIBXziyguskxkP8Th7z87JiOhWW8RAolfcVkV0NiOUN6y
	 fp8Z3uLHLPQQI/rPoiDzKEdNK/IKSguXC0ZaLG3tIsK/prHurv5o+f1NTpgRmZ0MADvfr
	 SVOjZ3iuFg/kkO8xd/THyVt+1yGQKrU65YIVbU1C092ftVVBGvLmyL+6af5jEBzGaFogj
	 cuobQMH+tp0fJjfnVpch0ALMrRT2O21SzfI0eqUwdTqSfxSACRWB7bGsfdi0ufFR8gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=UPdCmt8q;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D659606A683
	for <linux-fbdev@vger.kernel.org>; Thu,  3 Dec 2026 10:39:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D659606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=UPdCmt8q
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a2d6d01ecbso75555835e9.0
        for <linux-fbdev@vger.kernel.org>; Thu, 03 Dec 2026 02:39:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796294372; x=1796899172; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rL8i6f9DVZ4DOqTx7LGohGWOjHb8gB3K7zSvbcVRknA=;
        b=UPdCmt8qWTlXQxga3nL946HenpdpJCnMFhxOfDrG57FygItaEMHh+YWoJRp2n5c+NC
         pEl3ZpPBpCoec3wBBkF3cVxrmD4YYX9WMeOm8TwAxRszJnN+S4cFgSLVKPh2dsjNasVm
         zjL624ea6/LuoUB/Po12kZgmoFXpzZN4vDUP9KQa4gteC41hV6HY4si4bha7GsMT5M8s
         5lu5F2/hW2jfAo8D9f5aRJMNYMDt+XNxcviVwDlJNpTg7+V3rW1QRlXJIGrapjVZn6Gp
         EfhEGJ2BW9we1jTFvlN3CiQMIEJnuzLbVTGbEtpzJNxzys3ZFiQlycCg/z9grX0FHtyS
         u9zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294372; x=1796899172;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rL8i6f9DVZ4DOqTx7LGohGWOjHb8gB3K7zSvbcVRknA=;
        b=vn0oXpKycXETl650zqcVikye+gDtzPg9mvvAjcsi7OE40UGzsUXRXbsLM8laZTwqo7
         9AWRx1SgZjaexwvvCqAJMXuyUZlxlhvJ+Xc4u40PACmQ1LlBrUr92S8gEvkzDhv741m2
         fkhgxTsLW5iSdi4z8fSw6o/zi+W3oHeoIuT1GG8lhUhxtovHYDhPsN0gHX5LSoOSmutq
         hwHmeE+5iJgF0MebGsRbZD/deW9AJZjY6BnwHufv4tqH54n/BWXqTeJnWbJboPngf40i
         TP11vtaSxA+LlO5ebGRSmbNU4dezQVuPP8uPNn6jXf+BO3M8AjYvTRr8G/nAezLOieu4
         Z+8g==
X-Forwarded-Encrypted: i=1; AL+hErHwiTsa7IHs6VX61o9urxlPin4FYNb5N7KV3JtocnYyf9ySIquzfyY3PM8rRr2p7b1Ke0ktR23qAGK39Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z9YREeZFpjLy/BJtXnwipuX0QcJBKmvBCgwOqWNKlStCao/8pO/
	wW+ZeEsvlwEaU7PQj1nCR0EPKATa7y6sa+R+seD4bUYs1Bnr2sx4Slk7GELFuQUluWw=
X-Gm-Gg: AZFdTZcuNDC/S9o2glMSdGqqytUW6B/G9yjTcNUX3MEUV4ZrhwXvkSo0xiQknTtmthS
	8N3A353JzLpSZfUmo86HAgaHVlX37u6oSvi+R9RH6ECAwGbYJlO4mBSDCVSfEyyhpGBfpc5Ei7z
	g6bT6bfTuGKWvv4YoHiBJcnfjBwDMCWNk786kgQzVA4yxYlXFwFbaGVApfP0MqtmR/VekL9zhB4
	yFttUPmxQm8lEXn4t32AGhi5Ml8aS1YnTcdJBKiXOxjG0m5SDOzxRJDoLNrCG2v0/+KQLFjmfPw
	rFZ9iqBInJ5+QPBX/AcQoq4uqfE1eWduAZ9rj7zo+8ida/U79KIutSTCvUT2+nL1NErMuBWoI9O
	QSDkdMb4C34nZa3+CGGIjuxFEStGgkVX7pl42jxIYRpnKhLCjK01qH/moY7sFFl4sIDYhuYi/lr
	EKhkrvTSn9I4jTVju++GfWWN8D5Cpvx30MSuV8eJQEmzC3fhBUjtWx3yiXtq/t8sYm4GrE7QUpd
	0XFNRzvafxdOmHegc7v9Ds8yB0uJ21I+BDVG09zr5CqR3NnExvAdq4hnPaTMZxMD0dU+fGgC9y1
	jTIej6dA4KeMLodN1hrdKGia3fikpzhINhgOi3shTUMoMGEz9VAeMBzC0S2lf9RQUVeBEHEgg5o
	+zk3C4k49
X-Received: by 2002:a05:600c:5246:b0:4a7:9006:b176 with SMTP id 5b1f17b1804b1-4bb887fe892mr892634395e9.7.1796294371548;
        Thu, 03 Dec 2026 02:39:31 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b? ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0066657sm52104925e9.11.2026.12.03.02.39.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 02:39:31 -0800 (PST)
Message-ID: <87f9f71a-97f5-4d3d-8e90-c1ac8f579a74@linaro.org>
Date: Thu, 3 Dec 2026 11:39:29 +0100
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
From: Neil Armstrong <neil.armstrong@linaro.org>
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 12/20] drm/panel: td043mtea1: Attach DT backlight
To: "H. Nikolaus Schaller" <hns@goldelico.com>,
 Linus Walleij <linus.walleij@linaro.org>,
 Bartosz Golaszewski <brgl@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
 Daniel Thompson <danielt@kernel.org>, Jingoo Han <jingoohan1@gmail.com>,
 Pavel Machek <pavel@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>,
 Mark Brown <broonie@kernel.org>, Aaro Koskinen <aaro.koskinen@iki.fi>,
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>,
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>,
 Russell King <linux@armlinux.org.uk>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
 Helge Deller <deller@gmx.de>, Jaroslav Kysela <perex@perex.cz>,
 Takashi Iwai <tiwai@suse.com>, Peter Ujfalusi <peter.ujfalusi@gmail.com>,
 Jarkko Nikula <jarkko.nikula@bitmer.com>
Cc: Jessica Zhang <jessica.zhang@oss.qualcomm.com>,
 linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-leds@vger.kernel.org, linux-sound@vger.kernel.org,
 linux-omap@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-pwm@vger.kernel.org, linux-fbdev@vger.kernel.org,
 letux-kernel@openphoenux.org, kernel@pyra-handheld.com
References: <cover.1795505160.git.hns@goldelico.com>
 <163581590b662ebc7a12ccac3cc191b9a3ed4240.1795505160.git.hns@goldelico.com>
Content-Language: en-US, fr
Autocrypt: addr=neil.armstrong@linaro.org; keydata=
 xsBNBE1ZBs8BCAD78xVLsXPwV/2qQx2FaO/7mhWL0Qodw8UcQJnkrWmgTFRobtTWxuRx8WWP
 GTjuhvbleoQ5Cxjr+v+1ARGCH46MxFP5DwauzPekwJUD5QKZlaw/bURTLmS2id5wWi3lqVH4
 BVF2WzvGyyeV1o4RTCYDnZ9VLLylJ9bneEaIs/7cjCEbipGGFlfIML3sfqnIvMAxIMZrvcl9
 qPV2k+KQ7q+aXavU5W+yLNn7QtXUB530Zlk/d2ETgzQ5FLYYnUDAaRl+8JUTjc0CNOTpCeik
 80TZcE6f8M76Xa6yU8VcNko94Ck7iB4vj70q76P/J7kt98hklrr85/3NU3oti3nrIHmHABEB
 AAHNKk5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPsLAkQQTAQoA
 OwIbIwULCQgHAwUVCgkICwUWAgMBAAIeAQIXgBYhBInsPQWERiF0UPIoSBaat7Gkz/iuBQJk
 Q5wSAhkBAAoJEBaat7Gkz/iuyhMIANiD94qDtUTJRfEW6GwXmtKWwl/mvqQtaTtZID2dos04
 YqBbshiJbejgVJjy+HODcNUIKBB3PSLaln4ltdsV73SBcwUNdzebfKspAQunCM22Mn6FBIxQ
 GizsMLcP/0FX4en9NaKGfK6ZdKK6kN1GR9YffMJd2P08EO8mHowmSRe/ExAODhAs9W7XXExw
 UNCY4pVJyRPpEhv373vvff60bHxc1k/FF9WaPscMt7hlkbFLUs85kHtQAmr8pV5Hy9ezsSRa
 GzJmiVclkPc2BY592IGBXRDQ38urXeM4nfhhvqA50b/nAEXc6FzqgXqDkEIwR66/Gbp0t3+r
 yQzpKRyQif3OwE0ETVkGzwEIALyKDN/OGURaHBVzwjgYq+ZtifvekdrSNl8TIDH8g1xicBYp
 QTbPn6bbSZbdvfeQPNCcD4/EhXZuhQXMcoJsQQQnO4vwVULmPGgtGf8PVc7dxKOeta+qUh6+
 SRh3vIcAUFHDT3f/Zdspz+e2E0hPV2hiSvICLk11qO6cyJE13zeNFoeY3ggrKY+IzbFomIZY
 4yG6xI99NIPEVE9lNBXBKIlewIyVlkOaYvJWSV+p5gdJXOvScNN1epm5YHmf9aE2ZjnqZGoM
 Mtsyw18YoX9BqMFInxqYQQ3j/HpVgTSvmo5ea5qQDDUaCsaTf8UeDcwYOtgI8iL4oHcsGtUX
 oUk33HEAEQEAAcLAXwQYAQIACQUCTVkGzwIbDAAKCRAWmrexpM/4rrXiB/sGbkQ6itMrAIfn
 M7IbRuiSZS1unlySUVYu3SD6YBYnNi3G5EpbwfBNuT3H8//rVvtOFK4OD8cRYkxXRQmTvqa3
 3eDIHu/zr1HMKErm+2SD6PO9umRef8V82o2oaCLvf4WeIssFjwB0b6a12opuRP7yo3E3gTCS
 KmbUuLv1CtxKQF+fUV1cVaTPMyT25Od+RC1K+iOR0F54oUJvJeq7fUzbn/KdlhA8XPGzwGRy
 4zcsPWvwnXgfe5tk680fEKZVwOZKIEuJC3v+/yZpQzDvGYJvbyix0lHnrCzq43WefRHI5XTT
 QbM0WUIBIcGmq38+OgUsMYu4NzLu7uZFAcmp6h8g
Organization: Linaro
In-Reply-To: <163581590b662ebc7a12ccac3cc191b9a3ed4240.1795505160.git.hns@goldelico.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/24/26 08:25, H. Nikolaus Schaller wrote:
> Connect the TPO TD043MTEA1 DRM panel to its backlight described in
> Device Tree by calling drm_panel_of_backlight() during probe. Without
> this association, the panel does not control the DT backlight.
> 
> Signed-off-by: H. Nikolaus Schaller <hns@goldelico.com>
> ---
> 
> Notes:
>      Changes against V1:
>      - Explain the DT backlight lookup performed by drm_panel_of_backlight().
>        Commit-message review assisted by ChatGPT; code unchanged.
> 
>   drivers/gpu/drm/panel/panel-tpo-td043mtea1.c | 4 ++++
>   1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/gpu/drm/panel/panel-tpo-td043mtea1.c b/drivers/gpu/drm/panel/panel-tpo-td043mtea1.c
> index b18af526b54c5..cb2fa393591c8 100644
> --- a/drivers/gpu/drm/panel/panel-tpo-td043mtea1.c
> +++ b/drivers/gpu/drm/panel/panel-tpo-td043mtea1.c
> @@ -450,6 +450,10 @@ static int td043mtea1_probe(struct spi_device *spi)
>   		return ret;
>   	}
>   
> +	ret = drm_panel_of_backlight(&lcd->panel);
> +	if (ret)
> +		return ret;
> +
>   	ret = sysfs_create_group(&spi->dev.kobj, &td043mtea1_attr_group);
>   	if (ret < 0) {
>   		dev_err(&spi->dev, "failed to create sysfs files\n");

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
