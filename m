Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266502;
	b=hYQ8nhU/CgQ3uBsKDZZXamexuglSHin4oflRXr9TFvjcuDziUkyjOrAKFrhSohffjHMI
	 vYpAHFrSsuugdCR5fiNdP8LGS6fAcwx8iGGGhrlGxGeWDCnIlhW9wm/dFiCFr2aSVZYm3
	 bAMsOaUgc/uuRe6Rmke6MwHrtz4RXICa8Lp1u+NEuf3J0+yWJFsq62rgKH6OAJV+IVtX/
	 Lq2i/prHRp2cbeiH7AjBcQ/02XxnBCFkn/cHe2jAph/U/f2SIFF0bJpto7rtTNvMc9if2
	 zUeZIBhUwL9fKZ7BWy0M4wnkmqgi8CGxJ9M4BUtOj7MV7cwEUK8k+M3dd9eAffoLNkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266502;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sz3bS3a2hTeCqIUmFaFznw6onN91D4Dr42hrCFha9XY=;
	b=0fVUTaTTIhN6wTB1PGNgi5RXxILrVpJKt2/YLrahgdbZ62r71/afCHM1Y0YmcfilKgHx
	 LhbPsAjkyMjiJ8bd8UEFSPMSXlFB4GcxuQ77AvsgNuQMuiniYbRkBjXnlpqTw361WL4hC
	 AMXRGldTyRqbmQeVI5uNG2eLwQBRmrC1t1oqPA3OnzToRDIgfyInL1SfKJUq0iB6JraJ0
	 ApsKoPlGdo9aah7o3mrrK4wBIAb6eQo9rx7czNvcNtCin2px1y3L1KijTNcIWP5WOJamI
	 Ob48LUD4uAmyOQ9+99VzZqGpTsCbQZmtZM3rTVixBzqkM976R5dyIa67ZIVEESKP4iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BzyLadNb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E45F606A33F
	for <linux-hyperv@vger.kernel.org>; Mon, 14 Dec 2026 16:41:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BzyLadNb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FD381F01568;
	Mon, 14 Dec 2026 16:41:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797266502;
	bh=sz3bS3a2hTeCqIUmFaFznw6onN91D4Dr42hrCFha9XY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=BzyLadNbTb21+lX4PYsGpg69lw4eE0GTXhoOkOE7dqZuCdJ4WrSIar4HoR59VN3tf
	 v2kewjEf9yqAuh/5c/N0+jeMbIUa89udzBvS2n5QjaC7nkMsCieddbIMC3CTfTH/vS
	 N1TdhvSKp+zJyMxEYTE/UOC2Tc4rQQbzTX6S6h+lbs/okw1ORLKrIYI3pnaw9xPCdt
	 hewD9N2nHsPw4RmG3qTa/20h8kwzkT3yBiQ5uEZ0DrpGho0ZoLDH80ONdbRkPt9Ogt
	 YTGSffHGUtT5Il4PyjstSaWP6zqc9kXw36Pp+pAcNiLnslxD+4zsw6Usza2C5gUHvn
	 1t6nex5Qib1tQ==
Message-ID: <sashiko-outbox-269031@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] mshv: add an ioctl to scrub partition state
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hamza Mahfooz" <hamza@kernel.org>, linux-hyperv@vger.kernel.org
In-Reply-To: <20261214162630.852508-1-hamza@kernel.org>
References: <20261214162630.852508-1-hamza@kernel.org>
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
Date: Mon, 14 Dec 2026 16:41:41 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mshv: spurious WARN_ONCE after scrub and missing v2 changelog
  fix
- [Medium] mshv: retaining root_sched_blocked across scrub can hang
  MSHV_RUN_VP
--

commit ce5ca9f5ef10b0d160c33bd0e7270eb024d4ec76
Author: John Starks <jostarks@microsoft.com>

mshv: add an ioctl to scrub partition state

