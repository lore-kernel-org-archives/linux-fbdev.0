Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502154;
	b=nNPv5GPnivZeLqmoM+Adcompy27xgwBC+BKECExxhIdUDNjHx0bgARJKaUu6FJF+oakW
	 q0annawIWsblJ3Knmm7jTAkMuxuwU4dUSv0+afOLuR1OU8xYjn067F5OXHdQC+9Ju9W2e
	 bhgogK557SGWiB3pbHef/hG/bkymYJQAcLrswhnKkilv6272vx1LEB44FUJgr5oQrX3lC
	 luMoK9MqFM7IxY/wxvefndaE/waqO0PO/yPkAbkYalMQqjD996H6VH/rsIIMqDyKvxKSv
	 XuCFz+8Q6fFZ4101GqoKXtVtFaD0WtxOJ62SIRZ1IOr8zvk1A7oDuNZaWOKHYFf1zFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502154;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ae7QDcCHv59Ua7i0FlYH44HylvidBEtT9LAkwIdiZ8A=;
	b=ZyDczv3Kq0BRxVQ5JeWhHtjV9V8cKYF6+q5/YyswYUSFfW1678ServtlLYfcZkqdxgwX
	 XqcCQxzvpEpFlSCgnPqpOpr2T9o98Mi2kJZcd3aZdjVKGl/fyuEihW24S3/ENOII2mkmR
	 ZVGAbuAFJEe1CapeOfU0Hmf07Sav8q6bMM20MzKN7b0JAdKI4UZ/40MSsarUS4JQeAM1k
	 w0nwbosLA6cO57K3Dr3rzxWxm7VhpDSW8rQp88jMfHv7IdfpcGDnTwJZqXrJzXlt1Ytj+
	 9FKG336e9kmi2LpXvMzn8UZRDqLqJJABQU2lLcOZLPYNmlWgN30u1mobGk204nDLcYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="G/ocwVNu";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dY8qQqaT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D06B606A32C
	for <linux-fbdev@vger.kernel.org>; Thu, 17 Dec 2026 10:09:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D06B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G/ocwVNu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dY8qQqaT
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7blBG1859706
	for <linux-fbdev@vger.kernel.org>; Thu, 17 Dec 2026 10:09:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=ae7QDcCHv59Ua7i0FlYH44
	HylvidBEtT9LAkwIdiZ8A=; b=G/ocwVNuVhQYsqAoD4PcYk7zGJOb86bqIedLyI
	mQZkATKug7RjCFmUg+VLydQA3WQSVMC0KxZxT6dLFzyZJY3IVS+dTVpWrlAW2qVe
	iEqyh1z+BR+YJ16Eip6wrklYzJAoRW4aeE9fYB4YUJgCU8afEBloT8ERP1HW44Qo
	IIObSZb2Bp7Mf7tV/8h0f7QTsAdm2LcOz7SPu5EzfYk6dTSTY87m2fUilxA3gHZN
	DBT3R+BCspMQU0r9C5gXvBG1cj0Q/4bt0UKpLrZ1MySv9cGr6lF6hzCTJOJVODVO
	kxjIdk3+Dl2RrmIMWbT1ERAUGq2hVp/b+0UnXxi35qOn/BtA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51cj3wt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-fbdev@vger.kernel.org>; Thu, 17 Dec 2026 10:09:12 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9493e89d4f9so94876385a.2
        for <linux-fbdev@vger.kernel.org>; Thu, 17 Dec 2026 02:09:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797502152; x=1798106952; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ae7QDcCHv59Ua7i0FlYH44HylvidBEtT9LAkwIdiZ8A=;
        b=dY8qQqaT4VA/iZxht5bSYuZcOUEESeEm8yjB9TOUqnZNw2p9Y6A+Jc+KBXZpP8t2k3
         HdarDeLgJrIXiaxQKmmVpN+6EI7VRflQACOFyj5YQmbHIayC8UvOBCigwCRkjncbnnZ1
         2TSi4uokmUomH4bSZrokAulZ+blr5HRKtQeq7Chk5LXfccfqLkdY5J2iExSR8ml0/LsQ
         /76LPpBF3ABF8J7Y0vKwFVxe3MCvu8spEERbQYgk1CkAqGFSdTnOYattjqnfn7HJ4lPq
         V6HLAhyqssdoDvxt4aY6xguZHHsDkFZXQFiR+MMjsdfOlpPYEgrx0IvQyLqRfjCmeAJT
         kktQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502152; x=1798106952;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ae7QDcCHv59Ua7i0FlYH44HylvidBEtT9LAkwIdiZ8A=;
        b=w+HyH/QMmmsYRaAW7QbsOj/wksmAN3t7/+PYJbpHt2OeMLF3w6bqBXJtEjgk2YyuP6
         cvks8wXqaLcdpbRLpU9Y76WuSuKeEpV0cm5h5OjhXMTArPtPAq8a1KhagdeBJPNa0e+5
         GevmBFHJ14ctEmcjjyiD9n95odtLvdAlqrem8xO9dOG9apt8E2umhAVCYeZanCB+Wyh4
         6kE2PJ3pTbJa05o/n2fLEU0Fu9TbDFzfjzQoWN2djS7yCnCQYS9fZzZNZzxsdRY7zuKY
         +wTmR+Bmz/Ff0DYbuB6iDXYNBwdmTF97PbYsnCpkAdXI+T9aL5NB0f4QZETUdLSr+Sr1
         pmIA==
