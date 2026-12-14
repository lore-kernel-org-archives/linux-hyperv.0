Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797290189;
	b=2bvnd5KrjjQVtfj0YNOX3lkU/vivoIjTeo9uAoLINGmuZSKOM8WV2u4OADfEKq1QwHJF
	 kRChPCA5Yh03fFOaBSLSDrOfol6RAQ0O3d5WbTkN7CsLmS1ZowQfOYgNq6n8vSHCHPvUS
	 vwDrudDINHYoD4/bhehvfwK3lUNxmy2mO7GSvXKaIQ9MYs5KWWPih9UkYySC40xd8Vs/U
	 9L1p+6teMzGAZvLyy9dbOMJXf+KCKA3tv0lM1W/MSrb0X5RKZHTrjdg6UZibgG29XQGxu
	 wen/bk7HdHcSemFxeCvU5etjA9LcamE4e//qn9sVP/7nFSz/VGhs1ZWeVT9MZgddXFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797290189;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ivOHJ0kaRHHEmawoeISzmrbpmosb1g16ZByB0QDcRZs=;
	b=SBH3394p+LOTcbOIhGX359hDH84RIW0cvM2q/Qp3sFiGRZBcTV1x6cQ1XwjafFP0D7Cu
	 Xj7kIbOHVUEaDSZQAoW8jn9bTxJvK2VL/3NcxGdY8TlJ6OccgetGW17jfTulEZi07l0Mc
	 2jdW9yOET0mYdOqCn29gQeqo26ofG1ppYpLURjH3N1X5Y874t1jqRlnSn6QKfRPY96EOW
	 i4Stn2boBJ0FcXw0P20Ft7jIDt/KsoLurmRkmRsVF7YnE2AbCMYrex5xT4O09PvcwJvTn
	 wdT7lbHvUMNZ2lQi/NQjs3XnhGoYi2Vpm/PSZYCcNkCr3kDFPNGj2LyqrR/PCIevfcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P0YPQRWb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A818606A337
	for <linux-hyperv@vger.kernel.org>; Mon, 14 Dec 2026 23:16:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P0YPQRWb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC3891F01568;
	Mon, 14 Dec 2026 23:16:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797290188;
	bh=ivOHJ0kaRHHEmawoeISzmrbpmosb1g16ZByB0QDcRZs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P0YPQRWbTKn6/azIS076EdO2uPsYAVxdNjFvBg0O5J39Vnr1c9rpnYjn03bcbqaL0
	 iZPtZYbAHOfKvMpUy/N5RE3UVwFxwY3zNxQ1IjLv/x57ZCcMP7lxW8UKyNxZP9Drdj
	 AyIPkTM1nkJqfY8zd6Gyhg1aH6NEijXRM8m3Xr9PxfHe6II5grH5PYwe0EoFi1h7vt
	 wUBSgmbXVwam8yzl/I2McZH68MinOdBdRpRXTBfA8K02+ilunJRgqsDMLHIkoHntNo
	 xCXplSdtuDAX6JNucMEdr8rXaWvGcqUo5faIsN4pRfdH5KaPh/EYwBn0uRBEcEM/hT
	 PJOSBDJOx169A==
Message-ID: <sashiko-outbox-269608@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] arm64: hyperv: Handle hypercall timeouts in CCA
 Realms
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kameron Carr" <kameroncarr@linux.microsoft.com>
Cc: linux-hyperv@vger.kernel.org
In-Reply-To: <20261214-hv-rsi-hypercall-timeout-v1-2-28251500a552@linux.microsoft.com>
References: <20261214-hv-rsi-hypercall-timeout-v1-0-28251500a552@linux.microsoft.com>
 <20261214-hv-rsi-hypercall-timeout-v1-2-28251500a552@linux.microsoft.com>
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
Date: Mon, 14 Dec 2026 23:16:28 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] arm64: hyperv: missing Signed-off-by trailer in commit message
- [Medium] arm64: hyperv: hv_rsi_host_call() does not restore
  gprs[2..30] on retry
- [Medium] arm64: hyperv: hv_rsi_host_call() loops indefinitely with
  IRQs disabled
- [Low] arm64: hyperv: missing Fixes trailer for commit c8182341ceb1
- [Low] arm64: hyperv: missing Fixes trailer for commit c8182341ceb1
--

commit f35f891b9a8c3b9bb176322dc1e4818b255ac0e5
Author: Kameron Carr <kameroncarr@linux.microsoft.com>

