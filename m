Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798798319;
	b=klW5N0Jbcl+OoJ+/lFIyBO+UBCsfEYWEA+yK/NKePXd0eqRF7Paa2CyJ4rzUAmdxucq5
	 25ultuW3FpzAHhm/RtaEz5wbZGUUB3GJ3egFoEyDn51FWMT+J8U0hlrc4G3pLm7vjyC6g
	 GU18Kpt1RQ+sEBpflGZ74Lpuc7dO6Kop7aRshw9KJwo0ki0fliDhTuiqAm9UMDJkrTgJW
	 PvLAitgIrDqubxtRhArF7WFt33VZzZqS184Z+6cKz+I+qcsM4nz/dWehZSsEkMNKFQooc
	 rIj3HxvnfL8ahgX/kkauLPqT2V6LnqADjhDVDcDg7XP9cMGKJa2+33EVUYvwHnVL7LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798798319;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=j1V8fXCCmNDN5cKscsQct+T4V7tFf/n/dUzOYeKIkBk=;
	b=sbg8Oxr3RY4sAvgdYjIRp/7m7VVqXap2IIgkQWya4jeBmlhBhbt+ieIBK/a244QgbbE7
	 6+5I7/pvwKJGLGUwjlJM07Pucsh18QeQ4n0+MhzpKcjDhiECnYgb7exfSFM5Atxw08uz3
	 cU9G8veThOWTFO3AkLcO7o6gY/TPcCYAaRcy0iKmsvT0LP+1mBqc0BicXd00N/Alzxuxs
	 9qEqgBYHUtGC7BTZ0IIz2dHqcqbD5r7CuUP2KAW+ldD2IjXmRRxRkz0yPIJHLJCGPtVlY
	 zsWBYjQ64aJD3W1rwKt7zHhnOfp8z54/++N9s8fFl3l+2Ok3ZhYD4dAtLh8LwGYubJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=pACiNJ8e;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DEE08606A683;
	Fri,  1 Jan 2027 10:11:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEE08606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=pACiNJ8e
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=j1V8fXCCmNDN5cKscsQct+T4V7tFf/n/dU
	zOYeKIkBk=; b=pACiNJ8ezdWBVT+PJN/zZTRbkWimmkBKygYj761SgUdASOv1Hb
	FUlo7WQDL8WSQeQSc7tuSbHZwH+QPP7Qtf+i8R7a4wXwtWJ1NKGDZxY4QEUvGyvC
	EefWi6VyZGhcafRe7N+LHwuPIR4rGAq0/FJ2bBo8n+poBI3azejqcvKkY=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.188.54])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgBH0ETaezdrYIu5AQ--.522S2;
	Fri, 01 Jan 2027 18:11:38 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: lukapanio@gmail.com
Cc: lee@kernel.org,
	danielt@kernel.org,
	jingoohan1@gmail.com,
	pavel@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	deller@gmx.de,
	griffin@kroah.com,
	junjie.cao@linux.dev,
	mitltlatltl@gmail.com,
	andreas@kemnade.info,
	dri-devel@lists.freedesktop.org,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-fbdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/6] backlight: aw99706: Enable the chip before reading its ID
Date: Fri,  1 Jan 2027 18:11:11 +0800
Message-ID: <20270101101134.2728054-1-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205005118.884885-4-lukapanio@gmail.com>
References: <20261205005118.884885-1-lukapanio@gmail.com> <20261205005118.884885-4-lukapanio@gmail.com>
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
X-CM-TRANSID:3pYKCgBH0ETaezdrYIu5AQ--.522S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYL7k0a2IF6F4UM7kC6x804xWl14x267AK
	xVW5JVWrJwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGw
	A2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r4j
	6ryUM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2z280aVAFwI0_Gc
	CE3s1l84ACjcxK6I8E87Iv6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxI
	r21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87
	Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lFIxGxcIE
	c7CjxVA2Y2ka0xkIwI1lc2xSY4AK67AK6r4DMxAIw28IcxkI7VAKI48JMxAqzxv26xkF7I
	0En4kS14v26r4a6rW5MxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_
	Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVW8ZVWrXwCIc40Y0x0EwI
	xGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWx
	JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcV
	C2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU87Ef5UUUUU==
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiARESB2s1lCiQ9gApso

> +	ret = aw99706_chip_id_read(aw);
> +	if (ret != AW99706_ID) {

The old code also reports a failed read as an unknown chip ID.
In a host test with regmap_read() stubbed, probe returned -ENODEV
both for -EIO and for a successful read of 0x00.

Since you're moving this check and adding err_power_off, could
you handle ret < 0 first and jump there with ret unchanged?
That would preserve the I2C error and still deassert HWEN.

Assisted-by: pi coding agent (LLM) for analysis, host testing and drafting

