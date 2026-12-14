Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267159;
	b=ZJoQzaO1fjCYErY8h0ZsZXOZny+BetY6OugoZBvNc61go5kHq6upCaGj7yUbZM49tOow
	 71JiByWY4lHlbvfKIs03szXBNWF+uQN6JtUEvcwkV8kNOhCum5Imv+frq6zPKhXffVr2w
	 c8wDaL8o7KuuwTeRZ25wuXQTZpbXpaGt/QOsfcaQwO9mnEIUgcNnt8FYF4dRsx4avDVQ9
	 Qqt8LwA/Hik+mq15bFbF3v25hcmEEwZJlFOtuvT8i6E+Tw9o4QbZypPm4gDdfSMNGQB+t
	 As6Q/wUWJnzEdSBcFgfuR9YDVFKTYLmEtyDKb35hUwUs128GfI0eMi3SR9m6fJ7hLaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267159;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Lx5tKC5RvBZKhySlVqGcadY2AjF/U6AXkFeF+7jsyb0=;
	b=rOkCo7PG1qgaLZ9FVn8ZnDeU/WpBBo66lWP78VE0d7PsAt6qH+k+Cxppx25NdVOiKz3f
	 YTDkWCLe97lBaTeyB8nP1rH43H53pHRCqLCakGxlNM5aQRh/HbeMcotKOdnG5bLjPIMuL
	 EsWvC+ghDP6QC28rrJpkeDshZ/YX8eneMzJaiV1H2i2eMRV7AhhOGG4+TyECs8vtEtTUj
	 1+DdaALthKB4MvJ065YWTrYBlza8fxtVOyz7a50vDCkmiAjqE+DttaLHXbOgtxSm2kuxa
	 xMNFAUivHYBbgFM6itfjWObc5mVC4coQsban67mFeGPcpIuKwQPb3pkvQ5Jrdrgig1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eUFrzU1Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4C79606A32F;
	Mon, 14 Dec 2026 16:52:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eUFrzU1Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FFCF1F01565;
	Mon, 14 Dec 2026 16:52:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797267158;
	bh=Lx5tKC5RvBZKhySlVqGcadY2AjF/U6AXkFeF+7jsyb0=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=eUFrzU1ZmKCwPE9k7pr5WRyEgYRObY+zNa+iIrK58BWt9gdWrqAOLCCNRaUdRT/4n
	 7LyNWEK1hefvWquOe6sa+lwGyYuAtLVsOi40NAbrZjAUoLgLyxTHvNnrFJgxQeWVHB
	 fG3kvj7JFm5t7P18DqSjO1exPMzyGM2+fuPgxl5Xx47WIpPM6GemZyvCvVN/OeN1R4
	 tF3bR50WCVXjQSSSSQangm9O28xW2HWdznDM6jSRP9JvdKiAcJUaGWdBEfbkQNpCbl
	 OgcTqih8RixQUnMaCozWUSGCRQNILSZt4NK+2BhfD+A2cPoIIi+/T+ME15NCvn7SJX
	 o7JL1TwvXFdQA==
Date: Mon, 14 Dec 2026 10:52:37 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Thomas Zimmermann <tzimmermann@suse.de>
Cc: deller@gmx.de, javierm@redhat.com, bhelgaas@google.com,
	gregkh@linuxfoundation.org, linux-fbdev@vger.kernel.org,
	dri-devel@lists.freedesktop.org, linux-pci@vger.kernel.org
Subject: Re: [PATCH v2] vgacon, PCI/VGA: Remove vgacon with dedicated helper
 function
Message-ID: <20261214165237.GA2462189@bhelgaas>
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
In-Reply-To: <20261214132504.27275-1-tzimmermann@suse.de>

On Mon, Dec 14, 2026 at 02:24:50PM +0100, Thomas Zimmermann wrote:
> Add vgacon_remove() to vgacon. The new helper unbinds vgacon from all
> virtual consoles. Remove identical functionality in vga_remove_vgacon()
> from vgaarb. Managing the VGA console is unrelated to VGA arbitration.
> Adapt vga_remove_vgacon()'s only caller in aperture helpers to the new
> interface.
> 
> Keep the removal logic as before: if dummycon is available, rebind the
> console to dummycon. Without dummycon, fail the removal. If vgacon has
> been disabled, do nothing and return success.
> 
> The old code used to test if the given PCI device is the legacy VGA
> device. Now perform this test in the aperture helpers before removing
> any VGA drivers.
> 
> v2:
> - vgaarb: no longer include <linux/vt.h> (Sashiko)
> 
> Signed-off-by: Thomas Zimmermann <tzimmermann@suse.de>

Acked-by: Bjorn Helgaas <bhelgaas@google.com>

