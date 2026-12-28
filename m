Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453829;
	b=rNEdqpl8xDAc++Hsf7ZT8L+aWvw620/a4Mf5MYG/jonnNblssbnggXAO5+fiD/WLLQ0O
	 aKxHQGnXw412R8m8u/N7IToDdrDQ6xp2W3IElfci3O3g21HJj27ZL7Av5kT6uG9X+DJyO
	 oBhNPfnocZxtMtHHwJKrguAdK5XcnCaU2s/8kuAHM4nBEm7Y8g/ez5EG997GTtcWv4zhP
	 w62XtsADfiwA/BMDkmvl1Nfu4iMENpcNwsXAA5aZ0wkx710d4pDS1Fnb1mXukLWucn3bv
	 sfAcJvQxFsgm7zvNXM8VWsYCxiQfAWY+ZKt8B4Tx28Ur1d7HVvrAE+dDzhkNKLTqDsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453829;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+sa9YAk/spW8GRtaEQ3EX24WUsWOpOk0/GUzKyczhSY=;
	b=JPyicdpbs0tdalxSdh4qjWABLGk5UEbYeJ6vzLSUF9mRohXBjxcD+KHzDX7e56KeHtTh
	 Kq1MxzqGU9QHjPwVDjZMeMtPuBvRybQkUcSLRUJwTEKGlO9Gc69bTiJN5rDJnefAWwmcV
	 v6vZmTGtrhbfj0bFBGd0R46V9OEDMS0w0nnlTJzZiVmSBEsIB+HxOtyYEn9co0wc8yf3W
	 zZL3bg3FvlaBz1I3Px8Z7MsSD661S311+pxY0zMNYseuq4A/sjfn4VLBga1cx8d005PW0
	 u88ry2alAkGt1haBLusyvBZwe7zTOLt2diQOcF8AklVmaAF4t6g78raUoTb9V+syibg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dGM9y2Ig;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E11BF606A31F
	for <linux-hyperv@vger.kernel.org>; Mon, 28 Dec 2026 10:30:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dGM9y2Ig
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67F281F000D9;
	Mon, 28 Dec 2026 10:30:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798453828;
	bh=+sa9YAk/spW8GRtaEQ3EX24WUsWOpOk0/GUzKyczhSY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=dGM9y2IgiuKB77h4MYuwNlvfRZMAna/Dxvo4LhajL3DMCdD3oe8y1F/pJbWKWScCg
	 rzv7Gy1QlsLvSgtGVUKA32yn5apZYvsBuwS9W1vkP+5zi3qw/xkXQs2MZONVSwsSfp
	 dPADVq6gdYDJjxO+9EQEOTbb1GRUvHHJjGYZrox+aajtg1tpE+/iknxM9ogcD3VJ9T
	 5m15PhGCGa6TrmuctzUJf3HM7f4BX0Xn73YgxRgDydvGfQ5Z0L2tKM43MwWYPOnhSQ
	 bhIUvSrtuDAz51hI2mypE72F9Ro1PgfMN4lgP0L9GlFIoS7CaSu6YX4xUE3riZPXTz
	 VuA8VVcH0cEoA==
Message-ID: <sashiko-outbox-290227@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 09/13] mshv: add ordered SEV-SNP teardown and
 retired-region reclamation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wei Hu" <weh@linux.microsoft.com>, linux-hyperv@vger.kernel.org
In-Reply-To: <20261228101345.4087506-10-weh@linux.microsoft.com>
References: <20261026141512.2987985-1-weh@linux.microsoft.com>
 <20261228101345.4087506-1-weh@linux.microsoft.com>
 <20261228101345.4087506-10-weh@linux.microsoft.com>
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
Date: Mon, 28 Dec 2026 10:30:28 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] mshv: hv_call_set_partition_property_raw() misses
  hv_deposit_memory() retry
- [Medium] mshv: NULL deref in partition_debugfs_remove() on failed init
  rollback
- [Medium] mshv: unbounded pt_retired_regions scan under spinlock on
  region creation
- [Medium] mshv: missing cond_resched() across small regions in
  mshv_check_dup_pfns_list()
- [Medium] mshv: redundant mshv_region_invalidate() pass in
  mshv_region_destroy()
--

commit d507de4961b9e4a56628b02741ebef792ea08119
Author: Wei Liu <wei.liu@kernel.org>

mshv: add ordered SEV-SNP teardown and retired-region reclamation

