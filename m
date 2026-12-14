Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291731;
	b=mGn/E4Kw8eJeOOD+K7JaNI9M9DN1KaOnQstjTSmInfNy8Ccx+BYlubfV4ALwOWpqa3V/
	 x8hgigPJwNwzWCZWSImnF+5tJc9DFlCdxUggf+YEIt3doiQZ560ZMvQ9oA37HqHkQGUpN
	 xKZ7eBHc1KzLmsKBtAx27mdWSlgvDGYJvOLMoeIC03lHMvTiz60ZdOqxkAmb4+0435dnZ
	 bXmF5IauMoS31R6JfllshDRAbySUXl3fkCBBZAOIyYdibYpzjWjqk1ZAiIsjWABQ/4voS
	 AYn7KqcETqrDQScXulg4fw1Yl1AiIMdoTGP+SWuoaXFX7lsHyDIR6/8rQzNbv/U0X8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291731;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ba0GDGzzzWGGObsmfkGRL33/ya4gvP9xQc8BmUIpvQY=;
	b=yD1T9JJCaOu7crYYxfzeR/FeuP6i7AdgAbZA+PmLANurVWZaunxPtdoxS8aJnws6LcJ4
	 RiEtbXCPTWBBrCG6IyyGOwPQ6ndQwT7E2jus2p32YPyp3EVWRatER+gnkZjP7MiNUBpyO
	 ONr2gvDINq0lasUYTBgUZ6F+tytXwz2B5v8YZ8oY9ESX0fqWUuU9uTSHYd4V5OX3L5FRX
	 HseG9qqt82u3kX6UfTPEeLaz4zO5ufvxzrRXywuoQxuvTGRhXcioNUTkXww25a/LPzcXY
	 gqZn3zSQRX2ybGGS02r018dKXfRIWnKNnAqDu3yFBon4fzCPhzcmvC4m4jEuwpqMbSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KmbEBK+n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15F56606A321
	for <linux-hyperv@vger.kernel.org>; Mon, 14 Dec 2026 23:42:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KmbEBK+n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C45811F01564;
	Mon, 14 Dec 2026 23:42:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797291730;
	bh=Ba0GDGzzzWGGObsmfkGRL33/ya4gvP9xQc8BmUIpvQY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KmbEBK+nzeXgY/y0Wzgu+IG6FFryr6Bo+S71KdC5miiz2jrbXY3Go+dkjOrgroEkv
	 Ds5R7eyxkkBeY9fN7ewoV+4Dza3Sjhzg9/rzUSHCMjv/ksVe9hEj6CvLN2DYl7Busk
	 +ulbFHHZP8zMSHHiPzOdEljCCeaQC91CxquxwN6zBTDTLrIXGSaXbfgS6HaU6Q/RPA
	 h9zv+t/kb+OLL9Jgr3hqaYbYs35bPydFqlzU2Etz6hXIDASD5PonkL2qdfVDPzbcEe
	 c3oQmIHZ08xEnEPxi0pxnWlZo5pS90rvSfhLIhEhrNBL4hD0xQ4DYtQtAAPr7+ecbx
	 u4MOjHs27z/Mg==
Message-ID: <sashiko-outbox-269626@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] arm64: hyperv: Handle hypercall timeouts in CCA
 Realms
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kameron Carr" <kameroncarr@linux.microsoft.com>
Cc: linux-hyperv@vger.kernel.org
In-Reply-To: <20261214-hv-rsi-hypercall-timeout-v2-2-872d382a3fe4@linux.microsoft.com>
References: <20261214-hv-rsi-hypercall-timeout-v2-0-872d382a3fe4@linux.microsoft.com>
 <20261214-hv-rsi-hypercall-timeout-v2-2-872d382a3fe4@linux.microsoft.com>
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
Date: Mon, 14 Dec 2026 23:42:09 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] arm64: hyperv: hv_rsi_host_call() does not restore
  gprs[2..30] on retry
- [Medium] arm64: hyperv: hv_rsi_host_call() loops indefinitely with
  IRQs disabled
- [Low] arm64: hyperv: missing Fixes trailer for commit c8182341ceb1
--

commit 9ed3b70cede0c8d8bf8916c3a6b18164e8e4dfac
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
> Signed-off-by: Kameron Carr <kameroncarr@linux.microsoft.com>

[Severity: Low]
This fixes missing HV_STATUS_TIMEOUT handling in arm64 CCA Realm hypercalls.
Should this include:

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
Is it safe to run this unbounded HV_STATUS_TIMEOUT retry loop with local
interrupts disabled the entire time?

Callers such as hv_call_deposit_pages() and vmbus_set_event() invoke
hypercalls with interrupts enabled, but hv_do_rsi_hypercall(),
hv_set_vpreg(), and hv_get_vpreg_128() hold local_irq_save() across all of
hv_rsi_host_call() to guard the per-CPU hv_hostcall_array entry.  Unlike x86
hv_tdx_hypercall() and hv_snp_hypercall(), pending interrupts cannot be
serviced between retries, and hv_do_rep_hypercall_ex()'s touch_nmi_watchdog=
()
is bypassed during internal timeout retries, risking long IRQ-off stalls or
lockups.

Also, host-returned hv_repcomp(status) is written directly into
HV_HYPERCALL_REP_START without checking that it stays below
hv_repcount(control) or makes forward progress.

Moving local_irq_save()/local_irq_restore() inside each iteration around the
per-CPU hostcall access (repopulating inputs from a local snapshot) would l=
et
IRQ-enabled callers service interrupts between retries, while touching the
watchdog and validating rep_comp progress would guard against lockups.

> +
> +		hostcall->gprs[0] =3D HV_FUNC_ID;
> +		hostcall->gprs[1] =3D control;
> +	}

[Severity: Medium]
Can retrying after HV_STATUS_TIMEOUT reissue the hypercall with corrupted
inputs in hostcall->gprs[2..30]?

rsi_host_call() updates hostcall->gprs[] in place with the host-returned
registers from struct rec_enter, and SMCCC return registers (x0..x3 in 1.1,
x0..x17 in 1.2) overlap the caller's input slots.  Callers like
hv_set_vpreg() populate gprs[2..4], gprs[6], and zeroed reserved slots only
once before calling hv_rsi_host_call(), so if the host modifies any of
gprs[2..30] on timeout, subsequent retries send corrupted arguments and can
trigger BUG_ON(!hv_result_success(status)) in hv_set_vpreg() or
hv_get_vpreg_128().

Saving the initial input registers and restoring them on every retry (as x86
hv_tdx_hypercall() does) would avoid clobbered inputs across retries.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-hv-rsi-hyp=
ercall-timeout-v2-0-872d382a3fe4@linux.microsoft.com?part=3D2