X-Forwarded-Encrypted: i=1; AL+hErFEx9FCxRd637Q56byHE84n7+/JxkQk1FkUngSp4LX6xcjizdUTdr67nv84LXVDZroYwecC5VtcZcqsmA==@vger.kernel.org
X-Gm-Message-State: AB4q+uESfkrPkDG0QYfXLBTd3JuTgOxMJ/fbmgeCYYaCO9MxTb5Rcecj
	DWITlRTjToFkd4JMBgUHGdC6c4H3j1dZyKKlRPTEfJwZP/QhCQ3ZuAHpWzSjCmjxuJADBElesd7
	3K++IBVJvygRKAH6A90D1wsQUu5L2Jw3kwF3hA3A9lXGMwz9y+rw4WIioc82ffvSVkA==
X-Gm-Gg: AZFdTZfbt6OdM3CASKXW2SETr2eXANEDtvKU4AbSvLiyz4Exvv43Vb0aupjcpr+mB7N
	TD83zrSolbCCPifM1aX7K6wQhgWk9wVVwKfCW8oVPgdWe1xHarn8uZGvwNcVeSFugFQo+2s8poA
	GqjZkgIeU3U5twBTQbHrwYC5llOPJiXHvvVeFts+PHcKuoAyRV3D6TFlngynBOIz8c0Qube8a5Z
	0PLHsBYOEaJudr5w0P/r+QYHXGgJ7SSrdYE3bTZeESndqOE4EnxsRIkNXdec+qWbP84qOKhAMx8
	+rrfatEASVgjtjMPtZNMayymyW2G1t4PsxBBQyXWgE8TeRegaqo3Ug2W4o/N4NztwEl0R2U011H
	UkvduaVsnffRnZCGJM2WMA7ZUpmYK/qjY4kj+yKdfJSY70YLU+oNySKLku6WUgyD2wdPlYYtRJ8
	nilDmm5ke/nm7XFinWw1YzNmkGSMrlxIuFu64rZgMf4XPo9GMjgzWWfTVyizb38sx2y6mqHgIE
X-Received: by 2002:a05:620a:a18c:20b0:949:7c8c:54dd with SMTP id af79cd13be357-94f1326d6dcmr136326785a.59.1797502151598;
        Thu, 17 Dec 2026 02:09:11 -0800 (PST)
X-Received: by 2002:a05:620a:a18c:20b0:949:7c8c:54dd with SMTP id af79cd13be357-94f1326d6dcmr136323085a.59.1797502151079;
        Thu, 17 Dec 2026 02:09:11 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de3a15e7sm11926671fa.14.2026.12.17.02.09.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:09:08 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v3 0/7] arm64: qcom: enable display card support on SM8150
 HDK
