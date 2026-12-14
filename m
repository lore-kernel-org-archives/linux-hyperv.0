Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267099;
	b=tmNBcKAsCvTf7fMSEr8N4VnvyxnOEewsG9xb8SlQ90s94cLygVEKeo5DP53ckMGDbxcf
	 EiJk65o/11aNEQFaKUg+Gase6dwG36M8zqbIqB6oZRPGdUUmsy5NMWyD2jEiArc0wSGY9
	 cWKsqJ9Ki7z3gF1mFiy9jq66mKcsHg9Hp/+WPKE6sxMvU/LRAcQ4gqKwOoL0QPYjlsmXM
	 lLI3fYCM7tkdI8/xAGgNqxvXw8SIryg1oNqyHlOPMrStDrikpHuON07VhsdqMm5lI+rJ/
	 NNhxE/qh9a8agfYZcEJTqgEVsecH59+nFf6TU9FuF3WBMKpPiT96AyVaLqrx3QLV8rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267099;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Xe9YL8abYSL9HXetUtZPVE9obz6vwQ1A81OPErCjEKw=;
	b=QuTNeQG+j+fD1Kzn1Tfj6H/jnh5I0mJVgtIF3m/MycewuiWvAeV7nTLFBW/2vK22rxOO
	 bE1C+2zx9UDeSL/GljOgV5mvQbjqqFhQjkLqshUjCfdx6D1JfeJ7lNpIBSuG1qlBcOYzN
	 7EpgMnw8xSKb6M7Pg4QptiApQKO49tfDQQYbv4WXo7kXWoXsqJh2If3t5j8tMbLw5PVKK
	 las2LR1lbldNHUJQxEtky6u1bNqFeFbOJnIh2DqYxOUv9AHIihXweSgXi5etKWcXAUGrN
	 5tmOhG35DsmMvNdz2/nReFc8/IOpeBio7CQxXj9QAXs/gyRJHYXVuqLzSiD7BbufoVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PoqukWYv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C1ED606A31D;
	Mon, 14 Dec 2026 16:51:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PoqukWYv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E68B1F00936;
	Mon, 14 Dec 2026 16:51:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797267099;
	bh=Xe9YL8abYSL9HXetUtZPVE9obz6vwQ1A81OPErCjEKw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PoqukWYvE3TaqF/+x1iQULb736axIosLzP4O1ZYvRWicJyOJDgkucBumKOFke5ls0
	 /vQz98nc892gyleziUJlPXhCu6avCiCJ1p5czMaYPd+Yfymv4kRKo26Q/ZNsZtttYd
	 rRP6F4ye7bn2EuEdFjwyMjYvCif/L2UlGWBNt0JiqzCvIRGFptKwZke2jDYNKYmyyo
	 vpQQ1dOgyieBPjGbu/oImUCZ/8Jthy8VhaeRNJxMmregxQHHU7vgipm3Hce2oMHLsP
	 PmurQeykGxBa+BDKVCjdR4XGdHtJ5KDfNhBdI4drSWFMg55/DhU35XGOEZ7xKiVtEg
	 PtQtI/P2TroYQ==
Date: Mon, 14 Dec 2026 11:51:32 -0500
From: Hamza Mahfooz <hamza@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: linux-hyperv@vger.kernel.org
Subject: Re: [PATCH v2] mshv: add an ioctl to scrub partition state
Message-ID: <8043cbb8-bf96-4972-b519-fc62adfa8c50-hamza@kernel.org>
References: <20261214162630.852508-1-hamza@kernel.org>
 <sashiko-outbox-269031@kernel.org>
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-269031@kernel.org>

On Mon, Dec 14, 2026 at 04:41:41PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] mshv: spurious WARN_ONCE after scrub and missing v2 changelog
>   fix

Whoops, I forgot to amend the patch body, resending it now.

Hamza

