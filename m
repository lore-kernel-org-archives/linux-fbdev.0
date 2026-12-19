Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678785;
	b=tU9Lop0DZrdqaKOpLdGm5FonxtcQ/XYWLFkuuP91Pw+RXskUC1VP5wwur+cCnkTfwDD7
	 vdH1w6YpmIKmyMB7KIR0qMTE00u/c91IXohE7HObVWtyEdmM3mM96iJuwsoHOaFJkEp+D
	 B4JJVgA0NUqHQbRQEQqEC4Ew0mJdQp7Y5aLhRT4F6MFFD8oxxKEnqefKwBTSmEUgcOuhu
	 fcMc2rMc9wpeD71FbhlWd06dI2pJWS8YFEhtxvUkf+0FYwNeNyzcb+5bSjeT9VFrFQOog
	 jnHh9wzHNwRp7evDl+Z23lK/q6/Fn5ViAng8YiKvyrwicaZwT2MK+TIuZCDc/rM8iAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678785;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jrpghuRHpLFGAEjuRWRV5fkCEbsFrefWlgjOLUHhWd0=;
	b=yWOVW3amRRasr8J1CSrQ6YEE0VuVAQV6PjbikPHgLXYY/Y76sDsefYO+Yo0oONbGdSEj
	 K+KaSFSvDlshnplXomW09mQtBKXWmLgWAXoledKXMUiJ1fDwswP0zjnMoItyR5TIVe6NM
	 ftkRk/we+MHCYz9SDoMAZStLt+e7e6cBuHcWI7fEctQZbxXloGknszWNO2VDQYDDKfMZ8
	 vibi1bhG4S9EiH7HymoxnxhKSx3b09VxVE3KqSUdpfr74ruWR/H7Sune58HYE8UXTXBN1
	 HY/lz3MRuamlhAQ4V/5mR/FO8T4NLC6Rw4SRj76CqFwfaKJ/r54VakC3gjAyZk3AFdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CssqdbBH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P0VDvagL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7145606A334
	for <linux-fbdev@vger.kernel.org>; Sat, 19 Dec 2026 11:13:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7145606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CssqdbBH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P0VDvagL
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uGAb428970
	for <linux-fbdev@vger.kernel.org>; Sat, 19 Dec 2026 11:13:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=jrpghuRHpLFGAEjuRWRV5f
	kCEbsFrefWlgjOLUHhWd0=; b=CssqdbBHS3wptOd33XgpQ2yHsLFbZXD0XP2FR9
	sNYjEIrBSUjtouZ23jBqYDa4cvD/oBbRDtPGIN+s71DQ0f4sVKqUbrxgIvVkSqy1
	ISjbi3eQF05WLxnuAtADkWkQgKChU44avUneqWL/Bmh5GAGRx0WXiGYn0kCPVZld
	oTSuLSlOS7giu6EyNSS9EzZD9hT4SajQzf9tsmgiREXpgYlQQ5fnRg/9Bh9GFfyw
	YUrDF5dEzMyrivzlX3PtyuObsuGqol7VWKZd6FblXEM4+d2DWYfxg21XCDO9xeKW
	cPTGySvCsaqgnzhBvi8ckCHvUzBWtjzMCtnb/u54oGVjgatg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngvrry34-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-fbdev@vger.kernel.org>; Sat, 19 Dec 2026 11:13:03 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b075c37beso728361085a.1
        for <linux-fbdev@vger.kernel.org>; Sat, 19 Dec 2026 03:13:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797678783; x=1798283583; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jrpghuRHpLFGAEjuRWRV5fkCEbsFrefWlgjOLUHhWd0=;
        b=P0VDvagLt78ghBgE0Pn2Xb9XXcQ0PFXlOx8li+zoLxosbg4YEasA1hXqUOhNl3pLML
         O0llde3DHf8yoj8YHednZ4y7ZUFw5BYOjp80jAY1IDg2AIw3eNuAmSDiioIVEmWYbR4+
         iMyxyfcIHwPYIRgSg9GnMPUy+jm7L59XyNUYjYbsYimflA//MyGRU91oEAfZ88LkAM7W
         VzU3pfKsG9VG3vbSUMt0BWCVgqfm8zj3TDdCOE0nC8OKKQCl2wYcOiML1m0cRJqX8RUN
         zpQZYqq+kZbygu8RdPWgCzX1UxN6s2v4ventCoRAr3FIlLip4WyuLWfCj18nHpapF94n
         nymQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797678783; x=1798283583;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jrpghuRHpLFGAEjuRWRV5fkCEbsFrefWlgjOLUHhWd0=;
        b=eyuZoHk/qwDOxG9ak76l83IvEkTzXm7qQ0AZ5b/ARvmkUqqXQdXxd8uJdmL7UY+VyB
         qZDh8BKpzBQ0vqU1mvzf4mgwMBae7CZ5zofMSJuZ4ppftQ6Dzg0YFhRbeEBb/zI5oPXJ
         yv8NBWX/d2wiUqI7G5yNuQx6yBBscy6kvZKCjkDafBJaAtnciKTxZIPdnam8G5KbvTF2
         qc8gnegcQNzwBqzQ6bdlyHisOLfuP796NgDmocjm+66PbzJDQsH5Sc5X7X0cFxowBvMR
         p6pNALBOxXFJcfRiPyIpJ6TgmXSYECBJgLqdy9nKBmob41tMm1MY00K0jP6uNC7DMYRX
         ly6g==
