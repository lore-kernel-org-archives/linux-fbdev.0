Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798823619;
	b=Y77XoHKmEne+HiXJWL//2dRWZV3WiavJ1hbobr49GgjoXfN4nn2R4GglIOvVh8mOp6DO
	 MQpyZ9SjoxtDn6UdT9tahil4fwy/ztjH4w/dArvVn/4akjSz6QhQ1A+0lJ1ZPiMJXHnpS
	 /6ZGC7uKqHd9WOvA+5IuIiDHLH13Ke6dCftNeKaBUmMauq/UYDMfLj3GXpqavmPEfh5dK
	 GjxszWIgvbkaAeUQTSdYipG/wXRZLyTOhrBKcU51q0s2rZ03RrEpB+jxA+BNIYgZBWvku
	 dekvmWnCEBtHQq0A+d2dy48dj57uy/KcjI0Ym0Nvj2MjsQ0ng7AqMWYUAjNoa8eegNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798823619;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:From:To:Cc:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=0bb5NWGmvIYhC0qMmyIuFfHFlT5KSzaDl55KRKSXN1U=;
	b=lP/qu/+nEmBfX9WX5GFgj2kHhEokkr3YfGoCvylX9dCExWflUW6w8uoTJH/E94IuKWHJ
	 duwKNGkGtoFpg00dADdUNCnGV5fPO32oL5dq7czrkLz+9C3AVpaUHL3PsysifHwn5CNGi
	 U+ZUSqVOmMIdEry3e4CSFJ4OKQoc6ENpMXFFNw0zltXxYCTXx/3uYkiQWEM+JN4tDETQS
	 qVQ4TycIV6Vz3UiLbxt/rWEQGD9eKVRoZ+hx1ONjN/TGAnlfLcEB71LpZ3X0IIEprd0jS
	 q44FeXyLebSCGbiThTQxW8ZzpCDofs2ggdcBAKkPkyPqKqAgePVS1tVCmN6p8p1v/mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sKudZ122;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7057C606A685
	for <linux-fbdev@vger.kernel.org>; Fri,  1 Jan 2027 17:13:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7057C606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sKudZ122
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-94caa6bc4d1so1188568885a.1
        for <linux-fbdev@vger.kernel.org>; Fri, 01 Jan 2027 09:13:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798823618; x=1799428418; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:subject:date:cc
         :to:from:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0bb5NWGmvIYhC0qMmyIuFfHFlT5KSzaDl55KRKSXN1U=;
        b=sKudZ122bFkxybz4fFiY1W/glfs3UVOkumUvGdUCjC9WGGTPPbnv9DfFs0VtNTDOhF
         GR124pf+6i1q124Yxw2SEiL8Qi9frAiAf/4WjTQRuKqywIwm09jtkHPy4szfgSaWInOm
         Dsjd2jsaOVLJRrS7f67gj8Q11mhUHb9w9vm5OFskaGeABXSjp0qM8xZsjKkXSUM8nUPm
         1y9UG9lbfuJ2ako6btVhVpschzWq1aRQ8F/wQkTNyi+hVKeLnWFvOK0lbcOs0CVwbH4D
         0QQgMAT7Q6nkmt8YTDnfkQkx08M+6fHuuGWmsHQ0k3NfadXzYi4IbIxxzpwQPpDQ2zIz
         FOKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798823618; x=1799428418;
        h=content-transfer-encoding:content-type:mime-version:subject:date:cc
         :to:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0bb5NWGmvIYhC0qMmyIuFfHFlT5KSzaDl55KRKSXN1U=;
        b=o6BL9weaQ1mCQZIzrdraF3mRKdl+bZRbJnhx7qQj/K4jid18v3olB/IsvAy+979sb0
         4OsigF+euy2RrdL29D/ZuCaSo19keAjTFIDJw3XEKF1w7jY45lcmvEeGN7RJfjGEAXoh
         VuCwFCmecpYM3RLkBHi7Sp8cBtzB6YziozIYnTawoqskAz9nc28ceCQGTS6RkfwYdNgM
         2WplXMfoWGF3HB3cmZrdBBkC+VXV0+ei0MKw++pw+hANAZhpWfilr5vagl7hmL4WwXA6
         Bp1tcZREdtZwhNaC6/DemenEdSI4kGrOJrhxl+i/z7hGjZkzPqk7p6ThCXdAiep3hE8l
         NBTg==
X-Forwarded-Encrypted: i=1; AL+hErEHHecKlf8ksHMzqmdSgRhuOPxUUuUS0TdNY7uXVUUm5mqRwx5QNXpRgLSy+uu7sk5wiJZHSWr4P5/dQQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFd8unnd8W2taV3v7Pp0N/Jqm5riie/+ZVK2a5d0NGPdDQP0ykV
	CK8ZDkjR1i0pk5ahA7yyRm/ohMCx6J0U4TKm98NeSzjnpr0jIwhwLXJwP5RplKMF+IA=