> arm64: hyperv: Handle hypercall timeouts in CCA Realms
>
> Typically when a hypercall runs for too long, Hyper-V returns to the
> guest without advancing the guest's program counter. The guest
> re-executes the hypercall after handling any pending interrupts, and the
> hypercall continues where it left off.
>
> This is not possible in CoCo VMs, where Hyper-V cannot control the
> guest's program counter. Hyper-V instead returns HV_STATUS_TIMEOUT, and
> the guest must reissue the hypercall. Currently, hv_rsi_host_call()
> returns the timeout to its caller as an error which could result in a
> BUG_ON(), etc.
>
> Make hv_rsi_host_call() implement the same timeout handling logic as TDX
> and SEV-SNP hypercalls. Interrupts must be disabled, because the caller
> is using the CPU's rsi_host_call structure.
>
> Suggested-by: Michael Kelley <mhklinux@outlook.com>
> Suggested-by: Mukesh R <mrathor@linux.microsoft.com>

[Severity: High]
This commit is missing a Signed-off-by trailer.

[Severity: Low]
This fixes unhandled HV_STATUS_TIMEOUT errors in CCA Realms.  Should it
include:

  Fixes: c8182341ceb1 ("arm64: hyperv: Route hypercalls through RSI host ca=
ll in CCA Realms")

> diff --git a/arch/arm64/hyperv/hv_core.c b/arch/arm64/hyperv/hv_core.c
> index b8eff75a63381..f041a2f9b92d5 100644
> --- a/arch/arm64/hyperv/hv_core.c
> +++ b/arch/arm64/hyperv/hv_core.c
> @@ -29,16 +29,35 @@
>   * Must be called with interrupts disabled, so that @hostcall cannot be
>   * reused by an interrupt handler on this CPU.
>   *
> + * Hyper-V may return HV_STATUS_TIMEOUT, then the hypercall must be
> + * reissued.
> + *
>   * Return: the hypercall status
>   */
>  static u64 hv_rsi_host_call(struct rsi_host_call *hostcall)
>  {
> +	u64 control =3D hostcall->gprs[1];
> +	u64 status;
> +
>  	lockdep_assert_irqs_disabled();
> =20
> -	if (rsi_host_call(virt_to_phys(hostcall)) !=3D RSI_SUCCESS)
> -		return HV_STATUS_INVALID_HYPERCALL_INPUT;
> +	for (;;) {
> +		if (rsi_host_call(virt_to_phys(hostcall)) !=3D RSI_SUCCESS)
> +			return HV_STATUS_INVALID_HYPERCALL_INPUT;
> =20
> -	return hostcall->gprs[0];
> +		status =3D hostcall->gprs[0];
> +		if (!hv_result_timeout(status))
> +			return status;
> +
> +		if (hv_repcount(control)) {
> +			control &=3D ~HV_HYPERCALL_REP_START_MASK;
> +			control |=3D (u64)hv_repcomp(status) <<
> +				   HV_HYPERCALL_REP_START_OFFSET;
> +		}

[Severity: Medium]
Can this retry loop starve interrupts and trigger watchdog lockups when
Hyper-V repeatedly returns HV_STATUS_TIMEOUT?

Every caller holds local_irq_save() across hv_rsi_host_call() only to
protect the per-CPU hv_hostcall_array slot.  Even callers that enter with
IRQs enabled (such as vmbus_set_event()) cannot service pending interrupts
or IPIs between retries, unlike hv_tdx_hypercall() and hv_snp_hypercall().

For multi-rep hypercalls invoked via hv_do_rep_hypercall_ex(), retrying
timeouts internally also bypasses the outer touch_nmi_watchdog() call.  In
addition, hv_repcomp(status) is written into HV_HYPERCALL_REP_START
without checking that it is less than hv_repcount(control) or advancing.

Moving local_irq_save()/local_irq_restore() inside each retry iteration,
calling touch_nmi_watchdog(), and validating hv_repcomp(status) would
allow interrupts between retries and guard against stalled or invalid rep
counts.

> +
> +		hostcall->gprs[0] =3D HV_FUNC_ID;
> +		hostcall->gprs[1] =3D control;
> +	}

[Severity: Medium]
Does this retry path leave host-modified values in hostcall->gprs[2..30]
as corrupted inputs to the reissued hypercall?

Callers populate input arguments in gprs[2..6] once before calling
hv_rsi_host_call() (for example, hv_set_vpreg() sets gprs[2..4] and
gprs[6], relying on gprs[5] and gprs[7] staying zero), while
rsi_host_call() updates hostcall->gprs[] in place with returned registers.

If Hyper-V or an untrusted host modifies any of gprs[2..30] on
HV_STATUS_TIMEOUT, the retried hypercall runs with corrupted arguments and
can trigger BUG_ON(!hv_result_success(status)) in hv_set_vpreg() or
hv_get_vpreg_128().

Snapshotting hostcall->gprs[] before the loop and restoring gprs[2..30]
before each retry, as hv_tdx_hypercall() does for its input registers,
would keep the retried inputs intact.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-hv-rsi-hyp=
ercall-timeout-v1-0-28251500a552@linux.microsoft.com?part=3D2
