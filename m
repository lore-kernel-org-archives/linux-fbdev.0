Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678797;
	b=RzjxLC0P2FsUf6YQRp8JtX/9xRkEKnPVXSW0xhigwY3ntHef0/qxm66uu9xQpmHH+tO7
	 lUitX4a0+FAuxFSxqXtoQ8GOYOVJohIlp87Uq/p7kT3JG3yiElLzAH4Esh3EGxPAzkO7Q
	 z7ttPRaIAhtCekjjli1AzRgfJMmeSaqc8AWmre+/7eOaUAhVJBcM9FWZv/C68R0+vEu0e
	 omufUyPyMcFBCLGhEHFy+WFJnj1jD/7MWXk1MLcELKD7qYphOhawSUxj4qHfL2nhPac75
	 +x8tEP0F2/IZNN+ijZWyIScWuHE6VKuU+Cdx20YNDcYq5LDKZ/JD0O+Yhc4HcPEVhWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678797;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=PAZG6GIxOz0jPuC4jtoCaFcPu4e23c/gW0ukXUJZkiw=;
	b=mR2OvAIVjgaVdzYgix1uYGDaRXOydg/3TCZSr5ZYcg5PqBC4Z7Ws7Ay8qF4NBWtMu3gP
	 /I0Egex4zT3p7y+ngGBlPqqSDBqC/LSXvfASFzjIjwGSk8M9MCajU1nnnda34dsBU0U32
	 w/B/o5pRWZHOjV5moU2JmlEnYBbmsXvb6MuCrcfS3IE/fmPCUR/THV27sEeNXB6WXAaMA
	 FzPLN/hS+MGLUujkP31CkQzzI/5647oYMaQTFN8hy4DNK9cBkIhsOsC/Ndspym33lzkPi
	 LqOlyBYm5Pk1WjDis3zUZS6vFnR13ClnQxvxBUKTHH2cOnr41MVf/veG5iiGmZDLIoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jP+5XXS9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="O/O2Sum7";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2255606A339
	for <linux-fbdev@vger.kernel.org>; Sat, 19 Dec 2026 11:13:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2255606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jP+5XXS9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O/O2Sum7
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6udIL2075663
	for <linux-fbdev@vger.kernel.org>; Sat, 19 Dec 2026 11:13:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PAZG6GIxOz0jPuC4jtoCaFcPu4e23c/gW0ukXUJZkiw=; b=jP+5XXS9ocE09oUR
	146tL0XLyanBHUs8O9dVFq6UqPFQjMdLHTYb+zbyKPzPKCBPcpZPvpcf9W93cQ7V
	1FagA5nPlbBxuwdGRXg+FGcZKimIn+f2KAKCnX7RaKuS3ZmaRcSJTfahJbBFzJRN
	hEs07BdzqbTXkHjrcOynecIQXEuhlCtPl5enG6ksJFzPLE8nq6CPTgcohY3Jox9G
	lFTbsFqGeHbSxO7GU/hTw83OLdLct3qfATjfkYLw+NVeBRDowqWBfpEOaK0aveJe
	ZGSIeld2pkUrtCtjYISzyInfUvjtTmLF4/cSW4ERxeuZv7YHSEQlWuVvLii0JfPO
	FyAOLw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk3k0mh1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-fbdev@vger.kernel.org>; Sat, 19 Dec 2026 11:13:16 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-95266775625so25989885a.2
        for <linux-fbdev@vger.kernel.org>; Sat, 19 Dec 2026 03:13:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797678795; x=1798283595; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PAZG6GIxOz0jPuC4jtoCaFcPu4e23c/gW0ukXUJZkiw=;
        b=O/O2Sum7f5Um6m38G7zYTvuYGlZ5l3NbNnzt+QyadQD0yYGZbWaa8yABO77xzBd+xa
         QEoK7zcJumD4b+E2i74CsC79Fo8B8kBlBZi62QE+slbUVdD3CqX66lqq6IcGDJlqW7ec
         Mg8G8CUYiOs0IikLSWCZZQrqQPFkQdwvYpEi1Hr/pqKkcgcWDk3BlS1pCstRSdJQ6gqb
         ykgwWSN6fcmgO1M99SK8dU+SFCHWrZhNT3NUeQMRgZy+iyqLuwUfKLtCJ96oc+aJHyhe
         NeC5M1WmEUVlX/ggqO0T8F+khOmeYmknNchsD2mAJWHDHkSQaJJQb/iEckyvbjjGGLAh
         hGow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797678795; x=1798283595;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PAZG6GIxOz0jPuC4jtoCaFcPu4e23c/gW0ukXUJZkiw=;
        b=EtcJ/fRXCSUE0tRgfwsRsJBN+YcOUiwpFn8ch59Xk4x1Tyac6GdrfnBl38QM3Wjdr9
         H435rHNjTQhJpxRQy19FI67Pd/eJOBYhY3+fZo0fOajb6lc335BjijADavjewC4CJphM
         XBPtFIQAC3ViXT1HzitEl5LyNHBHVYkU6yPKNZ5gFh0Be41IbaCCXVjV6FAswW8y3q/W
         hY/cXEq5NpqBLCfUet5H9mczNozbXu12XGfcBZK0Fp7BjgSXRy7PNMM2XzN5YqrhFm4K
         ZDKOv9CYRaQGlvfXw8MjJQeon3KzrZrNEIRM3qltvN+VVqrqBIpuO0Tm79ME2Ez6R5np
         iXKQ==
