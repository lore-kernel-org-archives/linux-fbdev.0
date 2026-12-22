Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.187.6.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922423;
	b=pwas5xGN0DV/ke1ZAqx9xBbTvQnfPXDNPWt285UEQ4Z1ujCf4Dckbw5GqscVdWaU44LD
	 P5Xa7mR6hmpuHcjKxfdgr/p/+LHSwZ1qHS0rZX0Drexew8jev5uip/bHQU4ox2jzYK8YO
	 xG8+lQSD8XMSxxJIUWl7Bf/HHoBRQ0DohY1NYr91f65VWYEvH9W4gXCK0VAj0X0SPKzow
	 BwTskg144/HhteuSNzDhIGBWhFYaonISxXou1p0G8FSIsBjNZSX1Yol+IPzPHL12f29CN
	 CLe/vhWScRvyb+j6F+bvzvKPi+hsi6Kc7pzGhiJG50h+jJl0hXmqjX8Qvna8b65D0oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922423;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=SV1MCcFaXXpXewe2n6fQpkhovH0iXCkHRiqb2EMXaJ8=;
	b=0a5wH6ohojz5ak41VutVZtehOoUOi5NI7+XhtHwLIVKYLwTiS32EsRwfFQYDbQ7agpqB
	 BRWBwBDnIGZ9aqFNfZOrpp2TZn83uRo1Em4oxYepbJv0VQnYoCeBFttlHpltaHemrlVpW
	 t1dAJNURonKFQ4udv29Q7aUGU/sbC2kfoG30b0JfCjT1WJQjfc8VlVTVbCQzirhwW+/XP
	 D3f9EQWXCeNlVUHT71HTBeO8ZZiOYnrdz9XRhxJ/JZxvOkwu7OcRjMk8fk+PMIBHGo9ka
	 NxGAi36vY04wh8Zm/oiWL8E+bbg/2atIrAjPWyIfjr7cFp9eosw/4/x3dMRvei4gO+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b="Tbb/YCEv";
	arc=none smtp.remote-ip=52.187.6.220
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [52.187.6.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C6D70606A333;
	Tue, 22 Dec 2026 06:53:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6D70606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Tbb/YCEv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=SV1MCcFaXXpXewe2n6fQp
	khovH0iXCkHRiqb2EMXaJ8=; b=Tbb/YCEvnW/zEh0hZ375GHyXHrBMPjH8CVh9j
	7sxZF1S2A/jKSBnRf83oN3Df31wk1+epk7FU7BOcgUPMWu4QhTGvGmMyjKIzL8xh
	84k0UwKzmyKBDbWLmjposHMJ3hImVKE6s15H530FFZjZwIvK1/bdIEElEhpVXD/6
	PxQRig=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app1 (Coremail) with UTF8SMTP id Bg4BCgCHeCBzHiprCiTAAA--.1014S2;
	Tue, 22 Dec 2026 14:53:39 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.66.174])
	by mtasvr (Coremail) with SMTP id _____wBHTV0PHiprhIwdAQ--.15699S13;
	Tue, 22 Dec 2026 14:53:37 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
 Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] backlight: qcom-wled: use disable_irq_nosync() for OVP
 IRQ under wled->lock
Date: Tue, 22 Dec 2026 14:51:56 +0800
Message-ID: <179792231622.288180.7827423530621477032@whu.edu.cn>
In-Reply-To: <179790943910.243262.4702627617872226981@whu.edu.cn>
References: <179790943910.243262.4702627617872226981@whu.edu.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:Bg4BCgCHeCBzHiprCiTAAA--.1014S2
Authentication-Results: app1; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW7uFyrAw48Kr1fWryfJw4Dtwb_yoW8Ww4xpa
	yft34rJ3yrXF109FyUAw4UXryUWw48ArWUAr4kJ3y7X3s8ZFn3WFn7ZanIvFyUJrn3X3sI
	9F98trs5ZF4UAFJanT9S1TB71UUUUjUqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBqb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	1Y6r17M2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6x8ErcxFaVAv8VW8Cw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7CjxVAaw2AFwI0_JF0_Jw1lc2xS
	Y4AK6svPMxAIw28IcxkI7VAKI48JMxAIw28IcVCjz48v1sIEY20_GF4l4I8I3I0E4IkC6x
	0Yz7v_Jr0_Gr1l4IxYO2xFxVAFwI0_Jrv_JF1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s02
	6x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0x
	vE2Ix0cI8IcVAFwI0_Ar0_tr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26F4j6r4UJwCI42IY
	6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr1j6F4UJwCI42IY6I8E87
	Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI43ZEXa7IUerhL5UUUUU==
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQUJCGspRmUg6wABsu

Hi Lee, Daniel, Jingoo, and Helge,

Please ignore and drop this v1 patch; I am withdrawing it after finding
two subtle races introduced by switching to disable_irq_nosync():

1. With disable_irq_nosync(), an in-flight wled_ovp_irq_handler() can
   still be running wled_auto_string_detection() when a disable/re-enable
   cycle (e.g. from wled_short_irq_handler()) schedules wled->ovp_work,
   which runs enable_irq(wled->ovp_irq) 10 ms later without wled->lock
   and can unmask the IRQF_ONESHOT line mid-detection.  (Taking
   wled->lock inside wled_ovp_work() would in turn deadlock against
   cancel_delayed_work_sync(&wled->ovp_work) under wled->lock.)
2. Guarding wled_auto_string_detection() with !wled->disabled_by_short
   && wled->brightness is not sufficient if wled_module_enable(wled,
   true) fails in wled_short_irq_handler() (leaving MOD_EN cleared while
   brightness is non-zero), and wled_ovp_irq_handler() reads
   WLED3_CTRL_REG_FAULT_STATUS outside wled->lock, so an in-flight
   handler can act on stale fault_sts during soft-start.

The underlying AB-BA deadlock in v7.4-rc4 remains real:
wled_update_status() and wled_short_irq_handler() hold wled->lock across
wled_module_enable(wled, false) -> disable_irq(wled->ovp_irq), while
wled_ovp_irq_handler() acquires wled->lock to run
wled_auto_string_detection().

Since reworking the OVP IRQ / ovp_work / short-recovery state machine
safely requires testing on Qualcomm WLED hardware that I do not have, I
am withdrawing the v1 patch and leaving the deadlock report for your
review.  Apologies for the premature v1 patch.

Best regards,
Keqin Zhang

