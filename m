Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268046;
	b=q+EF2jKnOUTdnN3zMHrIPBTWgPe4OV43omO5IWtWHyWd7UBgeOwPaMPq8xQBH6KvDTfm
	 htFs88l5m97L8kMlPIS5Z/n0X+vbEEIqb2/GCyXWGqho2RP60s0KHf+yVn7WZQ0N/DOKq
	 Ml58bQJQPORA/BvLhPJdAtGWx/kW+IXYmak2PwF6z5iY5aW+a4wxrptVgV/MEcGmeaBia
	 4Ast2Rqbblp4UODYcn0MPQvPOKzntTlC5t/jUc0AHBJi1OHKK5ZS0RsmHW5gQiMt7sWGk
	 S46UPlcLEHWo5h/2bQp4Fynz9bl8pZcIXfNyL+fvsX9poBVB7M2qjylD9x0+kKlyu5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268046;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LmQolexs2Bnq70aIgCNpnX9O6+KJEnrU3qunucv3x5A=;
	b=dekiUK+miZbxwYmQufMxyT9ldml8fmoB6681uzuzg36+2wJznRY0ymDH+iViZ0YPkUi1
	 5zN/Qt6TjHya80h5FkWuTU9IxQaRNfu7nzAIysaVw7Ugb3NDAyOtAm4SmpEO7aRutAftq
	 Rns0MsehiJjv1socAkvvHaPad54qINGWl5wfKMOlzixaEK95OhWdXAttmFPNYm/m9SH2L
	 2NYctYJykL2KnzUwsFE51m4iOXbKjTlNtbO+qMs98iXDQhTMxS72VJoutEHW4KvwzcjWt
	 euoA9QneHEw7PFSvAeMgFpuarSmQ7WH+jKvir68M3ztU06VcaBpWMaWPcSRS079wzRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ot0xFcWC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD741606A32C
	for <linux-hyperv@vger.kernel.org>; Mon, 14 Dec 2026 17:07:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ot0xFcWC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 458381F01564;
	Mon, 14 Dec 2026 17:07:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797268046;
	bh=LmQolexs2Bnq70aIgCNpnX9O6+KJEnrU3qunucv3x5A=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Ot0xFcWCj+yMGuOOe+JxAn0wPAWZOoJT3fD0EGzIQvA/KWg8jyVCHmVtdMJQsoyqV
	 REhuLiR8ttWFDrat78J72HCjtPNIMRcIM9wSWpdhxUo5pzGpSdkxRGSPPcIgbI+RID
	 lVZbDlyKglqJvHFNcga6CrwUr6GFNnjpHDKu8zE703bWpeM2wmCwTab2FiIqS7Xs6c
	 WME/4vdO2wx2ZpOIADqoR2xxGuHyIUphjwfkJMsCu9/yJfOXt2CwjWOY8sWJO15L/y
	 mIQIX/IJUUNkurbiJGhrErSgeS04OH/nQYocMZ1aRykvAr33S/qRZG2DqX/PX6cmG6
	 dPUMpcvoLvgrg==
Message-ID: <sashiko-outbox-269112@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND v2] mshv: add an ioctl to scrub partition state
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hamza Mahfooz" <hamza@kernel.org>, linux-hyperv@vger.kernel.org
In-Reply-To: <20261214164858.861149-1-hamza@kernel.org>
References: <20261214164858.861149-1-hamza@kernel.org>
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
Date: Mon, 14 Dec 2026 17:07:25 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mshv: keeping root_sched_blocked across scrub may hang
  MSHV_RUN_VP
- [Medium] mshv: user-triggerable WARN_ONCE in
  mshv_run_vp_with_root_scheduler()
- [Low] mshv: undocumented UAPI ioctl gap 0x08..0x0A for
  MSHV_SCRUB_PARTITION
--

commit a6d7d2a9c5de36ea87f28464ecec6b729954d0bb
Author: John Starks <jostarks@microsoft.com>

mshv: add an ioctl to scrub partition state

This patch adds the MSHV_SCRUB_PARTITION partition-fd ioctl to invoke
HVCALL_SCRUB_PARTITION while holding the partition and VP mutexes, and
tracks expected explicit suspend per VP in mshv_run_vp_with_root_scheduler(=
).

