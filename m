Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798776320;
	b=CyA7sCZG85h/8EBjlAUw44h02if09ZA7z8GbfXjcQk1RXobj/4l5N42o5YPA1GKdMTNB
	 pvp2NCBZKd5tVEiuD2Ny5wyuPEYZtllhAmq3KVlAcQcIYGNg3KrEtMhdgAxtDgt8/WOca
	 3PYaqAyVhaw6xcEX+18bMkrQpoCP6Th60ajlIZCi+1nIPW3p9HrQUZFfWb9rXDBLxKuLK
	 uCyhttmwspVOHPGLFFyq0yEDNW9C3NdMnSn8mfKWOImbhw+RXvzATqo8KNCeIMVp3g4MJ
	 XacOXmGJrqAGZtKQPLYFcjaha1ihsZv49Quixo35Bk0wxTcl4P+Cy0/a2pa4kwe0uPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798776320;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Message-ID:
	 In-Reply-To:References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Priority:Importance:X-Mailer:
	 X-Originating-Client:X-MBO-RS-META:X-MBO-RS-ID;
	bh=ZvJw/WE7KFenmh+cRa2Flv0+pfu/ytOzm3t2A/famng=;
	b=tu325iWe+QyyuSJiIh5rTf8Mk9bxUs1XhvqxvLZi04TYI5OiPcZlMMehrst/vkTAX8sT
	 ViPzicWa53cCoS/ywKau2D4r9vG0WRtvUBCmgK4lSbX1lMMKJ+4+nZ5vGVn3DVc34Ksqy
	 UkpFSG9YO7RuNs40pNlhvfKZqMOaTP8hWdoM6ABYJNettImQ2f8YsTDyv0lWLn1qJ23UE
	 lrRHBgg7yXrSemdFnmwF/0ZqWyJ10I4Vpo5X5taGCF22gU+wHLXaMwfT9viJ8izi3ntZ/
	 HfvNGTtDjyf7F/XbUzSsW95/sfCmX0TgUIedXVKX6ySXKQiuj8a+JhjgcecGASO1oOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=kfSiBP2W;
	arc=none smtp.remote-ip=80.241.56.152
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0611E606A31F;
	Fri,  1 Jan 2027 04:05:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0611E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=kfSiBP2W
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4k0qw46p2lzKnDB;
	Fri, 01 Jan 2027 05:05:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1798776308;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZvJw/WE7KFenmh+cRa2Flv0+pfu/ytOzm3t2A/famng=;
	b=kfSiBP2WU5gSyjcRkxIOWoOFHM/8v9bn+sT5x5zHwNpssPDalrr/XCx6sZvfiR+Fp/ddwb
	5sPirPWDRlkvln5654EQQkvnRne0I4ml03kP5/QFh88DBLKAlgxSL0F6CroZ8sE3DqpMd3
	o9ODSipU/DMpU1gm5CUrIEaEQQoo3Ev4m9SNapSGmZaymKdSNV9IX6hKNymHLQtZzoyB2J
	tbH7nEDGco5q0KVT+EtVUXnUmzpPUOkb+C54QPqxBZ9zEQKKaOJaVs17XDEMVvbrZsw0ce
	Z+HL2SHXfxUuiSuR4hgiJl5LORXMnKOa2360Tk5fys12upCR4ZBTTeiNnVdrOA==
Date: Thu, 31 Dec 2026 20:05:07 -0800 (PST)
From: Roman Kisel <vdso@mailbox.org>
To: Hardik Garg <hargar@linux.microsoft.com>
Cc: Naman Jain <namjain@linux.microsoft.com>,
	Hamza Mahfooz <hamza@kernel.org>, Wei Liu <wei.liu@kernel.org>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Saurabh Sengar <ssengar@linux.microsoft.com>,
	Allen Pais <apais@linux.microsoft.com>,
	Michael Kelley <mhklinux@outlook.com>, linux-hyperv@vger.kernel.org,
	linux-kernel@vger.kernel.org, Dexuan Cui <decui@microsoft.com>
