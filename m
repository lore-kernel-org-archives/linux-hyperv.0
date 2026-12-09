Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796798882;
	b=OpbxtWBQ4LP1oqKg4aTtN+maHk9wZLY9KFr3L7t6Ayzi7orANX7HOpkpAJMAyw7iLRjs
	 naFrV9XILNx7Dq7ibPC75mIKK8FGbdQtfp3+yYpoa3sqg0xdk2uG+cGnbzuNRjdYcsNgW
	 p5lUHMbmGEuWD5r8+RMxvtGaTvZJYn2IlSyofUXDhvzvo2Bro4kSsn2U2OqnaTKYiMvE6
	 TKVWKb5QKHiHJ8i5ht2xthsPmEARz0BmnL3CIq+3zYNk7tKdwnd/BUtZ2UBvJqiLum7lH
	 M/8e5F5WxsOxQ1Xa0bcYEjvcBTE31VrjaxtEbi5NEAZKjwr7qHtQrRpSC9/hxmkj9og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798882;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ezUh4WnQhYd3IKA4rHByN3NMO4QceqoTZc5Kdsah+vg=;
	b=FMcH/xe9p7V8dPWec47Huqwkf9pd6yBy63lUpPzAXx1/MZSHjhZEGIWdhvPY2DcxjFa4
	 tBSG1tP2Y9zX4wkuEwDHa+N24CQGud03bfmZcIa8zGc8Yo4KGTTSshSHOGPAhDXmZptGM
	 b09OvitgzME+Qt/Y9UxqYoCB7W+XPIzzxZ/4vYHt2kN46Jhj0jghEj/sUWhJ2b3HmJTcL
	 acrRXE3uQDxBw/L3EQ5Ei4/04lFyq5I4BoKuIQgXaXdvACT3xU9afynRybaCSTkp29z+f
	 pOk3Ri3ZDGCGipedoX6gokdUFIFTJXP1+FmEYr+10DjChz/JqWJfcmSDtb0teA+MIsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YJ57zQVf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68F6E606A32D
	for <linux-hyperv@vger.kernel.org>; Wed,  9 Dec 2026 06:48:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YJ57zQVf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5A8B1F00A04;
	Wed,  9 Dec 2026 06:48:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796798882;
	bh=ezUh4WnQhYd3IKA4rHByN3NMO4QceqoTZc5Kdsah+vg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YJ57zQVf3lvCA7CsOY7nvngtWM23k6tk71l9swD2GHJrfCZaefmyzYtUAZQlZIHMC
	 nGf35pcByJuLgxXY9I4XgD6JonmDyDPvUawgmzrD2gbYccAX9SEkAYiMP+1lKcxcsK
	 Xqww2o5eYdjpyRmCY+tDrmJ92KIpRCXniGo8XuV0J8i7tZOwHZ4QV3zRJ6Q/NGvvk/
	 xJKLdXIrla3Pxen0eM9GxOIvgymf53JsJkI1WEphs6CJiEyPeBO2CGHRv1aCKSEyaM
	 pfPUuKObZLJvQNXm54M7ZYTmom5vo9mCCJ5xyb69AKOPuoywIPCQKjqEj1FBt4vcvW
	 PjGnZnxztAGNQ==
Message-ID: <sashiko-outbox-258162@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 4/8] x86/apic: Support runtime IRQ isolation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kris Pan" <kris.pan@intel.com>
Cc: linux-hyperv@vger.kernel.org, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com
In-Reply-To: <20261208064413.1613273-5-kris.pan@intel.com>
References: <20261208064413.1613273-1-kris.pan@intel.com>
 <20261208064413.1613273-5-kris.pan@intel.com>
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
Date: Wed, 09 Dec 2026 06:48:01 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] x86/apic: TOCTOU in assign_irq_vector_any_locked() skips
  explicit retry
- [Medium] x86/apic: stale move_in_progress blocks relocation in
  x86_vector_activate()
- [Low] x86/apic: vector_isolation_relocated() masks -ENOSPC
  boot-isolated fallback
--

commit 9e576d9da90f7a611ca8d6dfe5b98640c222a63d
Author: Kris Pan <kris.pan@intel.com>

x86/apic: Support runtime IRQ isolation

This commit integrates x86 APIC vector allocation and activation with
runtime IRQ isolation, marking lapic_controller filterable and the
forwarding x86 and IOMMU interrupt-remapping chips passthrough.