> diff --git a/drivers/hv/mshv_root_main.c b/drivers/hv/mshv_root_main.c
> index cc2cfce2aefdb..21419bca2d53e 100644
> --- a/drivers/hv/mshv_root_main.c
> +++ b/drivers/hv/mshv_root_main.c
> @@ -570,14 +570,14 @@ static long mshv_run_vp_with_root_scheduler(struct =
mshv_vp *vp)
>  				 * TODO: remove the warning once VP canceling
>  				 *	 is supported
>  				 */
> -				WARN_ONCE(atomic64_read(&vp->run.vp_signaled_count),
> +				WARN_ONCE(!vp->run.flags.explicit_suspend,
>  					  "%s: vp#%d: unexpected explicit suspend\n",
>  					  __func__, vp->vp_index);

[Severity: Medium]
Can userspace trigger this WARN_ONCE() directly, causing a panic on systems
with panic_on_warn=3D1?

mshv_passthru_hvcalls[] allows HVCALL_SET_VP_REGISTERS via MSHV_ROOT_HVCALL
without filtering register names.  After a VP has run once (clearing
explicit_suspend), userspace can set HV_REGISTER_EXPLICIT_SUSPEND and call
MSHV_RUN_VP to hit this warning.

It is also reachable after a failed MSHV_SCRUB_PARTITION if the hypervisor
leaves a VP suspended without rollback, since mshv_partition_ioctl_scrub()
skips setting explicit_suspend on error.  Could this use vp_warn_once() or
omit the warning?

[ ... ]

> @@ -1648,6 +1653,55 @@ mshv_partition_ioctl_initialize(struct mshv_partit=
ion *partition)
>  	return ret;
>  }
> =20
> +static int mshv_partition_ioctl_scrub(struct mshv_partition *partition)
> +{

[ ... ]

> +	/*
> +	 * Scrub clears intercept suspend and sets explicit suspend.
> +	 * Retain deferred waits and lifetime notification accounting.
> +	 */
> +	for (i =3D 0; i < MSHV_MAX_VPS; i++) {
> +		struct mshv_vp *vp =3D partition->pt_vp_array[i];
> +
> +		if (vp) {
> +			vp->run.flags.intercept_suspend =3D 0;
> +			vp->run.flags.explicit_suspend =3D 1;
> +		}
> +	}

[Severity: Medium]
Does retaining vp->run.flags.root_sched_blocked across a scrub risk hanging
the next MSHV_RUN_VP?

Under HV_SCHEDULER_TYPE_ROOT, a halted VP enters mshv_vp_wait_for_hv_kick()
with root_sched_blocked set.  When userspace signals that thread to stop it
before calling MSHV_SCRUB_PARTITION, wait_event_interruptible() returns
-EINTR with root_sched_blocked still 1 and kicked_by_hv 0.

On the subsequent MSHV_RUN_VP, mshv_run_vp_with_root_scheduler() checks
root_sched_blocked and blocks in mshv_vp_wait_for_hv_kick() before the
dispatch loop, so mshv_vp_clear_explicit_suspend() never runs.  Unless
HVCALL_SCRUB_PARTITION unconditionally clears the blocked state and sends a
SynIC kick while setting explicit suspend, MSHV_RUN_VP will hang until
signaled (especially on arm64 where mshv_vp_interrupt_pending() is 0).

[ ... ]

> diff --git a/include/uapi/linux/mshv.h b/include/uapi/linux/mshv.h
> index 32ff92b6342b2..7681e3c73a7ad 100644
> --- a/include/uapi/linux/mshv.h
> +++ b/include/uapi/linux/mshv.h
> @@ -255,6 +255,17 @@ struct mshv_root_hvcall {
>  /* Generic hypercall */
>  #define MSHV_ROOT_HVCALL		_IOWR(MSHV_IOCTL, 0x07, struct mshv_root_hvcal=
l)
> =20
> +/*
> + * Scrub a partition's guest state; takes no arguments.
> + * Stop all VP run threads first: a busy VP causes -EBUSY without issuing
> + * the hypercall. On success, the VPs are explicitly suspended.
> + *
> + * Kernel resource registrations and VP fd/mmap lifetimes are preserved.
> + * Userspace must quiesce its devices and restore guest execution state.
> + * Failure does not imply successful reset or guaranteed rollback.
> + */
> +#define MSHV_SCRUB_PARTITION	_IO(MSHV_IOCTL, 0x0B)

[Severity: Low]
Is the gap between 0x07 (MSHV_ROOT_HVCALL) and 0x0B intentional?  The header
comment specifies monotonically increasing per-fd ioctl numbers, so this
should either use 0x08 or document 0x08..0x0A as reserved to avoid future
ABI collisions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214164858.8611=
49-1-hamza@kernel.org?part=3D1
