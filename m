Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797992076;
	b=VMqgIDgpmVuQ0fBMySmZ7kFBn2I5gw7jZ9tnX9MhNmWwGj7RPzhj18ikxKG3KxnJweN6
	 mZHEX1a8iM3ekyE5UC0H8+MqQS0DF7a01t9+RIVDdBpUENzSTeByp9w6g6Uce9r/VHWVo
	 YcRjal1njZ9Xq/6KQLZfuoosmGjSUmBg1+cmkb6EnXjSnJrPdggQCjKd8AbMslVoNeg2v
	 gKVC2DbareocM5irlXw830qfdyOerYkmQNdmZj/vNTuVCkrbr+wZWA1hMEnCrlo8qFpnl
	 Kqh2iO4+EeK94bXiq/MMzLlAfn/kGWuAcsqrTWcd95GP01ulzAjv9MtVfOJJ79nMc/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797992076;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=DPGTdukMXFUwjLVXORobxhUY3Fv2gHRixJ6hnGTwJnw=;
	b=S418fl5lv5GL7+HFCXpgZtI27rsfG+r48vkR5jdIzHHDFwCunttTIOJRTYeDeI5if7DV
	 QwYZJrAw0DfRyNGoSOAmliju5BMsIfYql8vHqfmpolOzMy1c7N2HqQbvEgqNugl9p6WzI
	 D32ADfBOxdnRGgW0yrcfYYitD30mY/HWWauif4/g7OaRsXQHX4edIxflRDqyNiXNNAGTZ
	 pPgQJQGhx2YVZPEFhxc0uUMZ1QOWNiLmaF3GLE3uO30511JfH6zyTvt+555fTthWAtY4N
	 MWVKxK1a2buQlv7PVBWQm0fwQa9kiIwgF+uYHhM6oPweCnapOkP0VL9f7HxKGpUViaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=cVQEPXiJ;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE0DA606A689;
	Wed, 23 Dec 2026 02:14:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE0DA606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=cVQEPXiJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797992074;
	bh=w0F+GPWBJRI65INBGsdr63P4dZ0LtgPXV9d0LSBhuGE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=cVQEPXiJHGBpFTuuAP3LWv0Xe2NHd6hP3wdEF/Nk7Gg/aIAv7Xl/ZynDVZeB+j+LM
	 Fm3e/3su8T9pK6fWwD4nihN76B7VkpZauiyFBhfUNG21tJae2W4zlLjF9KqJkhXwlR
	 aGJR/W9e3mRGDI5eMckk8O1HgJjZf/YMosdyHw007SAQKlfAqAnS+C96v3cMvoqUNC
	 9U16hFHWiHNN+rJGuTnw5Qk9QbLAaIBH1ApiCqIn3uR3yfWzHcxUSe6yHPlMXMtNiV
	 oyV67Xh1HYZgyrS0NS3lS1T/riuUVbM9H2SdajjL584LWAA+kPW+TCCo+HLC33CpRI
	 g1OCqDZD4TkhQ==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 5735D17E3C81;
	Wed, 23 Dec 2026 03:14:34 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 23 Dec 2026 04:14:18 +0200
Subject: [PATCH v5 5/5] drm/tests: probe-helper: Add .force_ctx() callback
 coverage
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
Message-Id: <20261223-drm-conn-hdmi-cleanup-v5-5-542723c217b7@collabora.com>
References: <20261223-drm-conn-hdmi-cleanup-v5-0-542723c217b7@collabora.com>
In-Reply-To: <20261223-drm-conn-hdmi-cleanup-v5-0-542723c217b7@collabora.com>
To: Helge Deller <deller@gmx.de>, Sam Ravnborg <sam@ravnborg.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Luca Ceresoli <luca.ceresoli@bootlin.com>
Cc: kernel@collabora.com, linux-fbdev@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2

The .force_ctx() connector helper callback takes precedence over the
.force() connector callback when probing a forced connector.

Add tests to make sure that:

- .force_ctx() is called instead of .force(), with the forced status
  already set and the connection_mutex held through the acquire context
- errors other than -EDEADLK don't prevent the connector from being
  probed
- .force() is still called when .force_ctx() is not provided
- -EDEADLK makes the probe back off and retry, while restoring the
  connector status beforehand, so that the status change gets detected

