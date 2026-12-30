Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798610883;
	b=JksdqRMkYnUXvtZ5fO6dyAU6ofGWpmFYJNyzKxRMqkWs7PTH8DoKjYZj5/qE5VhPEVvF
	 ySSsZ44ImNseXvGz5uuLC1gM8c46XJnubIs2EupFvESCdQCllkF83hXk9XmlTb01ABxlo
	 CP9Wnrhf+RZXFkGQDddlPvtbN/xSIw2kH5IjEgw02R+tQdd0A+vVhrhaI21t9zMxuE8Tz
	 wg6DcV2zUWBVeir5IVQ9Zy2KEqSiBzIey2ZHslD0lqJ8ITAWrlSli6zl7DtoMMGt9JpuG
	 wmi4jjY8ArLmcteR68A6uC1LblJoD5rq9AaoaE/uDant8z7dg4ZmkfgAYrAzJC6RvCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798610883;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+mf3Ico7fBVfqwFYFqrVkd0bPXYwh5hbqhtgG4Nvav0=;
	b=FIkXXZXIb5T0UeCluiWVydBbq41k0YLayQ8adi6SeILJxwASN2XLfL7U4t6H071SOCrl
	 I8HCK8ym/N1sUJls+8lq4EnoTiAGaPKqAgrpAkTuiF46zLSfVZtjUq/YmcWqK9KGqOOwE
	 exSL+yS6+xq61n4wgzJSl7NX0DCs3IqpmM01Fg8aTwzWSX8O3I0CuZ/K2NAR1QXWvC78v
	 kw6g0GrJud1eL+nlSgfSsTnHZpcWfIS7GrIcVQdgbSBfXoR3lxhl5tWW3PCqKx0lM578H
	 NKN8IurdJE22pX1g1iD0+5G1SZKMf0pf8ewF7Nw1/ooZqufT/TWNnBkOEgmm+PxJ8BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ed7BBilZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A438606A31F
	for <linux-hyperv@vger.kernel.org>; Wed, 30 Dec 2026 06:08:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ed7BBilZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2C301F000D9;
	Wed, 30 Dec 2026 06:08:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798610883;
	bh=+mf3Ico7fBVfqwFYFqrVkd0bPXYwh5hbqhtgG4Nvav0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ed7BBilZSF2AF2r51x46Wtc+sQS9HXtAtD+WBTSEjRxzgQ7D0U59vZB6VvXB8Qqaa
	 tEF0cP1bohrKUnw44ttGagjJgNwkMfvFo/JUIUkbye8UbkceELj5bJTtsDNgID2a80
	 5AzJeOC4nsW8N8Tan/nLHfH5Ihnkbc8pOrSEP+rrFiCUeqKe0QE+pEMKMI4pNYpBr0
	 jwV4nBCZePgVCF+APCZS+xNBg6Mq6GSfDbS/9lvaYb0Lp8/OSuAIDOQVqYF7Qw+SWC
	 ZJfQHAfgIEGAYip6KNZmtA0XP8d3smfAwtzsnxaQjkf3+m1b5ujgFS5xJlgGU8Jrop
	 XGxaXW8OK05+w==
Message-ID: <sashiko-outbox-292336@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] mshv_vtl: Set up the register page on all CPUs or
 none
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hardik Garg" <hargar@linux.microsoft.com>
Cc: linux-hyperv@vger.kernel.org
In-Reply-To: <20261230055639.757132-1-hargar@linux.microsoft.com>
References: <20261230055639.757132-1-hargar@linux.microsoft.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 06:08:02 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mshv_vtl: leak of mshv_vtl_reg_pages on init failure or
  module unload
- [Medium] mshv_vtl: race between misc_register() and reg_pages setup
- [Low] mshv_vtl: mshv_vtl_fault() maps unconfigured reg page on CPU
  online
--

commit dbd30489fc7b638aac71b2e27f76dac1f052dd2a
Author: Hardik Garg <hargar@linux.microsoft.com>

mshv_vtl: Set up the register page on all CPUs or none

This commit pre-allocates the register pages for all possible CPUs with
vzalloc(), probes support once on the init CPU, and fails CPU online if
enabling the register page fails on any other CPU.

Link: https://lore.kernel.org/linux-hyperv/SN6PR02MB4157CF364DA2C0CC657A6DC=
BD450A@SN6PR02MB4157.namprd02.prod.outlook.com/

> diff --git a/drivers/hv/mshv_vtl_main.c b/drivers/hv/mshv_vtl_main.c
> index b71e441308f0b..c4651d7cb235e 100644
> --- a/drivers/hv/mshv_vtl_main.c
> +++ b/drivers/hv/mshv_vtl_main.c

[ ... ]