This patch adds a per-partition pt_retired_regions list for SEV-SNP
pinned regions and structures SEV-SNP partition teardown into four
ordered phases covering unmapping, isolation cleanup, finalization, and
host-access reclamation.

> diff --git a/drivers/hv/mshv_regions.c b/drivers/hv/mshv_regions.c
> index 021c342284cf2..0882acf85525e 100644
> --- a/drivers/hv/mshv_regions.c
> +++ b/drivers/hv/mshv_regions.c
> @@ -304,6 +304,9 @@ int mshv_region_check_duplicate_pfns(struct mshv_mem_=
region *region)
>  	}
> =20
>  	ret =3D mshv_check_dup_pfns_list(&partition->pt_mem_regions, &pfns);
> +	if (!ret)
> +		ret =3D mshv_check_dup_pfns_list(&partition->pt_retired_regions,
> +					       &pfns);

[Severity: Medium]
Can scanning pt_retired_regions here run without ever yielding when a
partition accumulates many small retired regions?

mshv_check_dup_pfns_list() calls mshv_user_loop_cond_resched(i + 1)
using the per-region index i, which resets to 0 on every hlist entry.
Because pt_retired_regions grows monotonically on each unmap of an
initialized SEV-SNP partition, scanning arbitrarily many regions with
fewer than 1024 pages performs unbounded xa_load() lookups without
calling cond_resched(), risking soft lockups or RCU stalls on
PREEMPT_NONE and PREEMPT_VOLUNTARY kernels.

Tracking a cumulative counter across regions (or calling cond_resched()
in the outer loop) would avoid this.

[ ... ]