For the latter, a genuine deadlock is needed, since
drm_modeset_backoff() expects a contended lock.  Create one with an
older acquire context in a kthread, which wounds the probe context by
requesting the connection_mutex while holding a lock that the probe
context tries to take from .force_ctx().

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/gpu/drm/tests/drm_probe_helper_test.c | 310 ++++++++++++++++++++++++++
 1 file changed, 310 insertions(+)

diff --git a/drivers/gpu/drm/tests/drm_probe_helper_test.c b/drivers/gpu/drm/tests/drm_probe_helper_test.c
index ebc0392585e7..e84bbb2e497a 100644
--- a/drivers/gpu/drm/tests/drm_probe_helper_test.c
+++ b/drivers/gpu/drm/tests/drm_probe_helper_test.c
@@ -3,6 +3,10 @@
  * Kunit test for drm_probe_helper functions
  */
 
+#include <linux/completion.h>
+#include <linux/kthread.h>
+#include <linux/sched/task.h>
+
 #include <drm/drm_atomic_state_helper.h>
 #include <drm/drm_connector.h>
 #include <drm/drm_device.h>
@@ -11,14 +15,24 @@
 #include <drm/drm_mode.h>
 #include <drm/drm_modes.h>
 #include <drm/drm_modeset_helper_vtables.h>
+#include <drm/drm_modeset_lock.h>
 #include <drm/drm_probe_helper.h>
 
 #include <kunit/test.h>
 