> @@ -216,35 +220,53 @@ static struct mshv_vtl_run *mshv_vtl_cpu_run(int cp=
u)

[ ... ]

> +	mshv_vtl_reg_pages =3D reg_pages;
> +
> +	return 0;
>  }

[Severity: Medium]
Can publishing mshv_vtl_reg_pages here race with concurrent /dev/mshv users
during module init?

mshv_vtl_init() registers mshv_dev before calling hv_vtl_setup_synic(), so
userspace can already open /dev/mshv while mshv_vtl_setup_reg_pages() and
cpuhp_setup_state() are still running:

CPU0 (modprobe)                   CPU1 (/dev/mshv user)
mshv_vtl_init()
  misc_register(&mshv_dev)
  hv_vtl_setup_synic()
    mshv_vtl_setup_reg_pages()
      mshv_vtl_reg_pages =3D ...
                                  mshv_ioctl_check_extension()
                                    return !!mshv_vtl_reg_pages  (1)
                                  mshv_vtl_fault()  /* CPU2 reg page */
                                    mshv_vtl_cpu_reg_page(2)
                                      <-- maps unconfigured page
    cpuhp_setup_state()
      ...

Besides the plain write/read data race on mshv_vtl_reg_pages (which can also
make MSHV_CAP_REGISTER_PAGE return 0 before the store), mshv_vtl_fault() can
map an unconfigured RAM page for another online CPU before
mshv_vtl_alloc_context() enables its overlay, even if cpuhp_setup_state()
subsequently fails.  Registering mshv_dev after hv_vtl_setup_synic()
completes would avoid this race.

[ ... ]

> @@ -361,6 +391,12 @@ static int hv_vtl_setup_synic(void)
>  {
>  	int ret;
> =20
> +	if (mshv_vsm_capabilities.intercept_page_available) {
> +		ret =3D mshv_vtl_setup_reg_pages();
> +		if (ret)
> +			return ret;
> +	}
> +
>  	/* Use our isr to first filter out packets destined for userspace */
>  	hv_setup_vmbus_handler(mshv_vtl_vmbus_isr);

[Severity: Medium]
Does this leak mshv_vtl_reg_pages if driver initialization fails after
mshv_vtl_setup_reg_pages() or if the module is unloaded?

If cpuhp_setup_state() fails (including the new error path when
mshv_vtl_configure_reg_page() fails on another CPU), if a later step in
mshv_vtl_init() fails, or when the tristate module is unloaded via
mshv_vtl_exit() -> hv_vtl_remove_synic(), nothing disables the
HV_X64_REGISTER_REG_PAGE overlays or frees mshv_vtl_reg_pages.  This
permanently leaks nr_cpu_ids * PAGE_SIZE of RAM and vmalloc space on each
failed load or unload.  Disabling the overlays in a cpuhp teardown callback
and calling vfree(mshv_vtl_reg_pages) on error unwind and in
hv_vtl_remove_synic() would avoid the leak.

[ ... ]

> @@ -926,7 +962,7 @@ static vm_fault_t mshv_vtl_fault(struct vm_fault *vmf)
>  	if (real_off =3D=3D MSHV_RUN_PAGE_OFFSET) {
>  		page =3D virt_to_page(mshv_vtl_cpu_run(cpu));
>  	} else if (real_off =3D=3D MSHV_REG_PAGE_OFFSET) {
> -		if (!mshv_has_reg_page)
> +		if (!mshv_vtl_reg_pages)
>  			return VM_FAULT_SIGBUS;
>  		page =3D mshv_vtl_cpu_reg_page(cpu);
>  	} else {

[Severity: Low]
Can mshv_vtl_fault() now map an unconfigured register page while a CPU is
coming online?

On x86_64, start_secondary() calls set_cpu_online() before
CPUHP_AP_ONLINE_DYN runs mshv_vtl_alloc_context():

CPU0 (/dev/mshv user)             CPU1 (coming online)
                                  start_secondary()
                                    set_cpu_online(1, true)
mshv_vtl_fault()
  cpu_online(1) =3D=3D true
  mshv_vtl_cpu_reg_page(1)
    <-- maps unconfigured page
                                  ...
                                  mshv_vtl_alloc_context()
                                    mshv_vtl_configure_reg_page()

Previously per_cpu->reg_page stayed NULL until mshv_vtl_configure_reg_page()
succeeded, returning VM_FAULT_SIGBUS in that window.  Now mshv_vtl_fault()
maps the pre-allocated plain RAM page before its overlay is enabled, even if
mshv_vtl_configure_reg_page() then fails and rolls back CPU online.  Holding
cpus_read_lock() or gating on cpu_active(cpu) would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230055639.7571=
32-1-hargar@linux.microsoft.com?part=3D1