X-Forwarded-Encrypted: i=1; AL+hErGDDQfPrSof0CtfYCzYFwzA6h1AQ+c1bDdyqSWs5knsmVpaqwTkbtPAQBVuXQQe3aZjkDNWx1rEqweRyQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHCvwq1HzPkWGfU8Q68wU21nXSxOAPa1OxBdQzBiEYBa4YO3JZU
	YcdSuhBlKqptaqgdKLnZJqjr/tXIfN8xgjTS7rs3S9EEu5xK1RKPeO3okPed4DfrXkFlUw7+QDd
	v/td2Q/fSPbf+zFoD7i/WhpL9gNukLhe/8tJnG8BaZFY/6t+2i69QAIwOPaA9Q7kvPg==
X-Gm-Gg: AZFdTZe9nOETxgonIXVa8Xfyio10f6eYs+aoTJ7m5eMlQvAgkWSbgy87/V61Q3H/1qw
	u/8r0kpgKJnN8cZL1QIVMz7GoH9MSt2V0qEwItDupDHCKnXO5SvMdKPuHJAMa8l7CkqN2XY6xOl
	WNI8wr3lKESF14f4FwIh23u8hr1qofDLPV/DjmjOr2uSG/kaa5HVpXbQjud3l2daXkm5sKfGLxg
	bdu4yggL+Y9hrhI26GkAQ4NQHSxpTsgDxXvfEy3NHNN0g/zmEAgPf4C5Vo6r5H1BXkuIhYZAejD
	063jobQlDqaBeQTtWP8PMS98A2B7/UOT/X1pkGz3D4X4ar96BYB4kgLRHQrOyrLlBqWvNVASOkL
	bjJ4uFVKjRqD4YSA45IEfpsy3bjnGKUcxFfAaCRnTB4mzVVgkhGsBFq9S05KX5Ljw17zcoRQFXQ
	qzxbVZ374kRj3/N0YtAcxh2Jcf7vFYO3kCYOTvAsrWlvbgwTWRDE8H67GezTMNvjWYqWzWkI4O
X-Received: by 2002:a05:620a:230a:20b0:94c:abda:7256 with SMTP id af79cd13be357-951de278c73mr159714185a.50.1797678795383;
        Sat, 19 Dec 2026 03:13:15 -0800 (PST)
X-Received: by 2002:a05:620a:230a:20b0:94c:abda:7256 with SMTP id af79cd13be357-951de278c73mr159711885a.50.1797678794976;
        Sat, 19 Dec 2026 03:13:14 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27d11bsm4625791fa.20.2026.12.19.03.13.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:13:13 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:13:00 +0200