+struct drm_probe_helper_contender;
+
 struct drm_probe_helper_test_priv {
 	struct drm_device *drm;
 	struct device *dev;
 	struct drm_connector connector;
+
+	unsigned int force_count;
+	unsigned int force_ctx_count;
+	int force_ctx_ret;
+	bool force_ctx_locked;
+	enum drm_connector_status force_ctx_status;
+	struct drm_probe_helper_contender *contender;
 };
 
 static const struct drm_connector_helper_funcs drm_probe_helper_connector_helper_funcs = {
@@ -212,6 +226,302 @@ static struct kunit_suite drm_test_connector_helper_tv_get_modes_suite = {
 
 kunit_test_suite(drm_test_connector_helper_tv_get_modes_suite);
 
+/*
+ * Runs an acquire context older than the probe one, which first takes @lock,
+ * then waits to be told to also request the connection_mutex held by the
+ * probe context.  Being older, it wounds the probe context, which will get
+ * -EDEADLK as soon as it tries to take @lock.
+ */
+struct drm_probe_helper_contender {
+	struct drm_device *drm;
+	struct drm_modeset_lock lock;
+	struct completion locked;
+	struct completion go;
+};
+
+static int drm_probe_helper_contender_fn(void *data)
+{
+	struct drm_probe_helper_contender *contender = data;
+	struct drm_modeset_acquire_ctx ctx;
+	int ret;
+
+	drm_modeset_acquire_init(&ctx, 0);
+
+	ret = drm_modeset_lock(&contender->lock, &ctx);
+	complete(&contender->locked);
+	if (ret)
+		goto out;
+
+	if (!wait_for_completion_timeout(&contender->go, 5 * HZ)) {
+		ret = -ETIMEDOUT;
+		goto out;
+	}
+
+	/*
+	 * Being the older context, only a deadlock injected by
+	 * CONFIG_DEBUG_WW_MUTEX_SLOWPATH may happen here, which still needs
+	 * a proper backoff.
+	 */
+retry:
+	ret = drm_modeset_lock(&contender->drm->mode_config.connection_mutex,
+			       &ctx);
+	if (ret == -EDEADLK) {
+		ret = drm_modeset_backoff(&ctx);
+		if (!ret)
+			goto retry;
+	}
+
+out:
+	drm_modeset_drop_locks(&ctx);
+	drm_modeset_acquire_fini(&ctx);
+
+	return ret;
+}
+
+static struct drm_probe_helper_test_priv *
+connector_to_probe_priv(struct drm_connector *connector)
+{
+	return container_of(connector, struct drm_probe_helper_test_priv, connector);
+}
+
+static void drm_probe_helper_test_force(struct drm_connector *connector)
+{
+	connector_to_probe_priv(connector)->force_count++;
+}
+
+static int drm_probe_helper_test_force_ctx(struct drm_connector *connector,
+					   struct drm_modeset_acquire_ctx *ctx)
+{
+	struct drm_probe_helper_test_priv *priv = connector_to_probe_priv(connector);
+	struct drm_probe_helper_contender *contender = priv->contender;
+	int ret;
+
+	priv->force_ctx_count++;
+	priv->force_ctx_status = connector->status;
+	priv->force_ctx_locked =
+		drm_modeset_is_locked(&connector->dev->mode_config.connection_mutex);
+
+	if (contender && priv->force_ctx_count == 1) {
+		complete(&contender->go);
+
+		ret = drm_modeset_lock(&contender->lock, ctx);
+		if (ret)
+			return ret;
+	}
+
+	return priv->force_ctx_ret;
+}
+
+static int drm_probe_helper_test_get_modes(struct drm_connector *connector)
+{
+	return 0;
+}
+
+static const struct drm_connector_helper_funcs drm_probe_helper_force_ctx_helper_funcs = {
+	.get_modes	= drm_probe_helper_test_get_modes,
+	.force_ctx	= drm_probe_helper_test_force_ctx,
+};
+
+static const struct drm_connector_helper_funcs drm_probe_helper_force_helper_funcs = {
+	.get_modes	= drm_probe_helper_test_get_modes,
+};
+
+static const struct drm_connector_funcs drm_probe_helper_force_connector_funcs = {
+	.force			= drm_probe_helper_test_force,
+	.atomic_create_state	= drm_atomic_helper_connector_create_state,
+	.atomic_destroy_state	= drm_atomic_helper_connector_destroy_state,
+	.atomic_duplicate_state	= drm_atomic_helper_connector_duplicate_state,
+};
+
+static int drm_probe_helper_force_test_init(struct kunit *test)
+{
+	struct drm_probe_helper_test_priv *priv;
+	int ret;
+
+	priv = kunit_kzalloc(test, sizeof(*priv), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, priv);
+	test->priv = priv;
+
+	priv->dev = drm_kunit_helper_alloc_device(test);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, priv->dev);
+
+	priv->drm = __drm_kunit_helper_alloc_drm_device(test, priv->dev,
+							sizeof(*priv->drm), 0,
+							DRIVER_MODESET | DRIVER_ATOMIC);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, priv->drm);
+
+	ret = drmm_connector_init(priv->drm, &priv->connector,
+				  &drm_probe_helper_force_connector_funcs,
+				  DRM_MODE_CONNECTOR_HDMIA,
+				  NULL);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	drm_connector_helper_add(&priv->connector,
+				 &drm_probe_helper_force_ctx_helper_funcs);
+
+	priv->connector.force = DRM_FORCE_ON;
+
+	return 0;
+}
+
+static int drm_probe_helper_test_probe(struct drm_probe_helper_test_priv *priv)
+{
+	int count;
+
+	mutex_lock(&priv->drm->mode_config.mutex);
+
+	count = drm_helper_probe_single_connector_modes(&priv->connector, 1920, 1080);
+
+	mutex_unlock(&priv->drm->mode_config.mutex);
+
+	return count;
+}
+
+/*
+ * Test that probing a forced connector calls .force_ctx(), in favour of
+ * .force(), with the forced status already set and the connection_mutex held
+ * through the acquire context.
+ */
+static void drm_test_probe_helper_force_ctx(struct kunit *test)
+{
+	struct drm_probe_helper_test_priv *priv = test->priv;
+	int count;
+
+	count = drm_probe_helper_test_probe(priv);
+	KUNIT_EXPECT_GT(test, count, 0);
+
+	KUNIT_EXPECT_EQ(test, priv->force_ctx_count, 1);
+	KUNIT_EXPECT_EQ(test, priv->force_count, 0);
+	KUNIT_EXPECT_EQ(test, priv->force_ctx_status, connector_status_connected);
+	KUNIT_EXPECT_TRUE(test, priv->force_ctx_locked);
+	KUNIT_EXPECT_EQ(test, priv->connector.status, connector_status_connected);
+}
+
+/*
+ * Test that probing a connector forced off calls .force_ctx() with the
+ * disconnected status set.
+ */
+static void drm_test_probe_helper_force_ctx_off(struct kunit *test)
+{
+	struct drm_probe_helper_test_priv *priv = test->priv;
+	int count;
+
+	priv->connector.force = DRM_FORCE_OFF;
+
+	count = drm_probe_helper_test_probe(priv);
+	KUNIT_EXPECT_EQ(test, count, 0);
+
+	KUNIT_EXPECT_EQ(test, priv->force_ctx_count, 1);
+	KUNIT_EXPECT_EQ(test, priv->force_ctx_status, connector_status_disconnected);
+	KUNIT_EXPECT_EQ(test, priv->connector.status, connector_status_disconnected);
+}
+
+/*
+ * Test that a .force_ctx() error other than -EDEADLK doesn't prevent the
+ * forced connector from being probed.
+ */
+static void drm_test_probe_helper_force_ctx_error(struct kunit *test)
+{
+	struct drm_probe_helper_test_priv *priv = test->priv;
+	int count;
+
+	priv->force_ctx_ret = -EIO;
+
+	count = drm_probe_helper_test_probe(priv);
+	KUNIT_EXPECT_GT(test, count, 0);
+
+	KUNIT_EXPECT_EQ(test, priv->force_ctx_count, 1);
+	KUNIT_EXPECT_EQ(test, priv->connector.status, connector_status_connected);
+}
+
+/*
+ * Test that a .force_ctx() returning -EDEADLK makes the probe back off and
+ * retry, while restoring the connector status beforehand, so that the status
+ * change still gets detected.
+ */
+static void drm_test_probe_helper_force_ctx_deadlock(struct kunit *test)
+{
+	struct drm_probe_helper_test_priv *priv = test->priv;
+	struct drm_probe_helper_contender *contender;
+	struct task_struct *task;
+	int count, ret;
+
+	KUNIT_ASSERT_EQ(test, priv->connector.status, connector_status_unknown);
+	KUNIT_ASSERT_FALSE(test, priv->drm->mode_config.delayed_event);
+
+	contender = kunit_kzalloc(test, sizeof(*contender), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, contender);
+
+	contender->drm = priv->drm;
+	drm_modeset_lock_init(&contender->lock);
+	init_completion(&contender->locked);
+	init_completion(&contender->go);
+
+	task = kthread_create(drm_probe_helper_contender_fn, contender,
+			      "drm-probe-contender");
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, task);
+
+	/* Required by kthread_stop_put(), in case the contender exits early */
+	get_task_struct(task);
+	wake_up_process(task);
+
+	/* Make sure the contender context is the older one */
+	wait_for_completion(&contender->locked);
+
+	priv->contender = contender;
+	count = drm_probe_helper_test_probe(priv);
+
+	/*
+	 * The contender must be gone before releasing its resources, which
+	 * also ensures it doesn't run module code past this point.
+	 */
+	ret = kthread_stop_put(task);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	KUNIT_EXPECT_GT(test, count, 0);
+	KUNIT_EXPECT_EQ(test, priv->force_ctx_count, 2);
+	KUNIT_EXPECT_EQ(test, priv->force_ctx_status, connector_status_connected);
+	KUNIT_EXPECT_EQ(test, priv->connector.status, connector_status_connected);
+	KUNIT_EXPECT_TRUE(test, priv->drm->mode_config.delayed_event);
+}
+
+/*
+ * Test that probing a forced connector still calls .force() when no
+ * .force_ctx() is provided.
+ */
+static void drm_test_probe_helper_force(struct kunit *test)
+{
+	struct drm_probe_helper_test_priv *priv = test->priv;
+	int count;
+
+	drm_connector_helper_add(&priv->connector,
+				 &drm_probe_helper_force_helper_funcs);
+
+	count = drm_probe_helper_test_probe(priv);
+	KUNIT_EXPECT_GT(test, count, 0);
+
+	KUNIT_EXPECT_EQ(test, priv->force_count, 1);
+	KUNIT_EXPECT_EQ(test, priv->force_ctx_count, 0);
+	KUNIT_EXPECT_EQ(test, priv->connector.status, connector_status_connected);
+}
+
+static struct kunit_case drm_test_probe_helper_force_tests[] = {
+	KUNIT_CASE(drm_test_probe_helper_force_ctx),
+	KUNIT_CASE(drm_test_probe_helper_force_ctx_off),
+	KUNIT_CASE(drm_test_probe_helper_force_ctx_error),
+	KUNIT_CASE(drm_test_probe_helper_force_ctx_deadlock),
+	KUNIT_CASE(drm_test_probe_helper_force),
+	{ }
+};
+
+static struct kunit_suite drm_test_probe_helper_force_suite = {
+	.name = "drm_probe_helper_force",
+	.init = drm_probe_helper_force_test_init,
+	.test_cases = drm_test_probe_helper_force_tests,
+};
+
+kunit_test_suite(drm_test_probe_helper_force_suite);
+
 MODULE_AUTHOR("Maxime Ripard <maxime@cerno.tech>");
 MODULE_DESCRIPTION("Kunit test for drm_probe_helper functions");
 MODULE_LICENSE("GPL");

-- 
2.56.0