X-Forwarded-Encrypted: i=1; AL+hErEDRdqg3ucccFF1JaEeu3snsiRgDlURFwjMecIqxKH3MjkWw6nvJZp14cDEdPQgGoJhPdPJkDB883WkOA==@vger.kernel.org
X-Gm-Message-State: AB4q+uE7wvI9sF4mIqn8qNaQez34yVWiQnpmizwmhLrOgQy/6zchkxNZ
	ZxQNkVwoeoVyd2BLWMIr7r7ylT4vVe7sEiyoVhsGErHW69OqwV1knRihWDU9F2asewMXX6A5wNj
	CcNrx7oP115Z9/6sKn6hZrNW1YHPOqtynWt+gf1cp7OkzdIPlFfQQyzc08TEE3FEJjw==
X-Gm-Gg: AZFdTZfedOQIj7EEAgKThNiwfCn7wZVrAhYtOsRvM1f1FaZEZlw4xVwBtE9LSrX4Gy7
	z0Ee/IPdxt2uLx32gLsqMfyzXDIuJbMQIzZZB2U1LRkYLeaFyxrDhZsYnUzvxAXLwJYM6/y+fcY
	Iux79t5W1raHDYtu8BcUv3RTCSBw4SPXR+T5CW6XpSLJvyxL++QRGAkOik/iBT1N87BacoCAJ4Y
	o55yOjkjJgQsMLh0Zucshd8mbHb+MG/Y5OQKUcMT2k679f3ldWF1RivFtG0MyTvS55eImecXDNP
	QK6P6KKbP5S9tlDutceiqLNUdVWveLJ3TJN5iuWzajWzrsiKPMGDFv+6No/IZv9F5Pjc4/JsqHN
	y093dBZvK0qe5uOdvLMo3ZzFb2/D0+QIjyRMFuSVROYUKZADr8otP2wgtq87EwW24l2KtMf7Gq5
	80XXmTKJU8DY3bTj+g43x5lHhWgFl7aWcTofEJE7KGrk8YuR6mg9Ps7/q7YcvR91C4Q57J1nII
X-Received: by 2002:a05:620a:4552:b0:94b:5af:31ff with SMTP id af79cd13be357-951d99b0babmr233062285a.10.1797678782970;
        Sat, 19 Dec 2026 03:13:02 -0800 (PST)
