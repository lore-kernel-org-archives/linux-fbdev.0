Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424323;
	b=YHVWdmdCfPLRPCRWCb+jsEnqO6HWWAShs8e8VM8Lqnt8WefQVsM0ZYd9oBzVdKl0Hp5b
	 rQZ+hqjZfmcJ3jgVfCoyX66RfPeNI2tT7fUANwrUBGljG0pulOZHSA+/FV6gzV4/OGimI
	 DbUHsa4BDZC2jAw/fm4eI7WtjnopdUEj5Y2ek4jLiiFCI4cmMNRO+imsSeJQW0RyCzGrU
	 TpNFh1cNnbOFIPSoTLaSVwHG7Xs6SLNAX/GC8xjr8OAZpBfJpQJw+g2fxoPBOg4+KYwu7
	 sBt0pl/ULyiluUyc6JeCCam+BbAjVeh5rnqjv2hliSVPTcvtG/wynREOKqV2LvtSinQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424323;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=q7827cnEXprE93oybZ9Kr/gPDZOiKJ7OywyOZnh8sSI=;
	b=uIhfLL2HPzNnLaZRqsBnsZgXZEF1y9df1qKw6z9fISz38LbziDnGw7ChnPDsXIH+6Gu2
	 pc9ginVlr/7J7IKZ2iuJENrKmVvlRhFWMS452B+UuyYVLkvjHYlOcYh/y84kdiK3ggDi/
	 sTEyt1Q8QjutzA3f4xurnmRqb/ew7jKim40cyxNCVAKUomQhbQreczdxO0fRMib2z5UjR
	 QEnswjMjz6HesvHecG/pbT7347ACVlU+2EPSQCt1S8OOP6rbGo79vPS9MdOcLdMJg6ydu
	 vAW2BRJiJ5KI8bFShdjwiyFuEc2DU26cCcECOjNWcVMcDuF9Y7ohuqLhGMFo/u+oGGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=D0jFlIH+;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4805A606A32D;
	Wed, 16 Dec 2026 12:32:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4805A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=D0jFlIH+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797424321;
	bh=QjieM9NcVaWuklLNaPHcq5sPfjqb0LngTJv9RRDliSc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=D0jFlIH+uYDcRoeXGmG/CtYloIqGF5uCxaiw7RK3ym+KL/gz4A72GnWBq+8gLU1QN
	 iBh4GQ5pQO/fzoJqhEr2TDUWZNbtzjDJU00Z2F0q4K6aFGIopnCuXIpMNxfZzlrTkK
	 DOON+0u6NtKgL6ZIca05+6iohxCP6wJTuCR2ykNmGghHh2PzFwn7eCj2wRwxiFGNqq
	 mXpyvQECBXHP93hLiKw6DTRM4bD9wCAbmZq8h6fvIr5zxhTr+nRJP4cn46ICB3TXVp
	 WnrySUcw8vNyZCihSUT2K1INZyQa3RTBhN0H+WHXPX3xDDXNVf9iQ2qmUDm2B7Uvl5
	 FzL9A2cKjcc5w==
