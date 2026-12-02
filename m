Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796178037;
	b=KEtSJtSVM5AFoK5mzBZScL4xMrDIby1w/hXFPp8nNHlvpp2X01gwnooTtBUweZGUFIRd
	 G0Z1LYUY/8KnJ6AE3V9yTItCJaUimh3ElQkbyM7YIGYIisTMi1YIUwcx3cgpFNBCeHdXD
	 yVi9A4RjPPxa2UYoXo3NxRZ7kYvLdv98t9zk5u0gVH/H+4j01OAzOq38fMdvvtDKdP6e5
	 elvZPEOMlAiRl2oxHK0HyxBamY5JLt0pZASlRTZC5KG1z1E7qGaPPMapcyfwo5lOyt9VJ
	 A9pPPn8IdNIIBBKg6RGv38rGUW0wlIqIiQFQwjs38SJNg746xNkKAdTV9NCus4rIksg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796178037;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=vms66Q8hkq9AHqemNSfUv+R4SG3g5o8B7IGCaAZzJV4=;
	b=ZA1RqwFJir/S/565xsgNzbOaG7CQjDKStaO5vjfOIF2HmgiOXMsM92L5q0CNtgxBJqDq
	 O5GImQdX7mOS/gwz8X3AHBZWiZmv0degXkyhfHfaTZh6BJlrn/wdO3kRaThv0wdz8ihcR
	 +Qvf6z9Dt2KbHsgzGjDzG05uYwnHu724rHfyb/VVcA3aCvn6l7CzBP5HHL2d6OUF57PwB
	 8DYqvb9mqgPqBDGUkYyG5ELyU3Ann0VU7WUujRQmpQaKB7zv+b5xI58+0IpdbuxIOgJ87
	 9/Jx+lQEg6w8ONL0H5Bc1sN3UeFzUpFDMoWNTVa5/KrB4Qh7XNd3n5Nuh86+RWEoOSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=pA8C0kRC;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0FC060A381D;
	Wed,  2 Dec 2026 02:20:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0FC060A381D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=pA8C0kRC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796178035;
	bh=t+xetk0qL/QaEyRk4g+sVAHOwkTarikz1hNl37ieeJk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=pA8C0kRC4DVTbtNpOmEPsMwsDxooO4NEnyUXiWXLHzBD5m6mz9eT7S2SU4zZ+dhxi
	 GhQijCCVqVyVkn0mH8Vo7mbv992XAGiupnWH38ZtyQaEUv3CNoIDfA4rtxg3Ytk9DZ
	 1VTL4OBHYPS4RZ0VK5SPBejZXJf7tqmlHBEPI7t4+YuoRHF2RSqh0uGlXq5c5ApVKX
	 xXBwFFjsKO31KuUzcnBQUhkWTYvASbadZxUbeNwjhlEpLQUxBbgdlW3XotQZcV+g92
	 XnhrdZIt6QIBb13b/YIuSPishEeNOMM6VV99RMR2t8LB7HsttJh1FSMJCAGn7YdpRj
	 pqW1dkbTLMK2g==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 1BDC217E3A03;
	Wed, 02 Dec 2026 03:20:35 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 02 Dec 2026 04:20:16 +0200
Subject: [PATCH v2 22/25] drm/tests: hdmi: Verify SCDC resync on hotplug
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-drm-conn-hdmi-cleanup-v2-22-ba7d32550ea4@collabora.com>
References: <20261202-drm-conn-hdmi-cleanup-v2-0-ba7d32550ea4@collabora.com>
In-Reply-To: <20261202-drm-conn-hdmi-cleanup-v2-0-ba7d32550ea4@collabora.com>
To: Helge Deller <deller@gmx.de>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Sam Ravnborg <sam@ravnborg.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>
Cc: kernel@collabora.com, linux-fbdev@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2

When a sink gets reconnected while the display pipeline is active, its
SCDC scrambling setup is lost and must be restored through a CRTC reset.
This is handled by drm_connector_hdmi_sync_scdc(), which is invoked by
the HDMI connector hotplug and .force_ctx() helpers.

Count the encoder enables to detect CRTC resets, and add tests to make
sure that:

- the CRTC is reset only if the sink got (re)plugged, the active mode
  needs scrambling and the sink reports scrambling as disabled
- drm_atomic_helper_connector_hdmi_hotplug() leaves the pipeline alone
  on disconnect, while on reconnect it restores the sink setup only if
  the sink lost it while being unplugged
- DDC errors are reported by drm_connector_hdmi_sync_scdc(), but not by
  drm_atomic_helper_connector_hdmi_hotplug(), as .detect_ctx() may only
  return a connector status or -EDEADLK
- drm_atomic_helper_connector_hdmi_force_ctx() restores the sink setup

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c | 312 +++++++++++++++++++++
 1 file changed, 312 insertions(+)