> diff --git a/arch/x86/kernel/apic/vector.c b/arch/x86/kernel/apic/vector.c
> index bddc544653999..3e0dcfd507197 100644
> --- a/arch/x86/kernel/apic/vector.c
> +++ b/arch/x86/kernel/apic/vector.c

[ ... ]

> @@ -302,13 +361,73 @@ static int assign_irq_vector_any_locked(struct irq_=
data *irqd)
>  	if (!assign_vector_locked(irqd, vector_searchmask))
>  		return 0;
> =20
> -	if (node !=3D NUMA_NO_NODE) {
> -		/* Try the node mask */
> -		if (!assign_vector_locked(irqd, cpumask_of_node(node)))
> +	isolate =3D scratch && irq_isolation_active() &&
> +		  irq_isolation_can_filter(policy) &&
> +		  !irqd_affinity_is_managed(policy) && irqd_can_balance(policy);
> +
> +	/*
> +	 * An explicit request is authoritative: if the filtered mask has
> +	 * no vector left, try the full request before any CPU outside it.
> +	 * An automatic placement may relocate to the housekeeping set.
> +	 */
> +	if (isolate && !irq_isolation_affinity_auto(policy) &&
> +	    affmsk !=3D irq_data_get_affinity_mask(policy)) {
> +		cpumask_and(vector_searchmask,
> +			    irq_data_get_affinity_mask(policy),
> +			    cpu_online_mask);
> +		if (!assign_vector_locked(irqd, vector_searchmask))
>  			return 0;
>  	}

[Severity: Medium]
Can re-evaluating irq_isolation_active() here skip the retry of an
explicit affinity request?

If the last runtime-isolated cpuset partition is torn down concurrently
while the filtered subset has no free vectors, irq_isolation_active() can
flip from true in irq_isolation_affinity_mask() to false when computing
isolate (irq_isolation_update() does not take vector_lock):

CPU0                                    CPU1
assign_irq_vector_any_locked()
  irq_isolation_affinity_mask()
    irq_isolation_active() -> true
    affmsk =3D scratch (filtered)
  assign_vector_locked() -> -ENOSPC
                                        irq_isolation_update()
                                          static_branch_disable(
                                            &irq_isolation_key)
  isolate =3D ... &&
    irq_isolation_active() -> false
  if (isolate && ...)                   <-- explicit retry skipped
  assign_vector_locked(cpu_online_mask) <-- leaves explicit mask

Execution then falls through to the node and global online masks,
breaking the explicit affinity request even though the newly unisolated
CPUs inside it have free vectors.  Since affmsk !=3D
irq_data_get_affinity_mask(policy) already proves the mask was filtered,
does the explicit-request retry need to be gated on isolate?

[ ... ]

> @@ -402,6 +521,48 @@ static void x86_vector_deactivate(struct irq_domain =
*dom, struct irq_data *irqd)
>  	raw_spin_unlock_irqrestore(&vector_lock, flags);
>  }
> =20
> +/*
> + * An automatic placement which lost every online target is relocated to
> + * the housekeeping set on purpose, so its effective affinity can be
> + * outside the requested mask without vector space being exhausted.  The
> + * suppression is limited to that case: the chain has to be filterable
> + * and balanceable, and the request itself must have no online,
> + * non-isolated CPU left.  A genuine -ENOSPC fallback on a filterable
> + * chain, and every relocation of an unfiltered or non-balanceable
> + * interrupt, still warns.
> + */
> +static bool vector_isolation_relocated(struct irq_data *irqd)
> +{
> +	const struct cpumask *eff =3D irq_data_get_effective_affinity_mask(irqd=
);
> +	const struct cpumask *req;
> +	struct irq_data *policy;
> +	bool relocated =3D false;
> +	unsigned int cpu;
> +
> +	policy =3D irq_isolation_policy_data(irqd);
> +	req =3D irq_data_get_affinity_mask(policy);
> +
> +	if (!irq_isolation_active() || !irq_isolation_affinity_auto(policy) ||
> +	    irqd_affinity_is_managed(policy) ||
> +	    !irq_isolation_can_filter(policy) || !irqd_can_balance(policy) ||
> +	    cpumask_empty(eff))
> +		return false;
> +
> +	rcu_read_lock();
> +	if (!cpumask_intersects(eff, cpu_online_mask) ||
> +	    housekeeping_runtime_isolated_intersects(eff))
> +		goto out;

[Severity: Low]
Can vector_isolation_relocated() suppress the vector-exhaustion warning
in activate_reserved() when an automatic placement spills onto a
boot-time isolcpus=3Ddomain CPU after -ENOSPC?

Intentional relocation in __irq_isolation_fallback_mask() only targets
HK_TYPE_DOMAIN CPUs.  If those all return -ENOSPC, the node and online
fallbacks in assign_irq_vector_any_locked() only subtract runtime-isolated
CPUs, so allocation can land on a boot-time isolcpus=3Ddomain CPU.

Because housekeeping_runtime_isolated_intersects() returns false for
boot-time isolcpus=3Ddomain CPUs (they are absent from HK_TYPE_DOMAIN_BOOT),
vector_isolation_relocated() returns true and masks the pr_warn().
Checking cpumask_subset(eff, housekeeping_cpumask(HK_TYPE_DOMAIN)) would
distinguish intentional housekeeping relocation from an -ENOSPC spill.

[ ... ]

> @@ -463,21 +626,39 @@ static int x86_vector_activate(struct irq_domain *d=
om, struct irq_data *irqd,
>  {
>  	struct apic_chip_data *apicd =3D apic_chip_data(irqd);
>  	unsigned long flags;
> +	bool moved =3D false;
>  	int ret =3D 0;
> =20
>  	trace_vector_activate(irqd->irq, apicd->is_managed,
>  			      apicd->can_reserve, reserve);
> =20
>  	raw_spin_lock_irqsave(&vector_lock, flags);
> -	if (!apicd->can_reserve && !apicd->is_managed)
> +	if (!apicd->can_reserve && !apicd->is_managed) {
>  		assign_irq_vector_any_locked(irqd);
> -	else if (reserve || irqd_is_managed_and_shutdown(irqd))
> +		moved =3D apicd->move_in_progress;
> +	} else if (reserve || irqd_is_managed_and_shutdown(irqd)) {
>  		vector_assign_managed_shutdown(irqd);
> -	else if (apicd->is_managed)
> +	} else if (apicd->is_managed) {
>  		ret =3D activate_managed(irqd);
> -	else if (apicd->has_reserved)
> +	} else if (apicd->has_reserved) {
>  		ret =3D activate_reserved(irqd);
> +	}
>  	raw_spin_unlock_irqrestore(&vector_lock, flags);
> +	/*
> +	 * The activation may have moved the vector away from a CPU which
> +	 * runtime isolation took over.  This runs while the interrupt is
> +	 * shut down, so no interrupt may arrive on the old vector and
> +	 * complete the move from the ack path; the remapped chips which
> +	 * complete it from their set_affinity wrapper do not run that
> +	 * wrapper during activation either.  Schedule the cleanup so the
> +	 * old vector does not leak; a later set_affinity can still see
> +	 * -EBUSY until the timer frees it, but the leak no longer leaves
> +	 * every call at -EBUSY.  The cleanup is deferred to the old CPU's
> +	 * timer and waits for its IRR to drain, so the activation's IRTE
> +	 * or MSI message update completes before the vector is freed.
> +	 */
> +	if (moved)
> +		vector_schedule_cleanup(&apicd->hw_irq_cfg);
>  	return ret;
>  }

[Severity: Medium]
Can a stale apicd->move_in_progress left across deactivation strand a
re-activated IRQ on a runtime-isolated CPU?

For a non-reservable, non-managed interrupt (such as a non-maskable PCI
MSI without interrupt remapping), if affinity moved from CPU A to CPU B
and free_irq() runs before an interrupt arrives on CPU B,
x86_vector_deactivate() returns early and leaves apicd->move_in_progress
set with apicd->cpu on CPU B.

When CPU B is later runtime-isolated and request_irq() re-activates the
IRQ, every filtered attempt in assign_irq_vector_any_locked() returns
-EBUSY in assign_vector_locked() due to move_in_progress.  The final
unfiltered cpu_online_mask fallback then matches CPU B and returns 0
without moving the vector.

Reading moved =3D apicd->move_in_progress mistakes that stale state for a
new move and calls vector_schedule_cleanup(), which hashes apicd->clist.
Immediately afterward under desc->lock, irq_startup() calls
irq_setup_affinity(), which hits -EBUSY on !hlist_unhashed(&apicd->clist)
and ignores the error without setting IRQD_SETAFFINITY_PENDING, leaving
the started IRQ stranded on the isolated CPU B.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208064413.1613=
273-1-kris.pan@intel.com?part=3D4
