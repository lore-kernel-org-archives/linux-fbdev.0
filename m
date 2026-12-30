Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=78.46.175.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798596502;
	b=J0ODdOk3s8y1AglWBxvEBTwypDbf0bYZzonT24cd+3VliUPYD7r/vYTHLQg06Ni9u3N8
	 DZhIqCzCJDAcTuizE9qZ364jrjhSBKZqQCebg0RaMRkFwLLBG3v+dJKBtdH3KsRH7i0Co
	 Kw4DFlhksBdT/xwx9f+K6qvk0Z5+IodAvqQ6X/eVsZiQtsR63vZ7UKqCIgYBiu6gUhPAF
	 fF+zSPlSfjmpWF7TxSYROxF1webeGPo3Cv626/Ul4XCFCwbgoyXxYJ6eJRD3+PMMnmrjo
	 jc0msJgUwDGIcNa+jWSpko9lm/D3FBsI1MUImr4NVmQ9ZYjE4hMXzhC3eoPM3BLXgrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798596502;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=Aql6PXONPe9Em04To5tAy3dfhR7rqrlfuY++36EXJDQ=;
	b=qE7mfIFHN7M/P3Vfz197DubjUO0P/wFNCuLMYFcGRi8LXevwpHKYl3G0HxojLRr4S6TS
	 eNDb6alcjkBeGlfhvBJwXCmA2BF+GAVUY00jss4eKHTNgQnx1B0tGh4s1RiAIY8s7Iv0m
	 Y+9pburTzc0GE3iebqQ4sWBP0NCEDMYgTvwA6oEp01ro8ruQYWvofl2N5qHBvUKFs50wG
	 OgKVTIkfWtdheDYsZwHc5TCw7sj5KtEUsVZNfbcwLL6eaP94RXeQxss+RLGD8hh4PC5xF
	 eE+W3tZZRajcNM8rrODsuvtfQ3OT8w1Fc2E1aEZcu+xlUSIa3vKE2o8bZVoI07DOk1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lucidmail.xyz;
	spf=pass smtp.mailfrom=lucidmail.xyz;
	dkim=pass header.d=lucidmail.xyz header.i=@lucidmail.xyz header.a=rsa-sha256 header.s=dkim header.b=ryYel6bS;
	arc=none smtp.remote-ip=78.46.175.68
Received: from mail.lucidmail.xyz (mail.lucidmail.xyz [78.46.175.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DFC8606A31F;
	Wed, 30 Dec 2026 02:08:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DFC8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=lucidmail.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lucidmail.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lucidmail.xyz header.i=@lucidmail.xyz header.a=rsa-sha256 header.s=dkim header.b=ryYel6bS
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id CC5971780A7;
	Wed, 30 Dec 2026 03:08:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lucidmail.xyz;
	s=dkim; t=1798596498; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=Aql6PXONPe9Em04To5tAy3dfhR7rqrlfuY++36EXJDQ=;
	b=ryYel6bSLfZjgHZ9XnhM+CognnzTEkvQS4V/lXcPAUeszOola5KlJ2J2eTBDV6zFFnHrWY
	S1r796cjkJgTLMn8L0XCmHWgksS/eGE7QHum95PShDx599n1sc778MERrVjL2kKtDxsKTm
	6lGUbvcqP/cqcoX0F8+ehnS0AJbHG6QNdictSXUPMGw86CDHLnYy3lZ8LiflqN6QnTDpXU
	E7e8INjazef9TyIHisqBLV3bIPKqG0ZFt4htplETyeY4WaV6+YVJuTqMsC6yvBIOnwz+H5
	Mrr2r7lE+zba+h38DOvZjLNFaz+tb4LV1ZLJTQy+fIn+qEUl6l2Y4NVrLVgujQ==
From: Leonard Widler <leow149@lucidmail.xyz>
To: Helge Deller <deller@gmx.de>,
	Thomas Zimmermann <tzimmermann@suse.de>
Cc: sashiko-bot@kernel.org,
	Yao Yiqi <yyaqia@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-fbdev@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] fbcon: Keep the cursor blinking when the console lock is busy
Date: Wed, 30 Dec 2026 03:08:17 +0100
Message-ID: <20261230020817.2113068-1-leow149@lucidmail.xyz>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <sashiko-outbox-292247@kernel.org>
References: <20261230015453.2106011-1-leow149@lucidmail.xyz> <sashiko-outbox-292247@kernel.org>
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
X-Last-TLS-Session-Version: TLSv1.3

On Wed, 30 Dec 2026, sashiko-bot@kernel.org wrote:
> Can this unlocked queue_delayed_work() race with fbcon_del_cursor_work()
> and leave par->cursor_work pending after blinking is stopped?

The race is there, but it doesn't bring the blinking back.
fbcon_del_cursor_work() has already cleared cursor_blink_on, so the extra
run sees that and stops. Until then, cursor_blink still reads as 1 in
sysfs, normally for 200 ms.

> Is this plain read of par->cur_blink_jiffies a data race?

The unlocked read of cur_blink_jiffies can at worst use the old interval
for one blink.

I can send a v2 with READ_ONCE()/WRITE_ONCE() and a check of
cursor_blink_on before queueing, if you prefer that.

Leonard