X-Received: by 2002:a05:620a:4552:b0:94b:5af:31ff with SMTP id af79cd13be357-951d99b0babmr233058885a.10.1797678782432;
        Sat, 19 Dec 2026 03:13:02 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27d11bsm4625791fa.20.2026.12.19.03.13.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:13:01 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v4 0/6] arm64: qcom: enable display card support on SM8150
 HDK
Date: Sat, 19 Dec 2026 13:12:56 +0200
Message-Id: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIALhmJmsC/3XPTW7DIBAF4KtYrEvE8GfIKveousB4aKjiOAHbS
 hT57sFOpHbhbpCeNHzz5kEypoiZ7KsHSTjFHPtzCfKjIv7ozt9IY1sy4YxrYCBp7gwoRtuYLyd
 3p96llqIUiKphxmsg5eclYYi3Vf38euU8Nj/oh4V6TyS8jmXd8BojjctIfd91cdhXtTa2gM7Ug
 DYoo31goIOsFZg6CCcgaKmaliz6MeahT/f1hAlW7N1WbbadgDKqPEjLjcfA7aHPeXcd3WlZvyv
 Pyk78L2W3KV6o0o4ppg0Gr/6hxC/Fod6mRKHA+nImBO4CblDzPD8B89tIC7EBAAA=
X-Change-ID: 20261014-sm8150-display-card-e43ee5b08c61
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        Kiran Gunda <quic_kgunda@quicinc.com>,
        Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3201;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=+f2cymKOvt446m7tAqlX/gp3Zv0zeOfkNhJnVcl4PrY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJma5A24QBQsCxfLJTtaOlAO38X52A7GO305mz
 wBKFUAiGEWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZmuQAKCRCLPIo+Aiko
 1XYQB/wPkRjEEaF31E+SF1GjM1ii26isRwxol9W59MboME0Ht8V0X4+FNsv+EKpgYOl3jTqU1Jk
 7Xzxy/GnBLFFYnlHBz/LIH7sCXk7b3XfdJXh/Qz0cAGPyaBunLvAmcHX42i0BhCUps8biKVU3x9
 BfxEHY3/la5Gnj9uBFxIFnCkTSE1rNL2/HfHLTZ3I/gEKS37TtVb8GGHaSl7TWi6o4vdhxhqn6P
 XLTSak+9cq1cQZFes8mAjMsuBEM5ve/baALXvLOfhgmdNSSgJtphVyPmQilejC+muz1fcuCMDyn
 Y53LOf0caFCXWnZkeiEkUoCVaLcnMCt6RVTo7wG4ZbW11Fub
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfXybnsnm4jdoZr
 2FLVMGVAdmKcLFzhtEcNbIB/YXmU0lGdYXGY/E1/cUvCbO3fLQevF+Euw2K7q8Cwlqn23lWZhQc
 cZ3b5HQf0peffi+6x3knYw9GXyG7aHGoyqUfe7iKsVSfXxTfiufpi5cmotaYGPQ/9cIk9tYx1YA
 6ZUNHXknYxUQug0CvRWFsXojeLGb69W6HzbRPWqAv5oyGbrYbGHC3S6lbk1wFHVMvXQjQbWRJli
 SO3McZLdhXf9vs1EI3JPP+bBIJVaJEs/wxNp3rsjMytBZtTTyOKZBWDeT2lxCdyh6CvqXuYOVmF
 1EMB57tcm8ELQX7YHISjjEGKDkdaMvfiCClE+aTm+jVbQRNZB8Allxqd5CsweNp0b4ZUWgVSYAu
 DFDHII2S7OKWRo7RT2i0DyrIE0YzwIkHgYE8e0nR45i8v0daik4sd2aAU++/6avP5PvLlNbgWu0
 vUokfAo0VX9B9lKTcag==