Subject: [PATCH v4 4/6] arm64: dts: qcom: sm8150-hdk: fix FSA4480 address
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
Message-Id: <20261219-sm8150-display-card-v4-4-693ea967f968@oss.qualcomm.com>
References: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
In-Reply-To: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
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
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1089;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ECTUFgtUqudJY5qusYbII7NG0G1SrokUzlAf+SstO7Q=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJma7/X94c9OUPZz3MQVLvZ+yNHECngcIKQXwl
 bizArU6tleJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZmuwAKCRCLPIo+Aiko
 1dc+CACmZ7nkOEFdo0/RLieGsb0l+vDTY2OabMcsQvWD2e6MyYkja/O+RRZQpZl/UptdFWZ7IxO
 ZWadK9mu9sKKutX+pnwtbO83Ug6nYGkDmyX1QXPrJaSSLREKnM1TGIeowMQWnUX8+cMZgu5jycl
 RCuiYWeE1/g1Gcv7anGh3t1hNKhKdLTJ9Qg5t3d1KmsQBa4TLtYvzWcCWFbqv9vYiiK0FFmEttZ
 8KPo48o/WbW9xPV39ptTUS8sYAkHy/4F6IUlMnCVG3EqZIEUozL0d7hyiYFH8DJdar6k00G7YLH
 mofTqsoVKMeGWJH1k6SxERGRCHTxHpkubPQpWvNIWi1w7gmH
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfXzGZkYaKzjzSW
 Jzcq02Fv/0S99e5Zf80pVjupRnXcsp2mV2IIoEe7RWVa/BMvMG2VMWriNH2WoK9vXVti60kr1RP
 cuxosB+FsS5y49++FFESw35B4EWt8XU=
X-Authority-Analysis: v=2.4 cv=c7Q+0h9l c=1 sm=1 tr=0 ts=6b2666cc cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=a8YgrFIUZnlsYaPg6kkA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: BkDvRvQxJrxcKj25d74TFUpcDYvy_xgb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfXwMg0uQS3/gzW
 zunSO1KR8zyB/d5AwxlZ7byRoROFsoRpu14uZV9lTg4WAzLW63pi6GcFG2HsO7M8wQfykVT2d7N
 M+uaikaUbYTP1ot44zzcK163Kq4O6qluJb2PzU+qZIRVMd+8iQmDogztOSHDe6jWv2YCT2WV9r7
 /i0igoln42OoUmcoi/uzlBYLUTgf9R6097cstCrlZl3+k7RZjPSnjv7v1LxDhLLhrakynKydMIa
 yGzWNwxNuvSEMyrTtqgkeSyEuSobPJVexcePKK+IPZ9k8lvWSV5bEVr/8ciIGOEBTOObtFj84Pf
 yqYp2m+jOTHB/EE1oN5uixQOnrpYeqk5VFfbY6VdP0tSEtGskjzv2sPSBKSUuXx0GpX9d5+8JiM
 THJmydGUGx7C5l+DA1WbhVzbLZqMn3i4qpUH/AqpL1S05RpfrUHmxnvrXCrAIukqfn8sV8K6MXy
 L7pZDpw8p2IzD8Afi7w==
X-Proofpoint-GUID: BkDvRvQxJrxcKj25d74TFUpcDYvy_xgb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044

The FSA4480 on the SM8150 HDK responds at 0x43 rather than 0x42. With
the wrong address the mux driver fails to probe, the Type-C controller
and the DisplayPort controller keep waiting for it and the display
subsystem never binds.

Fixes: ba712fd55c7b ("arm64: dts: qcom: sm8150-hdk: enable DisplayPort and USB-C altmode")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8150-hdk.dts | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8150-hdk.dts b/arch/arm64/boot/dts/qcom/sm8150-hdk.dts
index cdced5c848d3..8f4ea981bb89 100644
--- a/arch/arm64/boot/dts/qcom/sm8150-hdk.dts
+++ b/arch/arm64/boot/dts/qcom/sm8150-hdk.dts
@@ -434,9 +434,9 @@ &i2c4 {
 
 	status = "okay";
 
-	typec-mux@42 {
+	typec-mux@43 {
 		compatible = "fcs,fsa4480";
-		reg = <0x42>;
+		reg = <0x43>;
 
 		interrupts-extended = <&tlmm 152 IRQ_TYPE_LEVEL_LOW>;
 

-- 
2.47.3

