Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231727;
	b=wfv8lky3IGVtTwAO6fszFHaf+fEAhj5ij9SPwgWXUbE15BSTwTfO2xw3HShF6sGYZ5Gq
	 0CE/CEplHRe0urJ3PaY7mwqG0jKGO/LktrPAjACxFjWX5h9F/dlfEGV1X6p1cZEEISOAG
	 JOm1+vCqzGNZcmbh0fSe6LP8hJunbhOuokKNKWdEFpDpfLzh0YzZZgxkeElJsRBJSoTAm
	 ehsry5awAHW7TSyjYSXIIoIsu3mgGRF6VJ5AImNn8I6tRTS1jP3RAGGdUetyQF3Hnck8t
	 YkVlAlKaECth/tI+jsMOTe0oXCpdtcWe9cXzoHRolFM9Xko3gxwFReHeIVzSmVsyWGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231727;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=YAgFkrYFWJWPS2KIlM+D38bhZMDBhre95rAOppIbSaQ=;
	b=RL+sT6oCD0g8VUJv4gr62Bp/7K6RS3Ud9tt0Popq75tKMpZ6TZ5DKWyQAbEahPTbhPvW
	 PhjZzEgPnaig1INgCUUEYjoOceDJXjNKvn2zyhTx8oEpbIIgx2FBfuxYzIajYkUiXxNxL
	 0j5Q0fMDsD64IthB1g17Q8E1YgwssVovursrceCUzLam61HJXy0VAoyiAM4ZMgT4asvd4
	 6TjsTKHjec8Gp8EaNGpZfOqaeXBhTNAICNfkb/DIW82yWcCTiBLdrNsn3PSGgCiwy4HLV
	 F3qO4vc1sRVoqoH+q8yWNTJO78J9IKA1iZXHHWuggDIPSEZpiQdWO2EeMOwL+Rx3PwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 25AEE606A327;
	Mon, 14 Dec 2026 07:02:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25AEE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=YAgFkrYFWJ
	WPS2KIlM+D38bhZMDBhre95rAOppIbSaQ=; b=gRgSUpt/RUQO3gNSiKgzFsa6cs
	FitKCmwvLOwB3tA363ZoNWW7XiE/N97p12V5LlbZzqrO7mR/phf1+10sW/6Qy7uc
	Z8qqJ2R+rpkW9yNrQg8mhksDYhKEy3yPpM7HAAG33ELR6u3fdmqqXPqerahoAQ/e
	RbSPYxpNIN51bKR7w=
Received: from q.localdomain (unknown [113.200.174.117])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkDmCZBDlB9rrUA+AA--.47837S5;
	Mon, 14 Dec 2026 15:01:58 +0800 (CST)
From: Shuo Qin <23159100078@stu.xidian.edu.cn>
To: Antonino Daplas <adaplas@gmail.com>,
	Helge Deller <deller@gmx.de>
Cc: linux-fbdev@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>,
	XinCheng Wang <26031212453@stu.xidian.edu.cn>
Subject: [PATCH] fbdev: nvidia: Free the colormap on probe failure and removal
Date: Mon, 14 Dec 2026 15:01:21 +0800
Message-Id: <20261214070122.51492-4-23159100078@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:BbQMCkDmCZBDlB9rrUA+AA--.47837S5
X-Coremail-Antispam: 1UD129KBjvJXoW7KryxCFWfGr1rJF18Wry3Jwb_yoW5JrWDpF
	s8Kay5XFZxtFnrGF4DCa1xZFnYya93A3y7CFZrK3WS9r45X34kuF1fGFyav398JrWxAF4j
	qF15tw1xCF48CFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmC14x267AKxVWrJVCq3wAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87I2jVAFwI0_JrWl82xGYIkIc2
	x26xkF7I0E14v26ryj6s0DM28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2z4x0
	Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1l84
	ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AKxVW8Jr0_Cr1U
	M2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64
	kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm
	72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lF7I21c0EjII2zVCS5cI20VAGYx
	C7MxkF7I0En4kS14v26r126r1DMxkIecxEwVAFwVW8CwCF04k20xvY0x0EwIxGrwCFx2Iq
	xVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r
	106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AK
	xVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7
	xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_
	Gr1UYxBIdaVFxhVjvjDU0xZFpf9x0JU6RRiUUUUU=
X-CM-SenderInfo: ystrkmqrqqiluy6v33wo0lvxldqovvfxof0/1tbiAQUFCWsdXoAAiAAFst

nvidia_set_fbinfo() allocates a colormap, but neither the probe error
path nor nvidiafb_remove() releases it. Each probe and removal cycle
leaks the color channel arrays.

Free the colormap on failure after mode setup. For a registered
framebuffer, release it with the framebuffer in fb_destroy so open
files retain the colormap until the last reference is dropped. Finish
device cleanup before unregister_framebuffer(), which can invoke
fb_destroy synchronously.

Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
---
 drivers/video/fbdev/nvidia/nvidia.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/drivers/video/fbdev/nvidia/nvidia.c b/drivers/video/fbdev/nvidia/nvidia.c
index 395f5d0455fa4f74c37d4e9c6d73444fc8262f5b..20be444ecf7ef46f7eb113cd6c18fada0aa15096 100644
--- a/drivers/video/fbdev/nvidia/nvidia.c
+++ b/drivers/video/fbdev/nvidia/nvidia.c
@@ -1028,10 +1028,19 @@ static int nvidiafb_release(struct fb_info *info, int user)
 	return err;
 }
 
+static void nvidiafb_destroy(struct fb_info *info)
+{
+	fb_dealloc_cmap(&info->cmap);
+	fb_destroy_modedb(info->monspecs.modedb);
+	kfree(info->pixmap.addr);
+	framebuffer_release(info);
+}
+
 static struct fb_ops nvidia_fb_ops = {
 	.owner          = THIS_MODULE,
 	.fb_open        = nvidiafb_open,
 	.fb_release     = nvidiafb_release,
+	.fb_destroy     = nvidiafb_destroy,
 	__FB_DEFAULT_IOMEM_OPS_RDWR,
 	.fb_check_var   = nvidiafb_check_var,
 	.fb_set_par     = nvidiafb_set_par,
@@ -1423,6 +1432,7 @@ static int nvidiafb_probe(struct pci_dev *pd, const struct pci_device_id *ent)
 	return 0;
 
 err_out_iounmap_fb:
+	fb_dealloc_cmap(&info->cmap);
 	arch_phys_wc_del(par->wc_cookie);
 	fb_destroy_modelist(&info->modelist);
 err_out_free_base1:
@@ -1444,13 +1454,9 @@ static void nvidiafb_remove(struct pci_dev *pd)
 	NVTRACE_ENTER();
 
 	nvidia_bl_exit(par);
-	unregister_framebuffer(info);
-
 	arch_phys_wc_del(par->wc_cookie);
-	fb_destroy_modedb(info->monspecs.modedb);
 	nvidia_delete_i2c_busses(par);
-	kfree(info->pixmap.addr);
-	framebuffer_release(info);
+	unregister_framebuffer(info);
 	NVTRACE_LEAVE();
 }
 
-- 
2.34.1