> - [Medium] mshv: retaining root_sched_blocked across scrub can hang
>   MSHV_RUN_VP
> --
> 
> commit ce5ca9f5ef10b0d160c33bd0e7270eb024d4ec76
> Author: John Starks <jostarks@microsoft.com>
> 
> mshv: add an ioctl to scrub partition state
> 
> This commit adds the MSHV_SCRUB_PARTITION partition ioctl to reset a
> child partition's hypervisor-managed state via HVCALL_SCRUB_PARTITION
> while preserving VPs and kernel resource registrations.
> 
> > diff --git a/drivers/hv/mshv_root_main.c b/drivers/hv/mshv_root_main.c
> > index cc2cfce2aefdb..7fd0d5e2f65d0 100644
> > --- a/drivers/hv/mshv_root_main.c
> > +++ b/drivers/hv/mshv_root_main.c
> > @@ -1648,6 +1648,53 @@ mshv_partition_ioctl_initialize(struct mshv_partition *partition)
> >  	return ret;
> >  }
> >  
> > +static int mshv_partition_ioctl_scrub(struct mshv_partition *partition)
> > +{
> > +	unsigned int i, vps_locked = 0;
> > +	int ret;
> > +
> [ ... ]
> > +	ret = hv_call_scrub_partition(partition->pt_id);
> > +	if (ret)
> > +		goto unlock;
> > +
> > +	/*
> > +	 * Scrub clears intercept suspend and sets explicit suspend.
> > +	 * Retain deferred waits and lifetime notification accounting.
> > +	 */
> > +	for (i = 0; i < MSHV_MAX_VPS; i++) {
> > +		struct mshv_vp *vp = partition->pt_vp_array[i];
> > +
> > +		if (vp)
> > +			vp->run.flags.intercept_suspend = 0;
> > +	}
> 
> [Severity: Medium]
> Will this trigger a spurious WARN_ONCE() on the first MSHV_RUN_VP after a
> scrub?
> 
> Under HV_SCHEDULER_TYPE_ROOT, kick_vp() increments vp_signaled_count
> during normal execution and scrub retains it while putting every VP into
> explicit suspend.  On the next MSHV_RUN_VP,
> mshv_run_vp_with_root_scheduler() sees HV_VP_DISPATCH_EVENT_SUSPEND:
> 
> drivers/hv/mshv_root_main.c:mshv_run_vp_with_root_scheduler() {
> 	...
> 	if (output.dispatch_event ==
> 			HV_VP_DISPATCH_EVENT_SUSPEND) {
> 		WARN_ONCE(atomic64_read(&vp->run.vp_signaled_count),
> 			  "%s: vp#%d: unexpected explicit suspend\n",
> 			  __func__, vp->vp_index);
> 	...
> }
> 
> This hits deterministically on any previously signaled VP and panics hosts
> with panic_on_warn=1.  The v2 changelog states that explicit suspend is
> now marked as expected on VP creation and scrub and checked instead of
> vp_signaled_count, but those changes are missing from the patch.
> 
> [Severity: Medium]
> Can retaining vp->run.flags.root_sched_blocked across scrub hang the next
> MSHV_RUN_VP?
> 
> Under HV_SCHEDULER_TYPE_ROOT, a VP blocked in HLT or WFI sets
> root_sched_blocked = 1 and sleeps in mshv_vp_wait_for_hv_kick().  When
> userspace signals that thread to stop it before MSHV_SCRUB_PARTITION,
> mshv_vp_wait_for_hv_kick() returns -EINTR with root_sched_blocked still set.
> 
> On the next MSHV_RUN_VP after scrub, mshv_run_vp_with_root_scheduler()
> re-enters mshv_vp_wait_for_hv_kick() before ever reaching
> mshv_vp_dispatch() or mshv_vp_clear_explicit_suspend():
> 
> drivers/hv/mshv_root_main.c:mshv_run_vp_with_root_scheduler() {
> 	if (vp->run.flags.root_sched_blocked) {
> 		ret = mshv_vp_wait_for_hv_kick(vp);
> 		if (ret)
> 			return ret;
> 	}
> 	...
> }
> 
> Because scrub clears timers and pending interrupts and sets explicit
> suspend, mshv_vp_wait_for_hv_kick() blocks indefinitely unless
> HVCALL_SCRUB_PARTITION unconditionally clears the blocked counter and
> sends a scheduler kick for previously blocked VPs despite explicit suspend.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261214162630.852508-1-hamza@kernel.org?part=1