Message-ID: <2041653486.264766.1798776307596@app.mailbox.org>
In-Reply-To: <20261230055639.757132-1-hargar@linux.microsoft.com>
References: <20261230055639.757132-1-hargar@linux.microsoft.com>
Subject: Re: [PATCH v2] mshv_vtl: Set up the register page on all CPUs or
 none
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Priority: 3
Importance: Normal
X-Mailer: Open-Xchange Mailer v8.54.538
X-Originating-Client: open-xchange-appsuite
X-MBO-RS-META: cna36hm3qyckbt8eibxom3gigydkzuxf
X-MBO-RS-ID: 6ff79ad87c72f24b0cb


> On 12/29/2026 9:56 PM PST Hardik Garg <hargar@linux.microsoft.com> wrote:
> 
>  
> When the hypervisor provides the intercept page, mshv_vtl_alloc_context()
> sets up a register page on each CPU as it comes online. If allocating or
> enabling the page fails, it only warns, and the CPU comes online without
> a register page. The global mshv_has_reg_page is set as soon as setup
> succeeds on any CPU, and MSHV_CAP_REGISTER_PAGE returns it to user
> space. User space checks the capability once and then maps the register
> page of every CPU, so it gets SIGBUS on a CPU without one. Commit
> 874194a8de75 ("mshv_vtl: Check per-CPU register page before mmap")
> turned the NULL pointer dereference on that path into SIGBUS, but the
> capability still reports a register page that a CPU does not have.
> 
> Decide once whether the register page is used, and then require it on
> every CPU:
> 
> - Allocate the register pages of all possible CPUs up front with
>   vzalloc(), so that a CPU coming online only has to enable its page.
> - Some hypervisors reject HV_X64_REGISTER_REG_PAGE even though they
>   provide the intercept page, and user space can do without it. Support
>   does not depend on the CPU, so try to enable the page on the CPU
>   running the driver init. If that fails, free the pages and run without
>   them.
> - Otherwise, fail the online of any CPU whose register page cannot be
>   enabled, which fails the driver init for the CPUs online at that time.
>   Log the error with pr_err() instead of WARN(), as it comes from the
>   hypervisor, not from a kernel bug.
> 
> Replace mshv_has_reg_page with a check of the page allocation, which is
> made before the hotplug state is set up and does not change after that.
> As before, the register pages are not freed when the driver is removed,
> as nothing disables their overlays.
> 
> Fixes: 7bfe3b8ea6e3 ("Drivers: hv: Introduce mshv_vtl driver")
> Reported-by: Michael Kelley <mhklinux@outlook.com>
> Closes: https://lore.kernel.org/all/SN6PR02MB4157E82658A24F00691EEC8BD4832@SN6PR02MB4157.namprd02.prod.outlook.com/
> Link: https://lore.kernel.org/linux-hyperv/SN6PR02MB4157CF364DA2C0CC657A6DCBD450A@SN6PR02MB4157.namprd02.prod.outlook.com/
> Suggested-by: Michael Kelley <mhklinux@outlook.com>
> Signed-off-by: Hardik Garg <hargar@linux.microsoft.com>

Hi Hardik,

LGTM.

Reviewed-by: Roman Kisel <vdso@mailbox.org>