> ---
>  drivers/pci/vgaarb.c           | 48 ----------------------------------
>  drivers/video/aperture.c       | 27 ++++++++++---------
>  drivers/video/console/vgacon.c | 35 +++++++++++++++++++++++++
>  include/linux/console.h        |  6 +++++
>  include/linux/vgaarb.h         |  5 ----
>  5 files changed, 55 insertions(+), 66 deletions(-)
> 
> diff --git a/drivers/pci/vgaarb.c b/drivers/pci/vgaarb.c
> index 3e58b2c05c85..3e22535a43eb 100644
> --- a/drivers/pci/vgaarb.c
> +++ b/drivers/pci/vgaarb.c
> @@ -27,8 +27,6 @@
>  #include <linux/miscdevice.h>
>  #include <linux/slab.h>
>  #include <linux/sysfb.h>
> -#include <linux/vt.h>
> -#include <linux/console.h>
>  #include <linux/acpi.h>
>  #include <linux/uaccess.h>
>  #include <linux/vgaarb.h>
> @@ -145,52 +143,6 @@ void vga_set_default_device(struct pci_dev *pdev)
>  	vga_default = pci_dev_get(pdev);
>  }
>  
> -/**
> - * vga_remove_vgacon - deactivate VGA console
> - *
> - * Unbind and unregister vgacon in case pdev is the default VGA device.
> - * Can be called by GPU drivers on initialization to make sure VGA register
> - * access done by vgacon will not disturb the device.
> - *
> - * @pdev: PCI device.
> - */
> -#if !defined(CONFIG_VGA_CONSOLE)
> -int vga_remove_vgacon(struct pci_dev *pdev)
> -{
> -	return 0;
> -}
> -#elif !defined(CONFIG_DUMMY_CONSOLE)
> -int vga_remove_vgacon(struct pci_dev *pdev)
> -{
> -	return -ENODEV;
> -}
> -#else
> -int vga_remove_vgacon(struct pci_dev *pdev)
> -{
> -	int ret = 0;
> -
> -	if (pdev != vga_default)
> -		return 0;
> -	vgaarb_info(&pdev->dev, "deactivate vga console\n");
> -
> -	console_lock();
> -	if (con_is_bound(&vga_con))
> -		ret = do_take_over_console(&dummy_con, 0,
> -					   MAX_NR_CONSOLES - 1, 1);
> -	if (ret == 0) {
> -		ret = do_unregister_con_driver(&vga_con);
> -
> -		/* Ignore "already unregistered". */
> -		if (ret == -ENODEV)
> -			ret = 0;
> -	}
> -	console_unlock();
> -
> -	return ret;
> -}
> -#endif
> -EXPORT_SYMBOL(vga_remove_vgacon);
> -
>  /*
>   * If we don't ever use VGA arbitration, we should avoid turning off
>   * anything anywhere due to old X servers getting confused about the boot
> diff --git a/drivers/video/aperture.c b/drivers/video/aperture.c
> index 4530e22ed7f0..b3b35af2de99 100644
> --- a/drivers/video/aperture.c
> +++ b/drivers/video/aperture.c
> @@ -1,6 +1,7 @@
>  // SPDX-License-Identifier: MIT
>  
>  #include <linux/aperture.h>
> +#include <linux/console.h>
>  #include <linux/device.h>
>  #include <linux/list.h>
>  #include <linux/mutex.h>
> @@ -309,7 +310,8 @@ EXPORT_SYMBOL(aperture_remove_conflicting_devices);
>   * framebuffer or a console. This is useful if you have a VGA-compatible
>   * PCI graphics device with framebuffers in non-BAR locations. Drivers
>   * should acquire ownership of those memory areas and afterwards call
> - * this helper to release remaining VGA devices.
> + * this helper to release remaining VGA devices. If @pdev is NULL, the
> + * helper releases the VGA resources unconditionally.
>   *
>   * If your hardware has its framebuffers accessible via PCI BARS, use
>   * aperture_remove_conflicting_pci_devices() instead. The function will
> @@ -324,11 +326,19 @@ EXPORT_SYMBOL(aperture_remove_conflicting_devices);
>   */
>  int __aperture_remove_legacy_vga_devices(struct pci_dev *pdev)
>  {
> +	/*
> +	 * If this is the primary adapter, there could be a VGA device
> +	 * that consumes the VGA framebuffer I/O range. Remove this
> +	 * device as well.
> +	 */
> +	if (pdev && pdev != vga_default_device())
> +		return 0;
> +
>  	/* VGA framebuffer */
>  	aperture_detach_devices(VGA_FB_PHYS_BASE, VGA_FB_PHYS_SIZE);
>  
>  	/* VGA textmode console */
> -	return vga_remove_vgacon(pdev);
> +	return vgacon_remove();
>  }
>  EXPORT_SYMBOL(__aperture_remove_legacy_vga_devices);
>  
> @@ -347,7 +357,7 @@ EXPORT_SYMBOL(__aperture_remove_legacy_vga_devices);
>  int aperture_remove_conflicting_pci_devices(struct pci_dev *pdev, const char *name)
>  {
>  	resource_size_t base, size;
> -	int bar, ret = 0;
> +	int bar;
>  
>  	sysfb_disable(&pdev->dev);
>  
> @@ -360,15 +370,6 @@ int aperture_remove_conflicting_pci_devices(struct pci_dev *pdev, const char *na
>  		aperture_detach_devices(base, size);
>  	}
>  
> -	/*
> -	 * If this is the primary adapter, there could be a VGA device
> -	 * that consumes the VGA framebuffer I/O range. Remove this
> -	 * device as well.
> -	 */
> -	if (pdev == vga_default_device())
> -		ret = __aperture_remove_legacy_vga_devices(pdev);
> -
> -	return ret;
> -
> +	return __aperture_remove_legacy_vga_devices(pdev);
>  }
>  EXPORT_SYMBOL(aperture_remove_conflicting_pci_devices);
> diff --git a/drivers/video/console/vgacon.c b/drivers/video/console/vgacon.c
> index 09f7c376b468..21f766f014b7 100644
> --- a/drivers/video/console/vgacon.c
> +++ b/drivers/video/console/vgacon.c
> @@ -1207,5 +1207,40 @@ void vgacon_register_screen(struct screen_info *si)
>  	vga_si = si;
>  }
>  
> +/**
> + * vgacon_remove - deactivate VGA console
> + *
> + * Unbind and unregister vgacon. Can be called by GPU drivers
> + * on initialization to make sure VGA register access done by
> + * vgacon will not disturb the device.
> + *
> + * Returns:
> + * 0 on success, or a negative errno code otherwise
> + */
> +int vgacon_remove(void)
> +{
> +#if defined(CONFIG_DUMMY_CONSOLE)
> +	int ret = 0;
> +
> +	scoped_guard(console_lock) {
> +		if (con_is_bound(&vga_con))
> +			ret = do_take_over_console(&dummy_con, 0,
> +						   MAX_NR_CONSOLES - 1, 1);
> +		if (!ret) {
> +			ret = do_unregister_con_driver(&vga_con);
> +
> +			/* Ignore "already unregistered". */
> +			if (ret == -ENODEV)
> +				ret = 0;
> +		}
> +	}
> +
> +	return ret;
> +#else
> +	return -ENODEV;
> +#endif
> +}
> +EXPORT_SYMBOL(vgacon_remove);
> +
>  MODULE_DESCRIPTION("VGA based console driver");
>  MODULE_LICENSE("GPL");
> diff --git a/include/linux/console.h b/include/linux/console.h
> index cb8be9ea4a76..b5f42844f1a4 100644
> --- a/include/linux/console.h
> +++ b/include/linux/console.h
> @@ -132,8 +132,14 @@ extern const struct consw newport_con;	/* SGI Newport console  */
>  struct screen_info;
>  #ifdef CONFIG_VGA_CONSOLE
>  void vgacon_register_screen(struct screen_info *si);
> +int vgacon_remove(void);
>  #else
>  static inline void vgacon_register_screen(struct screen_info *si) { }
> +
> +static inline int vgacon_remove(void)
> +{
> +	return 0;
> +}
>  #endif
>  
>  int con_is_bound(const struct consw *csw);
> diff --git a/include/linux/vgaarb.h b/include/linux/vgaarb.h
> index 71a364669eaf..a0181cb1b6c9 100644
> --- a/include/linux/vgaarb.h
> +++ b/include/linux/vgaarb.h
> @@ -31,7 +31,6 @@ int vga_get(struct pci_dev *pdev, unsigned int rsrc, int interruptible);
>  void vga_put(struct pci_dev *pdev, unsigned int rsrc);
>  struct pci_dev *vga_default_device(void);
>  void vga_set_default_device(struct pci_dev *pdev);
> -int vga_remove_vgacon(struct pci_dev *pdev);
>  int vga_client_register(struct pci_dev *pdev,
>  		unsigned int (*set_decode)(void *data, bool state),
>  		void *data);
> @@ -55,10 +54,6 @@ static inline struct pci_dev *vga_default_device(void)
>  static inline void vga_set_default_device(struct pci_dev *pdev)
>  {
>  }
> -static inline int vga_remove_vgacon(struct pci_dev *pdev)
> -{
> -	return 0;
> -}
>  static inline int vga_client_register(struct pci_dev *pdev,
>  		unsigned int (*set_decode)(void *data, bool state),
>  		void *data)
> -- 
> 2.56.1
> 
