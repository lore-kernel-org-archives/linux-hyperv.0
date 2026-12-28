Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453447;
	b=qN86sXfmcYaO/nI3E3Q8K4GhNt1JQTqL4PytR9w1/Loodhj6P7kDlPU349Ee56oLz00N
	 Of4weP7JaG09GUQ3W/bjSmWwI2kpmpR/S88Jip9gWB/uE2Ozq219TRJ7MFm/wr9D31H8E
	 iALMdQ0ADzUXWQXdCc+C79uiIFbje+kNZ4IJhnp2Fj4y1yJTBefL9vn9t+Jwrn6lWVAi3
	 ej0g0cYso5J6+puenjIl5JwJ3YZ8o/oqZeGbYkEOHJFS+NCeJOJqTXzRIHpPrCYzYKWRL
	 F/bXcQvOiOfz79s3etwIPfwXAXDcjbwsOl2Q4vwV2QiGaWrLtMPvoYreFxOl/06NyFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453447;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iavj9rcAqAYcrxXUB/S3o2E2I5qV0/2MyO+0ud+OUqA=;
	b=m6KFKjr1wUg8gJ7/dbwqR7UklM+Egbc9+t2ENG+J90nQ1ENo2jtR7L3Derz9p8aVTAF4
	 m8nfrwVS0mZpsO53IoUzI/IlqkNSMsRbceQN+oWiva45PLTTY44oCx+gIzeAHQJ/4Vrt1
	 Cz4/058jIq5tGi21m6FKR2n99wqQxR8msTi275HAI6dqEot3rVsFTztD5C+i3o1uxgQod
	 Iawj54Y1l7UPXtdkZPgZKEkXQPv0E3K7LK7H6oC0KP94dPiVD/3Nsn8ut+ISYTcZGYrFS
	 Es3v6oHBjKQRXWzZSibdLx2YJRCSHfWR9KxirFhNvAO+PRVQtewlTVYOCJ+0c5Z/lSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FQiFv6Pk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A178606A31F
	for <linux-hyperv@vger.kernel.org>; Mon, 28 Dec 2026 10:24:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FQiFv6Pk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A44711F000D9;
	Mon, 28 Dec 2026 10:24:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798453446;
	bh=iavj9rcAqAYcrxXUB/S3o2E2I5qV0/2MyO+0ud+OUqA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=FQiFv6Pk/YaAiluVK9w1rfG9hpNXhFVcYAH1+mobfmmXoROJVwnwOKzqClNN6HP76
	 Bgx2rXwTatMUzi/BX74Yd809zLXEpICgAgOVCnsGdfhM5vQmDBNw1bUWWr2tuCoDBo
	 l+nVfi+pi6ncmXkSEAOZBv19vLKfgbVP5J++vJYfPjyM3z9LdE5Rjco60h93KWBTKw
	 lIVczc8NdYlnGBSSlJSxG1RAuAJgosqEq6zb10q2HHgO01Lvabf/8xAbL6C/zQszAz
	 nnkUMvYBY/HRWjDwli+HQbHCXqdsDzFEDiLbbfXn3Z1+0ybpFM7tTGxe30XkU5VFi2
	 G/ELhfqijA9Qw==
Message-ID: <sashiko-outbox-290213@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 04/13] mshv: reject /dev/mshv opens until
 initialization completes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wei Hu" <weh@linux.microsoft.com>, linux-hyperv@vger.kernel.org
In-Reply-To: <20261228101345.4087506-5-weh@linux.microsoft.com>
References: <20261026141512.2987985-1-weh@linux.microsoft.com>
 <20261228101345.4087506-1-weh@linux.microsoft.com>
 <20261228101345.4087506-5-weh@linux.microsoft.com>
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
Date: Mon, 28 Dec 2026 10:24:06 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] hv: mshv: UAF of mshv_dev_fops and module on init failure
  during open()
- [Medium] hv: mshv: early misc_register() and -EAGAIN break blocking
  open(2)