X-Gm-Gg: AZFdTZesoffwgOqXhGGNx19abpwh6IZPYSXM24zPmIPo01lql60Mv5iHl2igSRracum
	qVS9JF3tXKoria+LzFCU4vcbhYhhI5sJuUNHQAU1K4Ki2WM7ukhw/QJ8MRYq+ghXfLoy7CpORjt
	65p/e8ZYLvI1lC+Bp7s2ABYx4txHgYfMT69uzZbuzctEIf0S8t0yMzDwnfiNk01QBVjakqiNZT9
	CAFuONgaf4LN77lUXDP5gpKtHM11VSrZm4jusX3Zxl00MsBunYF8XYU+4LDInv+h48VEOYIxjeK
	D9JGVztLtLcZ4juSFb3XptbZKAjjDjQ3UyxCBvNnyScJXeDO3+fNHoHMZWtuGNTLcOVg4NDiXyT
	AriMf2ZWkWhvwAA7mdELkkGOQz6N2xkG1p1eLc5go1haU2vy8kIirQJV/Gu17/fD7uJ3VO+wm5T
	h2AJkNVHmdsJpCyDgxkTfWd9+JE5vkpFWJJVCBmM85+vhTCGQGLe5bMeNOUoY9lyiwr+hWA8pS+
	lkCNIRUx3zV3eK8SSBRSlgFvrB33uVU4nQ1mtv9somjraA+vfUv1AN3kcHzieJDrdRPLQr6UWxh
	DjkwWyzLGWEmjS9kjC69teBV+suEpPVgdnWLg9XHSfIUwSJPJjDcewbL38EUWqQxtveASk9bl6R
	9Pw==
X-Received: by 2002:a05:620a:4412:b0:954:517a:57d3 with SMTP id af79cd13be357-9562b5549c2mr6007732985a.15.1798823618317;
        Fri, 01 Jan 2027 09:13:38 -0800 (PST)
Received: from localhost ([2607:fea8:101f:bc00:53d5:10f7:36c5:3f3])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9659dc0e2d7sm1066851885a.42.2027.01.01.09.13.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:13:37 -0800 (PST)
Message-ID: <af62689f06ab32d1b21c8b429a7ef6e9.leonardobrs285@gmail.com>
From: Leonardo Brstilo <leonardobrs285@gmail.com>
To: lee@kernel.org, danielt@kernel.org, jingoohan1@gmail.com, pavel@kernel.org, griffin@kroah.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, deller@gmx.de
Cc: dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, linux-fbdev@vger.kernel.org, andersson@kernel.org, quic_kgunda@quicinc.com
Date: Fri, 1 Jan 2027 17:10:02 +0000
Subject: [PATCH v2 0/2] leds: qcom-wled: add support for PM7325B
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
Content-Transfer-Encoding: 8bit

v2 of "leds: qcom-wled: add support for PM7325B" (first posted 2026-12-27,
v1: https://lore.kernel.org/linux-leds/c8633a6e18596f5bfa1f2e83e42a4539.leonardobrs285@gmail.com/)

Changes since v1:
- Split the DT binding change into its own patch (dt-bindings: prefix)
  ahead of the driver patch, per Documentation/devicetree/bindings/
  submitting-patches.rst.
- Rebased on latest mainline (4282ca8931bb).
- Ran scripts/checkpatch.pl and scripts/checkpatch.pl --strict on both
  patches: 0 errors, 0 warnings, 0 checks.
- Recipients regenerated with scripts/get_maintainer.pl on current
  mainline; devicetree list and DT binding maintainers added.
- Patch 1 explains in the commit message why qcom,pm7325b-wled is not
  a fallback of qcom,pm8150l-wled (different peripheral offsets and
  interrupt; the pm8150l compatible could not match and operate the
  block correctly).

The PM7325B/PM8350B PMIC (Motorola Edge 2021, "berlna") integrates a
WLED backlight controller sharing the PM8150L WLED5 programming
interface. Patch 1 documents the qcom,pm7325b-wled compatible, patch 2
binds it in the driver. Tested on Motorola Edge 2021 with a downstream
v7.2.9-based kernel carrying the same driver change.

Leonardo Brstilo (2):
  dt-bindings: backlight: qcom-wled: add qcom,pm7325b-wled compatible
  leds: qcom-wled: add support for PM7325B

 Documentation/devicetree/bindings/leds/backlight/qcom-wled.yaml | 2 ++
 drivers/video/backlight/qcom-wled.c                             | 1 +
 2 files changed, 3 insertions(+)

-- 
2.47.3

