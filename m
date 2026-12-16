Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461012;
	b=dY3khg7YgSt5UbDlVVY4TzMc9pPNp3ryKUUH1gelSuG9tdy2oOhQwTadxRvXHk34EsWE
	 30t/JyezIRvuuB2gmJF02fVmW+6vmXwjb3HCKolKwhelJgz8kHGgzbhuejwZya8FinD9K
	 3kLFJFzHtX72aHuJK4O5hxdtVQERj+2PNRO+O4kznroxTxqeRUOYZwK+QSM/JvokADGqY
	 MlGsqZIYs+QahNDGVv+PihYMVEBcEWP8vI3fJ6Xbqif4ne8sE6ICqT2SgVnWskLUxjEc3
	 03ukDBkwvkr4uKxFDxeoZ0mrGEBgE07ORo0JaLUoZ7MRlVysr2GDlQoyBHV9Nj4BlIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461012;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VMD8RIp4RmdaxkZ5LnltP9UYHZVqsRBNjBjJdLglZi8=;
	b=yGLjqjsdW39iCdKyUCxO+4rwy5SqssGAKXHJ/iA/zpAqDVbk7/lfxVqPZutn1tiJI6yP
	 lhvgt2BML3+9jtiULb/fthu36soSGTMo5NZkrou9oaiDxfp5ga45OOgwJmKPJka5M/x/Q
	 oypqOeG7gF264J7e6ft6bAfXTZrmWvr4Sit8OOfaBSGGKAEt2y3SxRBzHElTvEQmj/1ju
	 vMcEQ/JO6msT3dlqrTFLjImYf7zToZQSmylwKQqShosNGPG3oxyEAd32SP4/wIcXA1ywS
	 dNF7uzrtLavUZtVElUWqF51vhlDXu0Z35b68aon08nm6t/K/FVQTeMa0esrwJLggkZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fTmsEkoL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32753606A31D
	for <linux-hyperv@vger.kernel.org>; Wed, 16 Dec 2026 22:43:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fTmsEkoL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5CE61F00936;
	Wed, 16 Dec 2026 22:43:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797461011;
	bh=VMD8RIp4RmdaxkZ5LnltP9UYHZVqsRBNjBjJdLglZi8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=fTmsEkoLTG3DRmPYd/KPS3O1HwXVhFS78ASgeXCGW6+Iiv0R9iFjQc+kedkBRlY9J
	 s+kC/tEOIqXML5pkZCEzxsf6awaqE9rm6xjWGRBX+8MET8xw2e9cZKxfnNsDPWzzSf
	 JJvQgcZYdtw5QRe4aPC9RK9jVB4qYj0ldOkaCtR4LYblSqtJKdWqgjVYL44rZCoeT5
	 tzTTaW6rQ3gLkAWXRvJ+h8YGgzF/o4noQ8LacsyGaX1YqyZX98ZIena8m0sRU9GFs0
	 G4MdBiUt35m27NzXs5NRwAsKRfxeBu4VD1WC64xPBIO4kTkU2M7mUUmxQykNH+jXAS
	 hlnZ66DC3c1bw==
Message-ID: <sashiko-outbox-274126@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH V1 3/3] x86/hyperv: Handle hypercall timeouts on hw
 confidential VMs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mukesh R" <mrathor@linux.microsoft.com>, linux-hyperv@vger.kernel.org
In-Reply-To: <20261216221443.1983133-4-mrathor@linux.microsoft.com>
References: <20261216221443.1983133-1-mrathor@linux.microsoft.com>
 <20261216221443.1983133-4-mrathor@linux.microsoft.com>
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
Date: Wed, 16 Dec 2026 22:43:31 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] x86/hyperv: unbounded timeout loops miss watchdog and rep_comp
  checks
- [Medium] x86/hyperv: stale tdx_module_args reused on retry in
  hv_tdx_hypercall()
- [Medium] x86/hyperv: missing HV_STATUS_TIMEOUT retry in
  hv_ghcb_hypercall()
- [Low] x86/hyperv: missing Fixes trailer for SEV-SNP vmmcall hypercall
  commit
--

commit 25f5a8f5af012bc3b2a0729a88b9a384f09a9e2b
Author: Mukesh R <mrathor@linux.microsoft.com>

> x86/hyperv: Handle hypercall timeouts on hw confidential VMs
>
> On Hyperv when running on hw enabled confidential computing like TDX/SNP,
> any hypercall can return with a timeout. In that case the hypercall must
> be re-issued. If it is a repeat hypercall, then the caller is expected
> to adjust the repeat start index in the input control parameter. Note,
> this does not apply when running with paravisors. A paravisor will never
> return with timeouts.

[Severity: Medium]
Does hv_ghcb_hypercall() also need HV_STATUS_TIMEOUT retry handling?

Even when a paravisor is present, hv_post_message() (for non-confidential
VMBus) and vmbus_set_event() bypass the paravisor and talk directly to the
host hypervisor via hv_ghcb_hypercall() on SEV-SNP, symmetrically with
hv_tdx_hypercall() on TDX (see Documentation/virt/hyperv/coco.rst).

If the host returns HV_STATUS_TIMEOUT to hv_ghcb_hypercall(),
vmbus_post_msg() fails immediately with -EINVAL, and vmbus_set_event()
discards the return status and silently drops the event signal.  Note that
union hv_ghcb aliases hypercallinput and hypercalloutput, so retrying there
would also need to repopulate the input fields on each iteration.