> ---
> Changes in v2:
> - Allocate the register pages of all possible CPUs up front with
>   vzalloc() and enable them from the existing hotplug state, instead of
>   allocating them per CPU from a separate hotplug state (Michael).
> - Probe the register page once during driver init and run without it
>   if the hypervisor rejects it. After that, fail the CPU online instead
>   of falling back. This removes the per-CPU state tracking, the teardown
>   callback and the RCU and acquire/release ordering (Michael).
> - Keep the comment that CPU hotplug is not supported in VTL2 (Michael).
> - Change the subject to match the new approach.
> - Drop Naman's Acked-by, as the patch was reworked.
> - Rebase on hyperv-next.
> 
> v1: https://lore.kernel.org/all/20261214213358.547122-1-hargar@linux.microsoft.com/
> 
>  drivers/hv/mshv_vtl_main.c | 82 +++++++++++++++++++++++++++-----------
>  1 file changed, 59 insertions(+), 23 deletions(-)
> 
> diff --git a/drivers/hv/mshv_vtl_main.c b/drivers/hv/mshv_vtl_main.c
> index b71e441308f0..c4651d7cb235 100644
> --- a/drivers/hv/mshv_vtl_main.c
> +++ b/drivers/hv/mshv_vtl_main.c
> @@ -55,7 +55,12 @@ static wait_queue_head_t fd_wait_queue;
>  static bool has_message;
>  static struct eventfd_ctx *flag_eventfds[HV_EVENT_FLAGS_COUNT];
>  static DEFINE_MUTEX(flag_lock);
> -static bool __read_mostly mshv_has_reg_page;
> +
> +/*
> + * Register pages of all possible CPUs, or NULL if the register page is not
> + * used. Never freed, as nothing disables the hypervisor overlays on them.
> + */
> +static void *mshv_vtl_reg_pages __read_mostly;
>  
>  /* hvcall code is of type u16, allocate a bitmap of size (1 << 16) to accommodate it */
>  #define MAX_BITMAP_SIZE ((U16_MAX + 1) / 8)
> @@ -86,7 +91,6 @@ struct mshv_vtl {
>  
>  struct mshv_vtl_per_cpu {
>  	struct mshv_vtl_run *run;
> -	struct page *reg_page;
>  };
>  
>  /* SYNIC_OVERLAY_PAGE_MSR - internal, identical to hv_synic_simp */
> @@ -164,7 +168,7 @@ mshv_ioctl_check_extension(void __user *user_arg)
>  	case MSHV_CAP_CORE_API_STABLE:
>  		return 0;
>  	case MSHV_CAP_REGISTER_PAGE:
> -		return mshv_has_reg_page;
> +		return !!mshv_vtl_reg_pages;
>  	case MSHV_CAP_VTL_RETURN_ACTION:
>  		return mshv_vsm_capabilities.return_action_available;
>  	case MSHV_CAP_DR6_SHARED:
> @@ -216,35 +220,53 @@ static struct mshv_vtl_run *mshv_vtl_cpu_run(int cpu)
>  
>  static struct page *mshv_vtl_cpu_reg_page(int cpu)
>  {
> -	return *per_cpu_ptr(&mshv_vtl_per_cpu.reg_page, cpu);
> +	return vmalloc_to_page(mshv_vtl_reg_pages + cpu * PAGE_SIZE);
>  }
>  
> -static void mshv_vtl_configure_reg_page(struct mshv_vtl_per_cpu *per_cpu)
> +/* Enable @reg_page as the register page of the current CPU. */
> +static int mshv_vtl_configure_reg_page(struct page *reg_page)
>  {
>  	struct hv_register_assoc reg_assoc = {};
>  	union hv_synic_overlay_page_msr overlay = {};
> -	struct page *reg_page;
> -
> -	reg_page = alloc_page(GFP_KERNEL | __GFP_ZERO | __GFP_RETRY_MAYFAIL);
> -	if (!reg_page) {
> -		WARN(1, "failed to allocate register page\n");
> -		return;
> -	}
>  
>  	overlay.enabled = 1;
>  	overlay.pfn = page_to_hvpfn(reg_page);
>  	reg_assoc.name = HV_X64_REGISTER_REG_PAGE;
>  	reg_assoc.value.reg64 = overlay.as_uint64;
>  
> -	if (hv_call_set_vp_registers(HV_VP_INDEX_SELF, HV_PARTITION_ID_SELF,
> -				     1, input_vtl_zero, &reg_assoc)) {
> -		WARN(1, "failed to setup register page\n");
> -		__free_page(reg_page);
> -		return;
> +	return hv_call_set_vp_registers(HV_VP_INDEX_SELF, HV_PARTITION_ID_SELF,
> +					1, input_vtl_zero, &reg_assoc);
> +}
> +
> +static int mshv_vtl_setup_reg_pages(void)
> +{
> +	void *reg_pages;
> +	int cpu, ret;
> +
> +	/* Each page is mapped to user space on its own, so use PAGE_SIZE. */
> +	reg_pages = vzalloc(array_size(nr_cpu_ids, PAGE_SIZE));
> +	if (!reg_pages)
> +		return -ENOMEM;
> +
> +	/*
> +	 * Some hypervisors reject the register page even though they provide
> +	 * the intercept page, and user space can do without it. Support does
> +	 * not depend on the CPU, so try it on this one and use the register
> +	 * page on all CPUs or none.
> +	 */
> +	cpu = get_cpu();
> +	ret = mshv_vtl_configure_reg_page(vmalloc_to_page(reg_pages +
> +							  cpu * PAGE_SIZE));
> +	put_cpu();
> +	if (ret) {
> +		pr_info("%s: register page not available: %d\n", __func__, ret);
> +		vfree(reg_pages);
> +		return 0;
>  	}
>  
> -	per_cpu->reg_page = reg_page;
> -	mshv_has_reg_page = true;
> +	mshv_vtl_reg_pages = reg_pages;
> +
> +	return 0;
>  }
>  
>  static void mshv_vtl_synic_enable_regs(unsigned int cpu)
> @@ -342,14 +364,22 @@ static void mshv_vtl_vmbus_isr(void)
>  static int mshv_vtl_alloc_context(unsigned int cpu)
>  {
>  	struct mshv_vtl_per_cpu *per_cpu = this_cpu_ptr(&mshv_vtl_per_cpu);
> +	int ret;
> +
> +	/* Once the register page is in use, no CPU may come online without it. */
> +	if (mshv_vtl_reg_pages) {
> +		ret = mshv_vtl_configure_reg_page(mshv_vtl_cpu_reg_page(cpu));
> +		if (ret) {
> +			pr_err("%s: CPU %u: failed to set up register page: %d\n",
> +			       __func__, cpu, ret);
> +			return ret;
> +		}
> +	}
>  
>  	per_cpu->run = (struct mshv_vtl_run *)__get_free_page(GFP_KERNEL | __GFP_ZERO);
>  	if (!per_cpu->run)
>  		return -ENOMEM;
>  
> -	if (mshv_vsm_capabilities.intercept_page_available)
> -		mshv_vtl_configure_reg_page(per_cpu);
> -
>  	mshv_vtl_synic_enable_regs(cpu);
>  
>  	return 0;
> @@ -361,6 +391,12 @@ static int hv_vtl_setup_synic(void)
>  {
>  	int ret;
>  
> +	if (mshv_vsm_capabilities.intercept_page_available) {
> +		ret = mshv_vtl_setup_reg_pages();
> +		if (ret)
> +			return ret;
> +	}
> +
>  	/* Use our isr to first filter out packets destined for userspace */
>  	hv_setup_vmbus_handler(mshv_vtl_vmbus_isr);
>  
> @@ -926,7 +962,7 @@ static vm_fault_t mshv_vtl_fault(struct vm_fault *vmf)
>  	if (real_off == MSHV_RUN_PAGE_OFFSET) {
>  		page = virt_to_page(mshv_vtl_cpu_run(cpu));
>  	} else if (real_off == MSHV_REG_PAGE_OFFSET) {
> -		if (!mshv_has_reg_page)
> +		if (!mshv_vtl_reg_pages)
>  			return VM_FAULT_SIGBUS;
>  		page = mshv_vtl_cpu_reg_page(cpu);
>  	} else {
> 
> base-commit: 155cc39c019b5f0a2dbc85601064e09a920129c2
> -- 
> 2.34.1