- [Low] hv: mshv: dead mshv_ready clear in exit and inaccurate commit
  message
--

commit b1698923dbfcef759fc9a7876ab301dbd0425f13
Author: Wei Hu <weh@linux.microsoft.com>

mshv: reject /dev/mshv opens until initialization completes

This commit adds a readiness flag published with release/acquire
semantics so mshv_dev_open() returns -EAGAIN until
mshv_parent_partition_init() finishes and during teardown.

> diff --git a/drivers/hv/mshv_root_main.c b/drivers/hv/mshv_root_main.c
> index 5230f517d8f00..f7ee3097d9e05 100644
> --- a/drivers/hv/mshv_root_main.c
> +++ b/drivers/hv/mshv_root_main.c

[ ... ]

> @@ -2472,7 +2474,8 @@ static long mshv_dev_ioctl(struct file *filp, unsig=
ned int ioctl,
>  static int
>  mshv_dev_open(struct inode *inode, struct file *filp)
>  {
> -	return 0;
> +	/* Pairs with init's release after all device state is ready. */
> +	return smp_load_acquire(&mshv_ready) ? 0 : -EAGAIN;
>  }

[Severity: Medium]
Can returning -EAGAIN from mshv_dev_open() still leave a use-after-free of
mshv_dev_fops and struct module if mshv_parent_partition_init() fails?

Because misc_register(&mshv_dev) runs early during MODULE_STATE_COMING, a
concurrent open() can pass try_module_get(THIS_MODULE) in misc_open(),
install mshv_dev_fops on file->f_op, and release misc_mtx before
do_dentry_open() drops the reference:

CPU0                                CPU1
do_init_module()
  mshv_parent_partition_init()
    misc_register(&mshv_dev)
                                    do_dentry_open()
                                      misc_open()
                                        fops_get(mshv_dev_fops)
                                        replace_fops(file, ...)
                                        mshv_dev_open() -> -EAGAIN
                                        mutex_unlock(&misc_mtx)
    /* later init step fails */
    misc_deregister(&mshv_dev)
  free_module(mod)
                                      fops_put(f->f_op)  <-- use-after-free

do_init_module() frees the module on init failure without waiting for
module_refcount(mod) to reach zero, so fops_put() reads freed
mshv_dev_fops->owner and decrements refcnt in freed struct module memory.

[Severity: Medium]
Does returning -EAGAIN here break blocking open(2) callers on /dev/mshv?

misc_register(&mshv_dev) creates /dev/mshv and emits KOBJ_ADD before
initialization finishes, so a VMM or service reacting to device arrival
with a blocking open() without O_NONBLOCK can fail unexpectedly with
-EAGAIN.

Every init helper that takes mshv_dev.this_device only uses it for dev_*()
logging.  Using pr_*() during init and moving misc_register(&mshv_dev) to
the end of mshv_parent_partition_init() avoids both the spurious -EAGAIN
and the init-failure race without needing mshv_ready.

[ ... ]

> @@ -2753,6 +2758,7 @@ static int __init mshv_parent_partition_init(void)
> =20
>  static void __exit mshv_parent_partition_exit(void)
>  {
> +	WRITE_ONCE(mshv_ready, false);
>  	hv_setup_mshv_handler(NULL);
>  	mshv_port_table_fini();
>  	mshv_debugfs_exit();

[Severity: Low]
Can clearing mshv_ready in mshv_parent_partition_exit() ever be observed by
mshv_dev_open()?

When built as a module, delete_module() -> try_stop_module() sets
MODULE_STATE_GOING before calling mshv_parent_partition_exit(), so
misc_open() fails try_module_get(THIS_MODULE) with -ENODEV before
mshv_dev_open() is reached; when built-in, __exit never runs.

This also contradicts the commit message claim that mshv_dev_open() returns
-EAGAIN during teardown.  In addition, the commit message says debugfs
initialization uses mshv_dev's struct device, but mshv_debugfs_init() takes
no struct device argument.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228101345.4087=
506-1-weh@linux.microsoft.com?part=3D4