> Easiest is to modify the bottom most leaf function to handle the
> timeouts with special handling for repeat hypercalls.
>
> Fixes: d6e0228d265f ("x86/hyperv: Support hypercalls for fully enlightene=
d TDX guests")
> Signed-off-by: Mukesh R <mrathor@linux.microsoft.com>
> Reviewed-by: Roman Kisel <vdso@mailbox.org>

[Severity: Low]
As reported by Michael Kelley on v1 [1], this fix also covers SEV-SNP
enlightened guest vmmcall hypercalls, so should the commit message also
include:

  Fixes: 48b1f68372ca ("x86/hyperv: Use vmmcall to implement Hyper-V hyperc=
all in sev-snp enlightened guest")

> diff --git a/arch/x86/hyperv/ivm.c b/arch/x86/hyperv/ivm.c
> index 87857b2b2fdb9..9c8316a9a00d7 100644
> --- a/arch/x86/hyperv/ivm.c
> +++ b/arch/x86/hyperv/ivm.c

[ ... ]

> @@ -362,10 +362,7 @@ int hv_snp_boot_ap(u32 apic_id, unsigned long start_=
ip, unsigned int cpu)
>  	start_vp_input->target_vtl.target_vtl =3D ms_hyperv.vtl;
>  	*(u64 *)&start_vp_input->vp_context =3D __pa(vmsa) | 1;
> =20
> -	do {
> -		ret =3D hv_do_hypercall(HVCALL_START_VP,
> -				      start_vp_input, NULL);
> -	} while (hv_result(ret) =3D=3D HV_STATUS_TIMEOUT && retry--);
> +	ret =3D hv_do_hypercall(HVCALL_START_VP, start_vp_input, NULL);
> =20
>  	local_irq_restore(flags);
> =20
> @@ -389,12 +386,26 @@ int hv_snp_boot_ap(u32 apic_id, unsigned long start=
_ip, unsigned int cpu)
>  u64 hv_snp_hypercall(u64 control, u64 param1, u64 param2)
>  {
>  	u64 hv_status;
> +	bool rep_hcall =3D !!hv_repcount(control);
> =20
> -	register u64 __r8 asm("r8") =3D param2;
> -	asm volatile("vmmcall"
> -		     : "=3Da" (hv_status),
> -		       "+c" (control), "+d" (param1), "+r" (__r8)
> -		     : : "cc", "memory", "r9", "r10", "r11");
> +	for (;;) {
> +		register u64 __r8 asm("r8") =3D param2;
> +		asm volatile("vmmcall"
> +			     : "=3Da" (hv_status),
> +			       "+c" (control), "+d" (param1), "+r" (__r8)
> +			     : : "cc", "memory", "r9", "r10", "r11");
> +
> +		if (!hv_result_timeout(hv_status))
> +			break;
> +
> +		if (rep_hcall) {
> +			u16 rep_comp =3D hv_repcomp(hv_status);
> +
> +			control &=3D ~HV_HYPERCALL_REP_START_MASK;
> +			control |=3D
> +				(u64)rep_comp << HV_HYPERCALL_REP_START_OFFSET;
> +		}
> +	}
> =20
>  	return hv_status;
>  }

[Severity: High]
Can these unbounded retry loops in hv_snp_hypercall() and hv_tdx_hypercall()
trigger NMI hardlockups or permanently hang the CPU with interrupts disable=
d?

Callers like hv_mark_gpa_visibility() run multi-page repeat hypercalls with
local interrupts disabled.  Handling timeout continuations inside the leaf
functions bypasses the touch_nmi_watchdog() in hv_do_rep_hypercall_ex(),
risking hardlockup watchdog splats when Hyper-V repeatedly returns
HV_STATUS_TIMEOUT.

Neither loop checks that rep_comp advances past the prior rep_start or stays
below hv_repcount(control), nor caps zero-progress retries.  A non-advancing
rep_comp or persistent timeout wedges the CPU forever, and removing the
retry =3D 5 cap in hv_snp_boot_ap() turns persistent HVCALL_START_VP timeou=
ts
from a bounded failure with snp_cleanup_vmsa() into an indefinite hang.

[ ... ]

> @@ -438,15 +449,32 @@ static void hv_tdx_msr_read(u64 msr, u64 *val)
> =20
>  u64 hv_tdx_hypercall(u64 control, u64 param1, u64 param2)
>  {
> +	u64 hv_status;
> +	bool rep_hcall =3D !!hv_repcount(control);
>  	struct tdx_module_args args =3D { };
> =20
> -	args.r10 =3D control;
>  	args.rdx =3D param1;
>  	args.r8  =3D param2;
> =20
> -	(void)__tdx_hypercall(&args);
> +	for (;;) {
> +		args.r10 =3D control;
> +
> +		(void)__tdx_hypercall(&args);
> +		hv_status =3D args.r11;

[Severity: Medium]
Can reusing args across retries in hv_tdx_hypercall() pass stale VMM
register values into the next TDVMCALL?

__tdx_hypercall() calls __tdcall_saved_ret(TDG_VP_VMCALL, args) with
TDVMCALL_EXPOSE_REGS_MASK, which writes all returned GPRs back into args.
Because args, args.rdx, and args.r8 are only initialized before the loop,
any VMM modification to RDX or R8 corrupts param1 or param2 on retry, and
args.r11 (plus the other exposed fields) retains the previous non-zero
hv_status instead of zero.

Since the return value of __tdx_hypercall() is ignored, a retry failure that
leaves R11 unchanged would also re-read the stale HV_STATUS_TIMEOUT and spin
forever.  Constructing a fresh zeroed struct tdx_module_args inside the loop
(like tdx_map_gpa() does) would avoid reusing stale outputs.

[1] https://lore.kernel.org/r/MN2PR02MB6863FF662BD4BD71FFE9A25BD4542@MN2PR0=
2MB6863.namprd02.prod.outlook.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216221443.1983=
133-1-mrathor@linux.microsoft.com?part=3D3