diff --git a/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c b/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c
index 44204fcd4e16..e7b603b7f06c 100644
--- a/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c
+++ b/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c
@@ -42,6 +42,7 @@ struct drm_atomic_helper_connector_hdmi_priv {
 	size_t current_edid_len;
 
 	int hdmi_update_failures;
+	unsigned int encoder_enable_count;
 
 	u8 spd_infoframe[HDMI_INFOFRAME_SIZE(SPD)];
 	size_t spd_infoframe_len;
@@ -315,6 +316,8 @@ static void test_encoder_atomic_enable(struct drm_encoder *encoder,
 		encoder_to_priv(encoder);
 	int ret;
 
+	priv->encoder_enable_count++;
+
 	ret = drm_atomic_helper_connector_hdmi_update_infoframes(&priv->connector, state);
 	if (ret)
 		priv->hdmi_update_failures++;
@@ -4790,12 +4793,321 @@ static struct kunit_suite drm_atomic_helper_connector_hdmi_scrambling_test_suite
 	.test_cases	= drm_atomic_helper_connector_hdmi_scrambling_tests,
 };
 
+static const struct drm_edid *test_read_edid(struct drm_connector *connector)
+{
+	struct drm_atomic_helper_connector_hdmi_priv *priv =
+		connector_to_priv(connector);
+
+	return drm_edid_alloc(priv->current_edid, priv->current_edid_len);
+}
+
+static const struct drm_connector_hdmi_funcs scdc_read_edid_connector_hdmi_funcs = {
+	.vendor = "Vendor",
+	.product = "Product",
+	.supported_hdmi_ver = HDMI_VERSION_2_0,
+	.supported_formats = BIT(DRM_OUTPUT_COLOR_FORMAT_RGB444),
+	.max_bpc = 8,
+	.read_edid = test_read_edid,
+	.scrambler_enable = count_scrambler_enable,
+	.scrambler_disable = count_scrambler_disable,
+	.avi = {
+		.clear_infoframe = accept_infoframe_clear_infoframe,
+		.write_infoframe = accept_infoframe_write_infoframe,
+	},
+	.hdmi = {
+		.clear_infoframe = accept_infoframe_clear_infoframe,
+		.write_infoframe = accept_infoframe_write_infoframe,
+	},
+};
+
+/*
+ * Sets up an HDMI 2.0 connector attached to a sink supporting scrambling and
+ * drives the given CEA mode on it, leaving the locks held in @ctx.
+ */
+static struct drm_atomic_helper_connector_hdmi_priv *
+sync_scdc_test_init(struct kunit *test,
+		    const struct drm_connector_hdmi_funcs *hdmi_funcs,
+		    u8 vic, struct drm_modeset_acquire_ctx *ctx)
+{
+	struct drm_atomic_helper_connector_hdmi_priv *priv;
+	struct drm_display_mode *mode;
+	int ret;
+
+	priv = drm_kunit_helper_connector_hdmi_init_with_scdc(test, hdmi_funcs,
+				test_edid_hdmi_4k_rgb_yuv420_dc_max_600mhz);
+	KUNIT_ASSERT_NOT_NULL(test, priv);
+
+	drm_encoder_helper_add(&priv->encoder, &test_encoder_helper_funcs);
+
+	mode = drm_kunit_display_mode_from_cea_vic(test, &priv->drm, vic);
+	KUNIT_ASSERT_NOT_NULL(test, mode);
+
+	drm_modeset_acquire_init(ctx, 0);
+
+retry_conn_enable:
+	ret = drm_kunit_helper_enable_crtc_connector(test, &priv->drm,
+						     priv->crtc,
+						     &priv->connector,
+						     mode, ctx);
+	if (ret == -EDEADLK) {
+		ret = drm_modeset_backoff(ctx);
+		if (!ret)
+			goto retry_conn_enable;
+	}
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	KUNIT_ASSERT_EQ(test, priv->encoder_enable_count, 1);
+
+	return priv;
+}
+
+struct drm_hdmi_sync_scdc_test {
+	const char *desc;
+	u8 vic;
+	bool plugged;
+	u8 tmds_config;
+	int xfer_err;
+	int expected_ret;
+	bool expected_reset;
+};
+
+static const struct drm_hdmi_sync_scdc_test drm_hdmi_sync_scdc_params[] = {
+	{
+		.desc = "scrambling lost",
+		.vic = 97,
+		.plugged = true,
+		.expected_reset = true,
+	},
+	{
+		.desc = "scrambling active",
+		.vic = 97,
+		.plugged = true,
+		.tmds_config = SCDC_SCRAMBLING_ENABLE,
+	},
+	{
+		.desc = "scrambling not needed",
+		.vic = 16,
+		.plugged = true,
+	},
+	{
+		.desc = "unplugged",
+		.vic = 97,
+		.plugged = false,
+	},
+	{
+		.desc = "ddc error",
+		.vic = 97,
+		.plugged = true,
+		.xfer_err = -EIO,
+		.expected_ret = -EIO,
+	},
+};
+
+static void drm_hdmi_sync_scdc_desc(const struct drm_hdmi_sync_scdc_test *t,
+				    char *desc)
+{
+	strscpy(desc, t->desc, KUNIT_PARAM_DESC_SIZE);
+}
+
+KUNIT_ARRAY_PARAM(drm_hdmi_sync_scdc, drm_hdmi_sync_scdc_params,
+		  drm_hdmi_sync_scdc_desc);
+
+/*
+ * Test that drm_connector_hdmi_sync_scdc() resets the CRTC to restore the sink
+ * scrambling setup only when the sink got (re)plugged, the active mode needs
+ * scrambling and the sink reports it as disabled.
+ */
+static void drm_test_hdmi_sync_scdc(struct kunit *test)
+{
+	const struct drm_hdmi_sync_scdc_test *params = test->param_value;
+	struct drm_atomic_helper_connector_hdmi_priv *priv;
+	struct drm_modeset_acquire_ctx ctx;
+	unsigned int xfer_count;
+	int ret;
+
+	priv = sync_scdc_test_init(test, &scdc_connector_hdmi_funcs,
+				   params->vic, &ctx);
+
+	KUNIT_ASSERT_EQ(test, priv->connector.state->hdmi.scrambler_needed,
+			params->vic == 97);
+
+	priv->scdc_regs[SCDC_TMDS_CONFIG] = params->tmds_config;
+	priv->scdc_xfer_err = params->xfer_err;
+	xfer_count = priv->scdc_xfer_count;
+
+retry:
+	ret = drm_connector_hdmi_sync_scdc(&priv->connector, params->plugged, &ctx);
+	if (ret == -EDEADLK) {
+		ret = drm_modeset_backoff(&ctx);
+		if (!ret)
+			goto retry;
+	}
+	KUNIT_EXPECT_EQ(test, ret, params->expected_ret);
+
+	KUNIT_EXPECT_EQ(test, priv->encoder_enable_count,
+			params->expected_reset ? 2 : 1);
+
+	if (!params->plugged || params->vic != 97)
+		KUNIT_EXPECT_EQ(test, priv->scdc_xfer_count, xfer_count);
+
+	drm_modeset_drop_locks(&ctx);
+	drm_modeset_acquire_fini(&ctx);
+}
+
+struct drm_hdmi_sync_scdc_hotplug_test {
+	const char *desc;
+	bool sink_reset;
+};
+
+static const struct drm_hdmi_sync_scdc_hotplug_test
+drm_hdmi_sync_scdc_hotplug_params[] = {
+	{ .desc = "sink setup lost", .sink_reset = true, },
+	{ .desc = "sink setup kept", .sink_reset = false, },
+};
+
+static void
+drm_hdmi_sync_scdc_hotplug_desc(const struct drm_hdmi_sync_scdc_hotplug_test *t,
+				char *desc)
+{
+	strscpy(desc, t->desc, KUNIT_PARAM_DESC_SIZE);
+}
+
+KUNIT_ARRAY_PARAM(drm_hdmi_sync_scdc_hotplug,
+		  drm_hdmi_sync_scdc_hotplug_params,
+		  drm_hdmi_sync_scdc_hotplug_desc);
+
+/*
+ * Test that drm_atomic_helper_connector_hdmi_hotplug() leaves the pipeline
+ * alone on disconnect, while on reconnect it restores the sink scrambling
+ * setup only if the sink lost it while being unplugged.
+ */
+static void drm_test_hdmi_sync_scdc_hotplug(struct kunit *test)
+{
+	const struct drm_hdmi_sync_scdc_hotplug_test *params = test->param_value;
+	struct drm_atomic_helper_connector_hdmi_priv *priv;
+	struct drm_modeset_acquire_ctx ctx;
+	struct drm_connector *conn;
+	int ret;
+
+	priv = sync_scdc_test_init(test, &scdc_read_edid_connector_hdmi_funcs,
+				   97, &ctx);
+	KUNIT_ASSERT_TRUE(test, priv->connector.state->hdmi.scrambler_needed);
+
+	priv->scdc_regs[SCDC_TMDS_CONFIG] = SCDC_SCRAMBLING_ENABLE;
+	conn = &priv->connector;
+
+retry_disconnect:
+	ret = drm_atomic_helper_connector_hdmi_hotplug(conn, &ctx,
+						       connector_status_disconnected);
+	if (ret == -EDEADLK) {
+		ret = drm_modeset_backoff(&ctx);
+		if (!ret)
+			goto retry_disconnect;
+	}
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, priv->encoder_enable_count, 1);
+	KUNIT_EXPECT_FALSE(test, conn->display_info.is_hdmi);
+
+	/* Simulate the sink losing its SCDC setup while being unplugged */
+	if (params->sink_reset)
+		priv->scdc_regs[SCDC_TMDS_CONFIG] = 0;
+
+retry_connect:
+	ret = drm_atomic_helper_connector_hdmi_hotplug(conn, &ctx,
+						       connector_status_connected);
+	if (ret == -EDEADLK) {
+		ret = drm_modeset_backoff(&ctx);
+		if (!ret)
+			goto retry_connect;
+	}
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_TRUE(test, conn->display_info.hdmi.scdc.scrambling.supported);
+	KUNIT_EXPECT_EQ(test, priv->encoder_enable_count,
+			params->sink_reset ? 2 : 1);
+
+	drm_modeset_drop_locks(&ctx);
+	drm_modeset_acquire_fini(&ctx);
+}
+
+/*
+ * Test that drm_atomic_helper_connector_hdmi_hotplug() doesn't report SCDC
+ * errors, as .detect_ctx() may only return a connector status or -EDEADLK.
+ */
+static void drm_test_hdmi_sync_scdc_hotplug_ddc_error(struct kunit *test)
+{
+	struct drm_atomic_helper_connector_hdmi_priv *priv;
+	struct drm_modeset_acquire_ctx ctx;
+	int ret;
+
+	priv = sync_scdc_test_init(test, &scdc_read_edid_connector_hdmi_funcs,
+				   97, &ctx);
+
+	priv->scdc_xfer_err = -EIO;
+
+retry:
+	ret = drm_atomic_helper_connector_hdmi_hotplug(&priv->connector, &ctx,
+						       connector_status_connected);
+	if (ret == -EDEADLK) {
+		ret = drm_modeset_backoff(&ctx);
+		if (!ret)
+			goto retry;
+	}
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, priv->encoder_enable_count, 1);
+
+	drm_modeset_drop_locks(&ctx);
+	drm_modeset_acquire_fini(&ctx);
+}
+
+/*
+ * Test that drm_atomic_helper_connector_hdmi_force_ctx() restores the sink
+ * scrambling setup of a connector forced on.
+ */
+static void drm_test_hdmi_sync_scdc_force_ctx(struct kunit *test)
+{
+	struct drm_atomic_helper_connector_hdmi_priv *priv;
+	struct drm_modeset_acquire_ctx ctx;
+	int ret;
+
+	priv = sync_scdc_test_init(test, &scdc_read_edid_connector_hdmi_funcs,
+				   97, &ctx);
+
+	KUNIT_ASSERT_EQ(test, priv->connector.status, connector_status_connected);
+
+retry:
+	ret = drm_atomic_helper_connector_hdmi_force_ctx(&priv->connector, &ctx);
+	if (ret == -EDEADLK) {
+		ret = drm_modeset_backoff(&ctx);
+		if (!ret)
+			goto retry;
+	}
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, priv->encoder_enable_count, 2);
+
+	drm_modeset_drop_locks(&ctx);
+	drm_modeset_acquire_fini(&ctx);
+}
+
+static struct kunit_case drm_atomic_helper_connector_hdmi_sync_scdc_tests[] = {
+	KUNIT_CASE_PARAM(drm_test_hdmi_sync_scdc, drm_hdmi_sync_scdc_gen_params),
+	KUNIT_CASE_PARAM(drm_test_hdmi_sync_scdc_hotplug,
+			 drm_hdmi_sync_scdc_hotplug_gen_params),
+	KUNIT_CASE(drm_test_hdmi_sync_scdc_hotplug_ddc_error),
+	KUNIT_CASE(drm_test_hdmi_sync_scdc_force_ctx),
+	{ }
+};
+
+static struct kunit_suite drm_atomic_helper_connector_hdmi_sync_scdc_test_suite = {
+	.name		= "drm_atomic_helper_connector_hdmi_sync_scdc",
+	.test_cases	= drm_atomic_helper_connector_hdmi_sync_scdc_tests,
+};
+
 kunit_test_suites(
 	&drm_atomic_helper_connector_hdmi_check_test_suite,
 	&drm_atomic_helper_connector_hdmi_reset_test_suite,
 	&drm_atomic_helper_connector_hdmi_mode_valid_test_suite,
 	&drm_atomic_helper_connector_hdmi_infoframes_test_suite,
 	&drm_atomic_helper_connector_hdmi_scrambling_test_suite,
+	&drm_atomic_helper_connector_hdmi_sync_scdc_test_suite,
 );
 
 MODULE_AUTHOR("Maxime Ripard <mripard@kernel.org>");

-- 
2.56.0