X-Proofpoint-GUID: RwfqiVajlhaOl1uvAx5aGFmI6yKC-wbA
X-Proofpoint-ORIG-GUID: RwfqiVajlhaOl1uvAx5aGFmI6yKC-wbA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfXyN+c+jXI56u4
 uXb3oA+dbZ0v2qSiiiMXMT3e9VIcouNL90NLpuPUyxTWmL+0rbO+DUvUcRnPvvU6IHuf7mVvdx8
 Q5h0XfQ2ek6N7eQdP6Vx9r7gVXzjKSE=
X-Authority-Analysis: v=2.4 cv=FM2OVOos c=1 sm=1 tr=0 ts=6b2666bf cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=bhf0sn73Kcn6o7N_j20A:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0 spamscore=0
 impostorscore=0 phishscore=0 malwarescore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044

The Qualcomm SM8150 HDK can be equipped with an optional display card
having the same panel as the display card for SDM845 HDK, supported by
the NT36850 driver now in linux-next. Enable display card support on
this HDK.

The patches go through different trees:
- the WLED fix through the backlight tree;
- the MFD binding references the LCDB schema applied to the regulator
  tree (487f55870c60 in linux-next). It can either go through the
  regulator tree with the MFD maintainer's ack, or through the MFD tree
  once the LCDB binding is in v7.5-rc1;
- the DTS patches through the Qualcomm tree, the PM8150L one after the
  LCDB binding has landed. The FSA4480 address fix is independent.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v4:
- WLED: read the brightness before the WLED5 setup, dropped Konrad's
  Reviewed-by as the patch changed (Sashiko)
- Dropped the LCDB short-circuit fix from the series, it is posted
  separately (Mark)
- Link to v3: https://patch.msgid.link/20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com

Changes in v3:
- Rebased on next-20261216, dropped LCDB binding and driver patches,
  applied to the regulator tree.
- Fixed WLED5 string detection leaving the module lit at probe (Sashiko)
- Dropped stale review tags from the WLED patch (Konrad)
- Added fix for the LCDB short-circuit restart window and count
  (Konrad, Sashiko)
- Described the merge path of the MFD binding and DTS (Krzysztof)
- Link to v2: https://patch.msgid.link/20261019-sm8150-display-card-v2-0-86c05068efc5@oss.qualcomm.com

Changes in v2:
- Dropped WLED patch, duplicating one of the applied patches (Konrad)
- Rework the WLED auto-calibration patch, also dropping the reviews.
- Tighten voltages in LCDB example (Konrad) and in the DTSO.
- Renamed the node to regulator@ (Krzysztof)
- In LCDB driver, fixed handling of pull-down on disable, fixed caching
  of the state, added REGULATOR_EVENT_FAIL and fixesd short-circuit
  recovery (Sashiko)
- Link to v1: https://patch.msgid.link/20261015-sm8150-display-card-v1-0-5c14928cef29@oss.qualcomm.com

---
Dmitry Baryshkov (6):
      backlight: qcom-wled: fix string detection brightness on WLED5
      dt-bindings: mfd: qcom,spmi-pmic: add LCDB
      arm64: dts: qcom: pm8150l: add LCDB regulators
      arm64: dts: qcom: sm8150-hdk: fix FSA4480 address
      arm64: dts: qcom: sm8150: add MDSS reset
      arm64: dts: qcom: sm8150-hdk: add display card overlay

 .../devicetree/bindings/mfd/qcom,spmi-pmic.yaml    |   4 +
 arch/arm64/boot/dts/qcom/Makefile                  |   4 +
 arch/arm64/boot/dts/qcom/pm8150l.dtsi              |  14 +++
 .../boot/dts/qcom/sm8150-hdk-display-card.dtso     | 113 +++++++++++++++++++++
 arch/arm64/boot/dts/qcom/sm8150-hdk.dts            |   4 +-
 arch/arm64/boot/dts/qcom/sm8150.dtsi               |   1 +
 drivers/video/backlight/qcom-wled.c                |  65 ++++++------
 7 files changed, 170 insertions(+), 35 deletions(-)
---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261014-sm8150-display-card-e43ee5b08c61

Best regards,
--  
With best wishes
Dmitry

