Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798539826;
	b=HTyMTnOP28BBw3GDOUmBBoqjVfOxXjEUPPu4CD6p/U42Xg6244Nng7usXJQODnFrTfgB
	 8s0v9DPKrjQxfr33tC5MFxkHEr5qm8wlk/BagwQv3yKDXyQGeK2zWYAJxgEOSArkw+odQ
	 chDd/rYQEcG5wY6D2785sP+NCLQiNsphvVc0S8Vgn+1CWDmTf/yXevnHnEWkEbE34NMYL
	 IJo6pFsnCR0V+NtDmipJIsoA9VtxXfMgyYq946/xMJ5cGIhYSBVp8ywiSBfMk7p6W/dfe
	 9YjFynJAfb9nMfJs8CumrcvHDMbGfkuXNsqdpP6NW0ZLj362tX48GNl7DIzlaKApIOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798539826;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=SXkoS2AUjPrHW36yVa0Gf1iVXb6+vIVRnjaf26Pct3E=;
	b=red2Yh39Cdv67FFKd/DbA19WHVDTxTzHkWVRnqtEJMXElZrNNhOmcj6JS8asOOMMy3Ge
	 1icH58QDr8JgYnFuY8ylPt9MboWgLhMsagIejsl0JnW07SViagl5TVO/LMkFN0PP/P/+u
	 VKYPnYL5c461kFF5Zg7K3XLzOK5vyLYU+jVnIXIA8gD2Hi4eNnuLv4N90Gih5QZeGVnYS
	 CDCJrkEd+/b7tjrDqK1bZuJwaHrSb06yeO7Cx7DAqXyQ1Vydw8Fv5dhfo3zRxv8nAdaBi
	 QCWK5u2rkWvNpSGpPvtyvw9w6eVUq2IVIz4rdG6g2LyF6FigQ3AptwmDvBvvfnU4aTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nPYOs+1r;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3049606A31F
	for <linux-fbdev@vger.kernel.org>; Tue, 29 Dec 2026 10:23:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3049606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nPYOs+1r
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798539826; x=1830075826;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=SXkoS2AUjPrHW36yVa0Gf1iVXb6+vIVRnjaf26Pct3E=;
  b=nPYOs+1rChDip0/daP5c4chu1Z2Dai5Y7RQXH13q4S5KCZ7XNJbf8zoW
   nRHvWpt42oogV9P7GOBQ568y6OkjKpY6aXSkDP/dbi8xE9EQGw/Saw1g1
   RkO0cfz2GjxIFTWn2718uTSJ6q4gvclFAPCPcV5bEXHUdmUbHGZNoe5HS
   kB9+RjIpob7udKVkr7oS7YQpKd9nAkUgUGoekYWQZpH+I96wxUKiQ/lyT
   pfTBsk7yRFsPjkrBLB4YDDMQ8VcZD65Brtw1GFcdkYwWWXMDRuKNA6Kqg
   /8rdG5u+H/xkMRgSqbVsaNpM6VpsB2+u+8UWui7VzMeTG1iauU/uau/7/
   A==;
X-CSE-ConnectionGUID: LLWHoJmwRrKRZaaEG5iaOg==
X-CSE-MsgGUID: jx5ya85YQTy4IK8dR+NiiQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7430790"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7430790"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 02:23:46 -0800
X-CSE-ConnectionGUID: UuuclP2UTRuk62o2X2h+ig==
X-CSE-MsgGUID: CdK9Z565SsC5kwyUuhrLQQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="17092596"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.230])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 02:23:43 -0800
Date: Tue, 29 Dec 2026 12:23:41 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Nikita Rusakov <nrusakov079@gmail.com>
Cc: Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: fbtft: drop unused argument from
 FBTFT_SPI_DRIVER()
Message-ID: <azOKLU4mbMNXglNx@ashevche-desk.local>
References: <d2356544-c1b9-43ba-8d0f-8fd0304ffe40@gmail.com>
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d2356544-c1b9-43ba-8d0f-8fd0304ffe40@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 27, 2026 at 07:02:06PM +0500, Nikita Rusakov wrote:
> The _compatible argument of the FBTFT_SPI_DRIVER() macro is never
> referenced in its body, because the OF device ID table is defined
> separately by FBTFT_DT_TABLE() in both callers.
> 
> Remove the unused parameter from the macro definition and its two
> call sites (FBTFT_REGISTER_DRIVER() and FBTFT_REGISTER_SPI_DRIVER())
> to simplify the interface and resolve the checkpatch.pl warning about
> an unused macro argument.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>

-- 
With Best Regards,
Andy Shevchenko