This commit adds the MSHV_SCRUB_PARTITION partition ioctl to reset a
child partition's hypervisor-managed state via HVCALL_SCRUB_PARTITION
while preserving VPs and kernel resource registrations.

> diff --git a/drivers/hv/mshv_root_main.c b/drivers/hv/mshv_root_main.c
> index cc2cfce2aefdb..7fd0d5e2f65d0 100644
> --- a/drivers/hv/mshv_root_main.c
> +++ b/drivers/hv/mshv_root_main.c
> @@ -1648,6 +1648,53 @@ mshv_partition_ioctl_initialize(struct mshv_partit=
ion *partition)
>  	return ret;
>  }
> =20
> +static int mshv_partition_ioctl_scrub(struct mshv_partition *partition)
> +{
> +	unsigned int i, vps_locked =3D 0;
> +	int ret;
> +
[ ... ]
> +	ret =3D hv_call_scrub_partition(partition->pt_id);
> +	if (ret)
> +		goto unlock;
> +
> +	/*
> +	 * Scrub clears intercept suspend and sets explicit suspend.
> +	 * Retain deferred waits and lifetime notification accounting.
> +	 */
> +	for (i =3D 0; i < MSHV_MAX_VPS; i++) {
> +		struct mshv_vp *vp =3D partition->pt_vp_array[i];
> +
> +		if (vp)
> +			vp->run.flags.intercept_suspend =3D 0;
> +	}

[Severity: Medium]
Will this trigger a spurious WARN_ONCE() on the first MSHV_RUN_VP after a
scrub?

Under HV_SCHEDULER_TYPE_ROOT, kick_vp() increments vp_signaled_count
during normal execution and scrub retains it while putting every VP into
explicit suspend.  On the next MSHV_RUN_VP,
mshv_run_vp_with_root_scheduler() sees HV_VP_DISPATCH_EVENT_SUSPEND:

drivers/hv/mshv_root_main.c:mshv_run_vp_with_root_scheduler() {
	...
	if (output.dispatch_event =3D=3D
			HV_VP_DISPATCH_EVENT_SUSPEND) {
		WARN_ONCE(atomic64_read(&vp->run.vp_signaled_count),
			  "%s: vp#%d: unexpected explicit suspend\n",
			  __func__, vp->vp_index);
	...
}

This hits deterministically on any previously signaled VP and panics hosts
with panic_on_warn=3D1.  The v2 changelog states that explicit suspend is
now marked as expected on VP creation and scrub and checked instead of
vp_signaled_count, but those changes are missing from the patch.

[Severity: Medium]
Can retaining vp->run.flags.root_sched_blocked across scrub hang the next
MSHV_RUN_VP?

Under HV_SCHEDULER_TYPE_ROOT, a VP blocked in HLT or WFI sets
root_sched_blocked =3D 1 and sleeps in mshv_vp_wait_for_hv_kick().  When
userspace signals that thread to stop it before MSHV_SCRUB_PARTITION,
mshv_vp_wait_for_hv_kick() returns -EINTR with root_sched_blocked still set.

On the next MSHV_RUN_VP after scrub, mshv_run_vp_with_root_scheduler()
re-enters mshv_vp_wait_for_hv_kick() before ever reaching
mshv_vp_dispatch() or mshv_vp_clear_explicit_suspend():

drivers/hv/mshv_root_main.c:mshv_run_vp_with_root_scheduler() {
	if (vp->run.flags.root_sched_blocked) {
		ret =3D mshv_vp_wait_for_hv_kick(vp);
		if (ret)
			return ret;
	}
	...
}

Because scrub clears timers and pending interrupts and sets explicit
suspend, mshv_vp_wait_for_hv_kick() blocks indefinitely unless
HVCALL_SCRUB_PARTITION unconditionally clears the blocked counter and
sends a scheduler kick for previously blocked VPs despite explicit suspend.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214162630.8525=
08-1-hamza@kernel.org?part=3D1