Received: from [100.64.0.241] (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id CBAF517E00B2;
	Wed, 16 Dec 2026 13:32:00 +0100 (CET)
Message-ID: <a682a5b9-8d7b-42c5-b250-07a887a4362d@collabora.com>
Date: Wed, 16 Dec 2026 14:32:00 +0200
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
Subject: Re: [PATCH v2 21/25] drm/tests: hdmi: Add HDMI 2.0 scrambling helpers
 coverage
To: Maxime Ripard <mripard@kernel.org>
Cc: Helge Deller <deller@gmx.de>, Thomas Zimmermann <tzimmermann@suse.de>,
 Sam Ravnborg <sam@ravnborg.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 kernel@collabora.com, linux-fbdev@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261202-drm-conn-hdmi-cleanup-v2-0-ba7d32550ea4@collabora.com>
 <20261202-drm-conn-hdmi-cleanup-v2-21-ba7d32550ea4@collabora.com>
 <ayJgTvqRDRPwGRW5@houat>
Content-Language: en-US
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
In-Reply-To: <ayJgTvqRDRPwGRW5@houat>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Maxime,

On 12/16/26 12:15 PM, Maxime Ripard wrote:
> Hi,
> 
> On Wed, Dec 02, 2026 at 04:20:15AM +0200, Cristian Ciocaltea wrote:
>> In order to provide test coverage for the scrambling helpers, i.e.
>> drm_hdmi_mode_needs_scrambling() and
>> drm_connector_hdmi_{enable,disable}_scrambling(), as well as the SCDC
>> status monitoring work, provide a fake DDC adapter modelling the SCDC
>> register map of a sink, and let __connector_hdmi_init() optionally hook
>> it up to the connector, so that the sink side of the scrambling setup
>> can be verified.
> 
> Given that DDC is mandatory for HDMI iirc, is there a reason to make it
> optional?

No particular reason, just wanted to keep some flexibility.  Should we enable
this unconditionally, i.e. drop the 'with_scdc' check below?

[...]

>> +	if (with_scdc) {
>> +		strscpy(priv->ddc.name, "fake-scdc-ddc", sizeof(priv->ddc.name));
>> +		priv->ddc.owner = THIS_MODULE;
>> +		priv->ddc.algo = &fake_scdc_algorithm;
>> +		priv->ddc.dev.parent = dev;
>> +		i2c_set_adapdata(&priv->ddc, priv);
>> +
>> +		ret = i2c_add_adapter(&priv->ddc);
>> +		KUNIT_ASSERT_EQ(test, ret, 0);
>> +
>> +		ret = kunit_add_action_or_reset(test, i2c_del_adapter_wrapper,
>> +						&priv->ddc);
>> +		KUNIT_ASSERT_EQ(test, ret, 0);
>> +
>> +		ddc = &priv->ddc;
>> +	}
>> +
> 
> I'd turn this into its own function

Like having a small helper for DDC setup?

[...]

>> +static int count_scrambler_enable(struct drm_connector *connector)
>> +{
>> +	struct drm_atomic_helper_connector_hdmi_priv *priv =
>> +		connector_to_priv(connector);
>> +
>> +	priv->scrambler_enable_count++;
>> +
>> +	return priv->scrambler_enable_ret;
>> +}
>> +
>> +static int count_scrambler_disable(struct drm_connector *connector)
>> +{
>> +	struct drm_atomic_helper_connector_hdmi_priv *priv =
>> +		connector_to_priv(connector);
>> +
>> +	priv->scrambler_disable_count++;
>> +
>> +	return 0;
>> +}
>> +
> 
> Is there any drawback to always register them for HDMI 2.0 too?

It shouldn't, so we could get rid of the dummy
accept_scrambler_{enable,disable}() callbacks.

>> +
>> +	conn = &priv->connector;
>> +	KUNIT_ASSERT_TRUE(test, conn->display_info.hdmi.scdc.scrambling.supported);
>> +
>> +	conn_state = kunit_kzalloc(test, sizeof(*conn_state), GFP_KERNEL);
>> +	KUNIT_ASSERT_NOT_NULL(test, conn_state);
> 
> You should use atomic_create_state here

Ack.

>> +	conn_state->hdmi.scrambler_needed = false;
> 
> And here an assertion

Ack.

>> +	priv->scdc_regs[SCDC_TMDS_CONFIG] = SCDC_TMDS_CONFIG_SCRAMBLED;
> 
> I'd move this part above to make it clear it's part of the
> initial state setup, not the behaviour you want to test

Ack.

> 
>> +	ret = drm_connector_hdmi_enable_scrambling(conn, conn_state);
>> +	KUNIT_EXPECT_EQ(test, ret, 0);
>> +
>> +	KUNIT_EXPECT_EQ(test, priv->scdc_regs[SCDC_TMDS_CONFIG], 0);
>> +	KUNIT_EXPECT_EQ(test, priv->scrambler_enable_count, 0);
>> +	KUNIT_EXPECT_FALSE(test, conn->hdmi.scrambler_enabled);
>> +	KUNIT_EXPECT_FALSE(test, conn->hdmi.scdc_work_initialized);
>> +}
>> +
>> +/*
>> + * Test that enabling scrambling fails without touching the sink when the
>> + * source doesn't support it.
>> + */
>> +static void drm_test_hdmi_scrambling_enable_source_unsupported(struct kunit *test)
>> +{
>> +	struct drm_connector_hdmi_funcs hdmi_funcs = scdc_connector_hdmi_funcs;
>> +	struct drm_atomic_helper_connector_hdmi_priv *priv;
>> +	struct drm_connector_state *conn_state;
>> +	struct drm_connector *conn;
>> +	int ret;
>> +
>> +	hdmi_funcs.supported_hdmi_ver = HDMI_VERSION_1_4;
> 
> I really don't think we should modify data. I'd rather create multiple
> sets of drm_connector_hdmi_funcs for 1.4 and 2.0 if we need to.

Ack.

[...]

>> +	conn = &priv->connector;
>> +	KUNIT_ASSERT_TRUE(test, conn->display_info.hdmi.scdc.scrambling.supported);
>> +
>> +	conn_state = kunit_kzalloc(test, sizeof(*conn_state), GFP_KERNEL);
>> +	KUNIT_ASSERT_NOT_NULL(test, conn_state);
>> +
>> +	conn_state->hdmi.scrambler_needed = true;
>> +
>> +	priv->scdc_xfer_err = -EIO;
> 
> And same story there. We should have a dedicated set of functions that
> always return an error.

Sure, will do.

Thanks,
Cristian