Date: Thu, 17 Dec 2026 12:08:56 +0200
Message-Id: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIALm0I2sC/23PQW7DIBAF0KtYrEvEYMCQVe5RdYHx0FDFccLYV
 qPIdy92sujCG6QvDW/+PBlhTkjsWD1ZxjlRGq4l1B8VC2d//UaeupKZFNKAAMWpt6AF7xLdLv7
 Bg88dR1Uj6lbYYICVn7eMMf1u6ufXK9PU/mAYV+o9kfE+lXXja4y1npCHoe/TeKwaY10BvW0AX
 dTWhCjARNVosE2sfQ3RKN12bNXPicYhP7YTZtiwd1u923YGLrgOoJy0AaN0p4HocJ/8ZV1/KM/
 GzvI/5fYpWajSTmhhLMagd6hlWf4AxgcNFGYBAAA=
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
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3084;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=CqHtzb9JC79KcP49aAfDFuJPztf0xNsnnOAgtS4wQus=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI7S7CTTZkzbt50L3RGptUlUM5XS3gYqKnA3lL
 C7XwTKlq/2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayO0uwAKCRCLPIo+Aiko
 1WAWB/9JCSew+LIQKfJj7rJ0huc6yJTCOk/+vUPbzoWIaUXIf8u1SGUmBkW6sCTY7KOSnejabkK
 DRYRuhnrnOzZUbpbcbVXPB6f5n9BGpUYPYkXUB2PlxtSkhVxc/D9zqLGEiXLFOfNH8++l/Iq/d/
 LDae/C8xC8kmGTo3UXooyguwTGARNz+miWls5UzkcDgD4t5IoMCQfiqA1sQ6dsT1DBLXYXQwKT7
 VzubRPE8DoV/0Mst283dFHLcUA9q+HP8E5dCxkfe0wM34u3iTCSxOCSYnfv3Oyfj8vkbCazB+xS
 eaZBO1sLGhqY4cNdnXcLrZJ9fd3BWPKEY98M3638Z6oyXrl4
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX3CfDPpU0zO9T
 37R5jms/byhAXNFfoRfgT99oQ6C4OKorTkFjYlIM8r+4+AfYO9jy9SRSFwtAjIRfJH4HA83p1ND
 DeHC+iJga7jd0iAQE10Jz3wJDOC+Ou8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX9GvsltAsE08l
 fuTtmwi47zVPzKA4zxMbqDNrghXIopUvBd5VqJgQVnbo4aCwKwbti7zzIPMyEjdxk4WVuvR9IVf
 Aremev+41rA6unqFAEK1kM8kSugrDj3fkvImY0LU+rX8S121sjHdeB0XFvir917EQ2xoOztubdg
 zIWc8ZXlvbjINfQN/Zd7p5skhg+q9T1AJTIufulBWFRpAEOavoTigsnKeSUjwWNmVevHdXpi2jb
 a/NNljXb8+NppOejgr6uI+NZbMWuwYODyjPMnLKQ4gv6l0Acdbd4rGdB0FYN7Jo2cIzDYOXen4k
 KRmR+m1Qllzj97du3Jqh77/ON6Ba/qKjbuewl2NHDwPCbU8rhPY1CjhOMVVHz9TwWE9/URMc02V
 QAoeufDs8wrlf8mqSQXIPStJ/nirwL/JxwVTQcfQK5XHX9MWjPb//WRejy67JB3UaqKe/zsGnui
 5cVtUTesY918FMtiV3g==
X-Proofpoint-ORIG-GUID: vaPmEQu5HvL1SmbA2sSA7SjTXjZQ6QLn
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b23b4c8 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=bhf0sn73Kcn6o7N_j20A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: vaPmEQu5HvL1SmbA2sSA7SjTXjZQ6QLn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170040

The Qualcomm SM8150 HDK can be equipped with an optional display card
having the same panel as the display card for SDM845 HDK, supported by
the NT36850 driver now in linux-next. Enable display card support on
this HDK.

The patches go through different trees:
- the WLED fix through the backlight tree;
- the LCDB fix on top of the LCDB driver already in the regulator tree;
- the MFD binding references the LCDB schema applied to the regulator
  tree (487f55870c60 in linux-next). It can either go through the
  regulator tree with the MFD maintainer's ack, or through the MFD tree
  once the LCDB binding is in v7.5-rc1;
- the DTS patches through the Qualcomm tree, the PM8150L one after the
  LCDB binding has landed. The FSA4480 address fix is independent.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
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
Dmitry Baryshkov (7):
      backlight: qcom-wled: fix string detection brightness on WLED5
      regulator: qcom-lcdb: limit short-circuit restarts to ten per second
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
 drivers/regulator/qcom-lcdb-regulator.c            |   4 +-
 drivers/video/backlight/qcom-wled.c                |  58 +++++------
 8 files changed, 165 insertions(+), 37 deletions(-)
---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261014-sm8150-display-card-e43ee5b08c61

Best regards,
--  
With best wishes
Dmitry

