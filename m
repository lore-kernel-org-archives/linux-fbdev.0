Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.103
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797113472;
	b=rQtmcqWaZe0wVC49TXp/wjt9uneDrC1UTnVoviJqLg38uxeo1UaHciISv/hzyN7F/x+d
	 oSOnFIbHzwqxOovRcgSm4Oz72F9ey99atkH+Ln372IwNjy0E/PhEfMCcp9bfcEURpwqEG
	 psdtMGYfnFwcLbZXOeFT4ty1Nzl+6AmXN0JMh8y7vJJ5usblyMXJHSosnPocxQgdebiLG
	 mK3zlD6LfQdfpIBd0cy9PawdKBjRXnZDMlVRwrxwfERRFbVw6y2Gdb3WWqZP3Yaw1Hetw
	 auqqNc9vYYahlfQwOtbdrncd8HVRf1G5TPY6/M/eK9SCiDomMx3gn/7S8I3kGnn0Cig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797113472;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=PCpFKz4mwt48V/j676uAWgThwYphFcUf6896Z6QyubE=;
	b=J4LSC8foiQe70OK6NuP1n8U65OFK5G0e5H84B26B9eojGaNB3IZo8wWi/6T4obXNWP9g
	 keDH4JeoqB+nBC7zZ0ORftYflYxKtd8EcnqTnTXMamaVHQu/2kLn7ZXsPH7ibZIGONoMK
	 CAsExQH5VEBc1wxcIiwRIcaljsGeQ06ckjSmWufR696ezWMp+YF9Q/lZENkcBtLI6u4EH
	 Kj3OumvLXUoZca8sd9/Z8eZWyhKWGydmnu2Q1w2i4ScJBhwhL8nm7w9+9XE/ssZhb2vyz
	 yQHAWXN93MtNRgds6x+VKRJQhBiilrV2F2NjZfwOD+c9cN3vjf5LF1tXvfMDDjF730g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=vAFuTSJC;
	arc=none smtp.remote-ip=185.70.43.103
Received: from mail-43103.protonmail.ch (mail-43103.protonmail.ch [185.70.43.103])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1DDC606A31D
	for <linux-fbdev@vger.kernel.org>; Sat, 12 Dec 2026 22:11:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1DDC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=vAFuTSJC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797113469; x=1797372669;
	bh=PCpFKz4mwt48V/j676uAWgThwYphFcUf6896Z6QyubE=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=vAFuTSJC8OLsZuMUqIa73IkAPE/y9H+P8BpRaZxvRsM6Jtj3t/ivGI4T0Nf/yxSlX
	 zyiG8XiudEfZWiwUXNbsu03mL2zgXiaOebJWBBSd6mZDlUhntKbxawCBqynK85XOlH
	 p4TqZHO8aRXHiKLehrGyaYtfJAXXZNFwM0WYmoClzgMXibHkNrfTaHxPgkFwDueLbj
	 hoPxjHt7IEK5kgz4k4Xpmx4QUBq5/8v8IPC0+Vqbosk9EfxADeEY3RRxxxak3h4yTm
	 HMpLpQTqPHvRolroBQ91DJpzfG1k6gjcfrjUXPa4Fg+6UwEXOdckuLmsIcddoITeTE
	 dFiRWyH4NDNsg==
Date: Sat, 12 Dec 2026 22:11:03 +0000
To: Daniel Thompson <danielt@kernel.org>, Lee Jones <lee@kernel.org>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Jingoo Han <jingoohan1@gmail.com>, Pavel Machek <pavel@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Helge Deller <deller@gmx.de>, dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-fbdev@vger.kernel.org
Subject: Re: [PATCH v3 0/2] backlight: add ktd3137 support
Message-ID: <UNTB3Q6pvBXvfJUGUQGnQ_6mu1Eb29Y8s1XkgbF1AdTCakgnqjqEqnFZNqujxvtCDfbNfUCwCxrY7ZiBo3QGULydQ6YS9eOTaYO8_DLWAWo=@protonmail.com>
In-Reply-To: <20261117-6768-ktd3137-v3-0-b4fd957e3b00@protonmail.com>
References: <20261117-6768-ktd3137-v3-0-b4fd957e3b00@protonmail.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 4a46581a17abcadf27647dad30d801847038e368
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Tuesday, November 17th, 2026 at 7:41 PM, Roman Vivchar via B4 Relay <dev=
null+rva333.protonmail.com@kernel.org> wrote:

> This patch series adds support for Kinetic KTD3137 backlight IC. It
> supports linear brightness range from 0 to 2047.
>=20
> While the chip supports PWM and MSB modes, they weren't included, since
> MSB mode supports only 8-bit brightness range, and PWM is not enabled on
> this board. I have checked other Xiaomi vendor kernels, and their
> configuration appear to be the same as on my board. I'm not aware if any
> device uses PWM mode with this chip.
>=20
> This series was developed and tested on the Xiaomi Redmi Note 9 board.

Hi Daniel, Lee,

Gentle ping on this series. It has R-b tag for dt-bindings and addressed
comments from v1 and v2.

Thanks,
Roman