> diff --git a/drivers/hv/mshv_root_hv_call.c b/drivers/hv/mshv_root_hv_cal=
l.c
> index 45a26851654ba..ea9bfd6070c40 100644
> --- a/drivers/hv/mshv_root_hv_call.c
> +++ b/drivers/hv/mshv_root_hv_call.c
> @@ -1106,6 +1106,38 @@ int hv_unmap_stats_page(enum hv_stats_object_type =
type,
> =20
>  #ifdef HV_SUPPORTS_SEV_SNP_GUESTS
> =20
> +/*
> + * Returns the raw hypervisor status without logging failures so callers
> + * can distinguish expected state rejections from genuine errors.
> + */
> +u64 hv_call_set_partition_property_raw(u64 partition_id, u64 property_co=
de,
> +				       u64 property_value,
> +				       void (*complete)(void *, u64 *),
> +				       void *completion_data)
> +{
> +	struct hv_input_set_partition_property *input;
> +	unsigned long flags;
> +	u64 status;
> +
> +	if (!complete)
> +		return HV_STATUS_INVALID_PARAMETER;
> +
> +	local_irq_save(flags);
> +	input =3D *this_cpu_ptr(hyperv_pcpu_input_arg);
> +
> +	memset(input, 0, sizeof(*input));
> +	input->partition_id =3D partition_id;
> +	input->property_code =3D property_code;
> +	input->property_value =3D property_value;
> +	status =3D hv_do_hypercall(HVCALL_SET_PARTITION_PROPERTY, input, NULL);
> +	local_irq_restore(flags);
> +
> +	if (unlikely(hv_result(status) =3D=3D HV_STATUS_CALL_PENDING))
> +		complete(completion_data, &status);
> +
> +	return status;
> +}

[Severity: Medium]
Should hv_call_set_partition_property_raw() (or mshv_snp_set_isol_prop())
retry with hv_deposit_memory() when hv_result_needs_memory(status) is
true, as mshv_ioctl_passthru_hvcall() does?

If Hyper-V requests a memory deposit during destroy_snp_partition_state()
while clearing HV_PARTITION_PROPERTY_ISOLATION_CONTROL or setting
HV_PARTITION_ISOLATION_INSECURE_DIRTY, the transition fails without
retrying.  Phase 3 hv_call_finalize_partition() then fails as well,
causing destroy_partition() to quarantine the partition and permanently
leak the partition, its pinned SNP memory regions, and a module
reference.

> diff --git a/drivers/hv/mshv_root_main.c b/drivers/hv/mshv_root_main.c
> index cd9a5a4ada9ca..472ce1caeac10 100644
> --- a/drivers/hv/mshv_root_main.c
> +++ b/drivers/hv/mshv_root_main.c

[ ... ]

> @@ -1252,7 +1247,7 @@ static int mshv_partition_create_region(struct mshv=
_partition *partition,
>  	struct mshv_mem_region *rg;
>  	u64 nr_pages =3D HVPFN_DOWN(mem->size);
> =20
> -	/* Reject overlapping regions */
> +	/* Reject overlapping regions, including retired ones still mapped */
>  	spin_lock(&partition->pt_mem_regions_lock);
>  	hlist_for_each_entry(rg, &partition->pt_mem_regions, hnode) {
>  		if (mem->guest_pfn + nr_pages <=3D rg->start_gfn ||
> @@ -1261,6 +1256,14 @@ static int mshv_partition_create_region(struct msh=
v_partition *partition,
>  		spin_unlock(&partition->pt_mem_regions_lock);
>  		return -EEXIST;
>  	}
> +	hlist_for_each_entry(rg, &partition->pt_retired_regions, hnode) {
> +		if (!rg->mapping_may_exist ||
> +		    mem->guest_pfn + nr_pages <=3D rg->start_gfn ||
> +		    rg->start_gfn + rg->nr_pages <=3D mem->guest_pfn)
> +			continue;
> +		spin_unlock(&partition->pt_mem_regions_lock);
> +		return -EEXIST;
> +	}
>  	spin_unlock(&partition->pt_mem_regions_lock);

[Severity: Medium]
Does walking pt_retired_regions under pt_mem_regions_lock stall
concurrent vCPU GPA intercepts as retired regions accumulate?

On an initialized SEV-SNP partition, every unmap appends to
pt_retired_regions and entries stay there until destroy_partition(), so
the spinlock hold time grows linearly with lifetime unmaps and contends
with mshv_partition_region_by_gfn_get() on the vCPU intercept path.
Since pt_retired_regions is only accessed under pt_mutex (or in
destroy_partition() at refcount 0), this walk can be moved outside
pt_mem_regions_lock.

[ ... ]

> @@ -2137,32 +2246,233 @@ static void destroy_partition(struct mshv_partit=
ion *partition)
>  		mshv_debugfs_partition_remove(partition);
> =20
>  		/* Deallocates and unmaps everything including vCPUs and GPAs */
> -		if (mshv_teardown_finalize_partition(partition->pt_id)) {
> -			mshv_partition_quarantine_teardown(partition);
> -			return;
> -		}
> +		ret =3D mshv_teardown_finalize_partition(partition->pt_id);
> +		if (ret)
> +			return ret;

[Severity: Medium]
Can mshv_debugfs_partition_remove() hit a NULL pointer dereference here
after a failed MSHV_INITIALIZE_PARTITION rollback?

In mshv_partition_ioctl_initialize(), if mshv_debugfs_partition_create()
fails (leaving partition->pt_stats_dentry NULL) and the rollback
hv_call_finalize_partition() also fails, pt_initialized is set to true
and the partition is quarantined.  When the partition fd is later
closed, mshv_partition_finalize_teardown() calls
mshv_debugfs_partition_remove() -> partition_debugfs_remove(), which
unconditionally dereferences dentry->d_inode->i_private.

Checking partition->pt_stats_dentry for NULL before calling
partition_debugfs_remove() would prevent this.

[ ... ]

> +static int mshv_reclaim_region_list(struct mshv_partition *partition,
> +				    struct hlist_head *head)
> +{
> +	struct mshv_mem_region *region;
> +	int first_error =3D 0;
> +
> +	hlist_for_each_entry(region, head, hnode) {
> +		int ret;
> +
> +		if (!mshv_defer_snp_region(region))
> +			continue;
> +
>  		mutex_lock(&region->mreg_mutex);
> -		mapping_may_exist =3D region->mapping_may_exist;
> +		ret =3D mshv_region_reclaim(region);
>  		mutex_unlock(&region->mreg_mutex);

[Severity: Medium]
Does calling mshv_region_reclaim() here (and in mshv_unmap_user_memory()
for uninitialized SNP partitions) cause mshv_region_invalidate() to scan
and zero mreg_pages[] twice?

mshv_region_reclaim() calls mshv_region_invalidate(), which unpins and
zeroes region->mreg_pages, and then destroy_partition() immediately
calls mshv_region_put() -> mshv_region_destroy(), which invokes
mshv_region_invalidate() again right before vfree(region).  Even when
all entries are NULL, unpin_user_pages() performs a full non-preemptible
scan over nr_pages followed by memset(), adding avoidable teardown
latency and stall time on large-memory SNP guests.

Tracking whether the region is already invalidated (or leaving
invalidation to mshv_region_destroy()) would avoid the second pass.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228101345.4087=
506-1-weh@linux.microsoft.com?part=3D9
