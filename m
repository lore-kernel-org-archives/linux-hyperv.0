Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798454055;
	b=1jfg5dbbyLTI8JzFKKHL6X3wWruk6VmLiabomj4DwM/ArxLeWeR7VFtBpOe0LrybeRxO
	 OEUK88t4gngxZ0xbD3GWLdruPR8vAqVlR8UkFgPsgPCGG8nFy2nfangl0Q92x/+mjEl2F
	 3oC46f1ePHHu1rqTO3CwNRk1zvBlxVsn3xXbks8iQA55sA5nppg1W3TZHATVSP5n2qZM7
	 T4TM+qz2q2IHVFhZEb0KOPdih5y+a6DhGtvy33ZfY/z8N5n6Z/SyzaKjUALnEgW7hRgjc
	 whVJr2AT2NC0tgF5JFSfetNBxUZcO0aQTzfA+mXPey5l4+G3V7cd7AGT+wk1GyJV2PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798454055;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xzrN4mYwjWLnn0Eq+L+2ebYB+S69MLFYUyydXQDyGv8=;
	b=R7cp1YLkSkPkHiF5T23KNXly6wg9+b56vuhKhcp/GEu9HETaMpE5vu1TTp94v9AXk7dz
	 aJehrav/LBI8gvuuhfOfug97VVSmk936x1CU+vPAU6o12OUq8VuSRyQOsywCy8843I7AW
	 I76RiD0zsAzLfp+0m76mY07CKVEdzbuNJisaMCWuQWqsAraX58yxivkX3SKEl3Qnrk3fs
	 72Yz7wQPiLO+7B22ahaqOfL6xMNVx2nK3I8GoryYbWUvdEBgyrnyOIlOss7aKDsSobEk8
	 t985d4tn7/XA/GqToudy5NpMOKYwe3VRlVkW2Tt6bf8R3aufmS642VUEbdHW4styzcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LolxxblI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E066A606A31F
	for <linux-hyperv@vger.kernel.org>; Mon, 28 Dec 2026 10:34:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LolxxblI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67FCE1F000D9;
	Mon, 28 Dec 2026 10:34:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798454054;
	bh=xzrN4mYwjWLnn0Eq+L+2ebYB+S69MLFYUyydXQDyGv8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=LolxxblIebJ60JHcZTyDLAcnxzYbF5gfT7N3xHU7c+o3+Nayqp6xgoV4QO5sPkykd
	 T+zSoU+qwDtOsQeNdWF77ZveeXmlEwAaVQTsBzrPXp8cc0NkFooAenfnR9AvhdggH6
	 WCvE5rBbt+uIjTL6RAORVrhQUOJ4uxmN78STaH3eKX8+mjqXfDaUCBPJNi9jhPnlS0
	 PDX/HahBIs7LW9CfDdnD/ka4rNjUPTli1W1ZeN86vwbyvIN+69H+O2VsaPahT4mp//
	 QciszL9b11gfTfe6Ih102p1NJ6ZUnoHcIdREpFDcVxVNWZ2p7jgGX57Ewp+3r5+lTZ
	 +qZDTWEFjpmpg==
Message-ID: <sashiko-outbox-290232@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 02/13] mshv: retain memory regions until unmap
 succeeds
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wei Hu" <weh@linux.microsoft.com>, linux-hyperv@vger.kernel.org
In-Reply-To: <20261228101345.4087506-3-weh@linux.microsoft.com>
References: <20261026141512.2987985-1-weh@linux.microsoft.com>
 <20261228101345.4087506-1-weh@linux.microsoft.com>
 <20261228101345.4087506-3-weh@linux.microsoft.com>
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
Date: Mon, 28 Dec 2026 10:34:14 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [Medium] mshv: 2M fallback in mshv_region_interval_invalidate() fails
  on 1G SLAT entries
- [Medium] mshv: TOCTOU race on faults_blocked in
  mshv_region_range_fault()
- [Medium] mshv: NULL deref in mshv_debugfs_partition_remove() after
  init unwind failure
- [Medium] mshv: incomplete quarantine for running VPs and
  faults_blocked TOCTOU
- [Medium] mshv: lost-update race on region->faults_blocked in
  mshv_unmap_user_memory()
- [Medium] mshv: hv_unmap_vp_state_page() frees overlay page on error
  leaving dangling ptr
- [Medium] mshv: -EAGAIN deposit retries discard partial progress in
  movable regions
- [Medium] mshv: redundant GPA unmaps before finalization in
  destroy_partition()
- [Low] mshv: unchecked hv_call_withdraw_memory() in
  mshv_partition_ioctl_initialize()
--

commit 054e4e18f4bcf0d921f0239b29dd28356a0503a4
Author: Wei Hu <weh@linux.microsoft.com>

mshv: retain memory regions until unmap succeeds

This commit retains memory regions until a checked UnmapGpaPages hypercall
completes, avoids memory deposits under movable-region locks, and quarantin=
es
partitions whose cleanup fails.

> diff --git a/drivers/hv/mshv_regions.c b/drivers/hv/mshv_regions.c
> index d5f3c75abd899..ad3eec03767de 100644
> --- a/drivers/hv/mshv_regions.c
> +++ b/drivers/hv/mshv_regions.c

[ ... ]

> @@ -432,27 +567,53 @@ static int mshv_region_range_fault(struct mshv_mem_=
region *region,
>  	range.start =3D region->start_uaddr + page_offset * HV_HYP_PAGE_SIZE;
>  	range.end =3D range.start + page_count * HV_HYP_PAGE_SIZE;
> =20
> -again:
> +retry:
> +	deposit_status =3D 0;
> +	retry_seq =3D false;
> +	mm =3D NULL;
> +	down_read(&region->mreg_fault_lock);
> +	if (READ_ONCE(region->faults_blocked) ||
> +	    !mmget_not_zero(region->mreg_mni.mm)) {
> +		ret =3D -ECANCELED;
> +		goto out_unlock_faults;
> +	}
> +	mm =3D region->mreg_mni.mm;
> +
>  	ret =3D hmm_range_fault_unlocked_timeout(&range, 0);
>  	if (ret)
> -		goto out;
> +		goto out_unlock_faults;
> =20
>  	mutex_lock(&region->mreg_mutex);
> -
>  	if (mmu_interval_read_retry(range.notifier, range.notifier_seq)) {
>  		mutex_unlock(&region->mreg_mutex);
> -		cond_resched();
> -		goto again;
> +		retry_seq =3D true;
> +		goto out_unlock_faults;
>  	}
> =20
>  	for (i =3D 0; i < page_count; i++)
>  		region->mreg_pages[page_offset + i] =3D hmm_pfn_to_page(pfns[i]);
> =20
> -	ret =3D mshv_region_remap_pages(region, region->hv_map_flags,
> -				      page_offset, page_count);
> -
> +	ret =3D mshv_region_remap_pages_nodeposit(region, region->hv_map_flags,
> +						page_offset, page_count,
> +						&deposit_status);
>  	mutex_unlock(&region->mreg_mutex);

[Severity: Medium]
Can mshv_region_range_fault() still install GPA mappings after a failed
invalidation sets region->faults_blocked?

mshv_region_interval_invalidate() sets faults_blocked under mreg_mutex
without taking mreg_fault_lock, while mshv_region_range_fault() only checks
faults_blocked before hmm_range_fault_unlocked_timeout() samples
notifier_seq:

CPU0                                  CPU1
mshv_region_range_fault()
  down_read(&region->mreg_fault_lock)
  READ_ONCE(region->faults_blocked)
    -> false
  hmm_range_fault_unlocked_timeout()
                                      mshv_region_interval_invalidate()
                                        mutex_lock(&region->mreg_mutex)
                                        mmu_interval_set_seq()
                                        WRITE_ONCE(region->faults_blocked,
                                                   true)
                                        mutex_unlock(&region->mreg_mutex)
    mmu_interval_read_begin()
  mutex_lock(&region->mreg_mutex)
  mmu_interval_read_retry() -> false
  mshv_region_remap_pages_nodeposit() <-- maps into blocked region

Because CPU0 samples notifier_seq after CPU1 finishes,
mmu_interval_read_retry() returns false and new pages are mapped into the
failed, quarantined region.  Re-checking READ_ONCE(region->faults_blocked)
under mreg_mutex would close this window.

> +out_unlock_faults:
> +	up_read(&region->mreg_fault_lock);
> +	if (mm)
> +		mmput(mm);
> +	if (retry_seq) {
> +		cond_resched();
> +		goto retry;
> +	}
> +	if (ret =3D=3D -EAGAIN && deposit_status) {
> +		ret =3D hv_deposit_memory(region->partition->pt_id,
> +					deposit_status);
> +		if (!ret) {
> +			cond_resched();
> +			goto retry;
> +		}
> +	}

[Severity: Medium]
Does retrying from retry: after a memory deposit discard all partial progre=
ss
made before -EAGAIN?

hv_do_map_gpa_hcall() breaks out on -EAGAIN without reporting done, and
mshv_region_remap_pages_nodeposit() returns without reporting completed
chunks.  Since mshv_region_handle_gfn_fault() faults 512 pages per intercept
while HV_MAP_GPA_BATCH_SIZE is 509, every non-2M fault spans at least two
batches; hitting -EAGAIN on a later batch or chunk re-runs the full 512-page
HMM walk and remaps already-mapped pages from offset 0.  The same discard
happens in mshv_region_interval_invalidate(), where the fallback re-process=
es
the full range from page_offset even after earlier chunks succeeded.

[ ... ]

> @@ -516,35 +693,64 @@ static bool mshv_region_interval_invalidate(struct =
mmu_interval_notifier *mni,
> =20
>  	page_offset =3D HVPFN_DOWN(mstart - region->start_uaddr);
>  	page_count =3D HVPFN_DOWN(mend - mstart);
> +	inv_offset =3D page_offset;
> +	inv_count =3D page_count;
> =20
> -	if (mmu_notifier_range_blockable(range))
> -		mutex_lock(&region->mreg_mutex);
> -	else if (!mutex_trylock(&region->mreg_mutex))
> -		goto out_fail;
> -
> +	mutex_lock(&region->mreg_mutex);
>  	mmu_interval_set_seq(mni, cur_seq);
> =20
> -	ret =3D mshv_region_remap_pages(region, HV_MAP_GPA_NO_ACCESS,
> -				      page_offset, page_count);
> -	if (ret)
> -		goto out_unlock;
> +	if (region->mapping_may_exist && page_count) {
> +		u64 deposit_status =3D 0;
> =20
> -	mshv_region_invalidate_pages(region, page_offset, page_count);
> +		/*
> +		 * Never deposit memory from an MMU notifier callback. If
> +		 * splitting a 2M mapping needs a deposit, widen to the
> +		 * enclosing 2M-aligned range within the region so no split is
> +		 * needed, and fall back to UnmapGpaPages if remapping still
> +		 * fails.
> +		 */
> +		ret =3D mshv_region_remap_pages_nodeposit(region,
> +							HV_MAP_GPA_NO_ACCESS,
> +							page_offset, page_count,
> +							&deposit_status);
> +		if (ret) {
> +			u64 gfn =3D region->start_gfn + page_offset;
> +			u64 reg_end =3D region->start_gfn + region->nr_pages;
> +			u64 aligned =3D ALIGN_DOWN(gfn, HV_PAGES_PER_LARGE_PAGE);
> +			u64 start_gfn =3D max(region->start_gfn, aligned);
> +			u64 end_gfn =3D gfn + page_count;
> +			u64 rem =3D end_gfn & (HV_PAGES_PER_LARGE_PAGE - 1);
> +
> +			if (rem)
> +				end_gfn +=3D min(HV_PAGES_PER_LARGE_PAGE - rem,
> +					       reg_end - end_gfn);
> +
> +			inv_offset =3D start_gfn - region->start_gfn;
> +			inv_count =3D end_gfn - start_gfn;
> +			ret =3D mshv_region_invalidate_fallback(region, start_gfn,
> +							      inv_count, ret,
> +							      deposit_status);
> +		}
> +	}

[Severity: Medium]
Can this 2M-aligned fallback still fail with insufficient memory if Hyper-V
coalesced the mapping into a 1G SLAT entry?

As noted in commit 98e0fc32e53d ("mshv: support 1G hugepages by passing them
as 2M-aligned chunks"), Hyper-V coalesces contiguous 2M-aligned chunks into
1G SLAT mappings when alignment permits.  A sub-1G invalidation widened only
to 2M boundaries still requires splitting the 1G SLAT entry, so both 2M
fallback hypercalls fail when the partition pool is exhausted; the notifier
then clears mreg_pages[] and returns true, allowing the host to free pages
still mapped to the guest.  Widening the fallback to the enclosing 1G
boundary clamped to the region would avoid the split.

[ ... ]

> diff --git a/drivers/hv/mshv_root_main.c b/drivers/hv/mshv_root_main.c
> index 1a0739aee4138..5230f517d8f00 100644
> --- a/drivers/hv/mshv_root_main.c
> +++ b/drivers/hv/mshv_root_main.c

[ ... ]

> @@ -1431,33 +1487,65 @@ mshv_unmap_user_memory(struct mshv_partition *par=
tition,
>  		       struct mshv_user_mem_region *mem)
>  {
>  	struct mshv_mem_region *region;
> +	bool was_blocked;
> +	long ret;

[ ... ]

> +	was_blocked =3D READ_ONCE(region->faults_blocked);
> +	WRITE_ONCE(region->faults_blocked, true);
> +	hlist_del_init(&region->hnode);
>  	spin_unlock(&partition->pt_mem_regions_lock);
> =20
> -	mshv_region_put(region);
> +	/* Drain admitted faults, then serialize against the notifier remap. */
> +	down_write(&region->mreg_fault_lock);
> +	mutex_lock(&region->mreg_mutex);
> +	ret =3D mshv_region_unmap(region);
> +	if (ret)
> +		goto restore_region;

[ ... ]

> +restore_region:
> +	/* Restore lookup visibility before allowing remappers to proceed. */
> +	spin_lock(&partition->pt_mem_regions_lock);
> +	hlist_add_head(&region->hnode, &partition->pt_mem_regions);
> +	WRITE_ONCE(region->faults_blocked, was_blocked);
> +	spin_unlock(&partition->pt_mem_regions_lock);

[Severity: Medium]
Can restoring was_blocked here overwrite a permanent faults_blocked =3D true
set by a concurrent MMU notifier failure?

was_blocked is sampled under pt_mem_regions_lock without holding mreg_mutex,
while mshv_region_interval_invalidate() sets faults_blocked under mreg_mutex
only:

CPU0                                  CPU1
mshv_unmap_user_memory()
  spin_lock(&pt_mem_regions_lock)
  was_blocked =3D region->faults_blocked
    -> false
  region->faults_blocked =3D true
  spin_unlock(&pt_mem_regions_lock)
                                      mshv_region_interval_invalidate()
                                        mutex_lock(&region->mreg_mutex)
                                        /* invalidation fails */
                                        region->faults_blocked =3D true
                                        mutex_unlock(&region->mreg_mutex)
                                        mshv_quarantine_partition()
  down_write(&region->mreg_fault_lock)
  mutex_lock(&region->mreg_mutex)
  mshv_region_unmap() -> error
  region->faults_blocked =3D was_blocked
    <-- overwrites true with false

If mshv_region_unmap() fails, faults are re-enabled on a failed, quarantined
region.  Separating permanent fault blocking from temporary unmap blocking
would avoid this lost update.

[ ... ]

> @@ -1641,7 +1743,12 @@ mshv_partition_ioctl_initialize(struct mshv_partit=
ion *partition)
>  	return 0;
> =20
>  finalize_partition:
> -	hv_call_finalize_partition(partition->pt_id);
> +	if (hv_call_finalize_partition(partition->pt_id)) {
> +		partition->pt_initialized =3D true;
> +		mshv_quarantine_partition(partition);
> +		return ret;
> +	}
> +	mshv_partition_clear_mapped(&partition->pt_mem_regions);

[Severity: Medium]
Can setting pt_initialized =3D true here cause a NULL pointer dereference in
mshv_debugfs_partition_remove() during teardown?

This error path is reached when mshv_debugfs_partition_create() fails, which
leaves partition->pt_stats_dentry NULL.  When the partition fd is later
closed, destroy_partition() sees pt_initialized =3D=3D true and calls
mshv_debugfs_partition_remove(), which passes the NULL dentry to
partition_debugfs_remove():

drivers/hv/mshv_debugfs.c:partition_debugfs_remove() {
    ...
	pstats =3D dentry->d_inode->i_private;

	debugfs_remove_recursive(dentry->d_parent);
    ...
}

With CONFIG_DEBUG_FS enabled, dereferencing dentry->d_inode crashes the
kernel.

>  withdraw_mem:
>  	hv_call_withdraw_memory(U64_MAX, NUMA_NO_NODE, partition->pt_id);
> =20
>  	return ret;

[Severity: Low]
The commit message states that hv_call_withdraw_memory() is checked during
partition initialization unwind as well as teardown, but this call in
mshv_partition_ioctl_initialize() still ignores its return value.

[ ... ]

> @@ -1845,10 +1962,60 @@ remove_partition(struct mshv_partition *partition)
>  	synchronize_rcu();
>  }
> =20
> +void mshv_quarantine_partition(struct mshv_partition *partition)
> +{
> +	if (atomic_xchg(&partition->teardown_quarantined, 1))
> +		return;
> +
> +	/* Retain both the partition and the cleanup code indefinitely. */
> +	__module_get(THIS_MODULE);
> +}

[Severity: Medium]
Does mshv_quarantine_partition() stop VPs that are already running inside
MSHV_RUN_VP?

teardown_quarantined is only checked on ioctl entry in mshv_vp_ioctl() and
mshv_partition_ioctl(), and mshv_quarantine_partition() never suspends VPs =
or
wakes vp->run.vp_suspend_queue.  When mshv_region_interval_invalidate()
fails, quarantines the partition, and returns true so the host can free the
pages, already-running VPs continue executing with live SLAT mappings to
those pages.  In addition, mshv_region_range_fault() never checks
teardown_quarantined, so those running VPs can continue faulting pages into
other movable regions on the quarantined partition.

[ ... ]

> @@ -1864,16 +2031,44 @@ static void destroy_partition(struct mshv_partiti=
on *partition)
> =20
>  	trace_mshv_destroy_partition(partition->pt_id);
> =20
> +	/*
> +	 * Best-effort unmap every region before finalization. Keep faults
> +	 * blocked even if an unmap fails; finalization revokes remaining GPA
> +	 * mappings for initialized partitions.
> +	 */
> +	hlist_for_each_entry(region, &partition->pt_mem_regions, hnode) {
> +		int unmap_ret;
> +
> +		spin_lock(&partition->pt_mem_regions_lock);
> +		WRITE_ONCE(region->faults_blocked, true);
> +		spin_unlock(&partition->pt_mem_regions_lock);
> +
> +		down_write(&region->mreg_fault_lock);
> +		mutex_lock(&region->mreg_mutex);
> +		unmap_ret =3D mshv_region_unmap(region);
> +		mutex_unlock(&region->mreg_mutex);
> +		up_write(&region->mreg_fault_lock);
> +
> +		if (unmap_ret)
> +			pt_err(partition,
> +			       "Failed to unmap region at GFN %#llx: %d\n",
> +			       region->start_gfn, unmap_ret);
> +		else if (region->mreg_type =3D=3D MSHV_REGION_TYPE_MEM_MOVABLE)
> +			mshv_region_movable_fini(region);
> +	}

[Severity: Medium]
Is it necessary to call mshv_region_unmap() on every region before
mshv_teardown_finalize_partition() for initialized partitions?

For an initialized partition, finalization immediately bulk-unmaps all GPA
mappings and clears mapping_may_exist, and if finalization fails the
partition is quarantined regardless of prior unmap attempts.  Unmapping eve=
ry
region beforehand adds O(total guest memory) synchronous UnmapGpaPages
hypercalls (in 512-page batches) on every VM shutdown, even for sparsely
faulted movable regions.

[ ... ]

> @@ -1883,56 +2078,88 @@ static void destroy_partition(struct mshv_partiti=
on *partition)
>  					    vp->vp_stats_pages);
> =20
>  			if (vp->vp_register_page) {
> -				(void)hv_unmap_vp_state_page(partition->pt_id,
> -							     vp->vp_index,
> -							     HV_VP_STATE_PAGE_REGISTERS,
> -							     virt_to_page(vp->vp_register_page),
> -							     input_vtl_zero);
> -				vp->vp_register_page =3D NULL;
> +				u64 pt_id =3D partition->pt_id;
> +				u32 type =3D HV_VP_STATE_PAGE_REGISTERS;
> +
> +				page =3D virt_to_page(vp->vp_register_page);
> +				if (!hv_unmap_vp_state_page(pt_id, vp->vp_index,
> +							    type, page,
> +							    input_vtl_zero))
> +					vp->vp_register_page =3D NULL;
>  			}

[Severity: Medium]
Does keeping vp->vp_register_page (and vp_intercept_msg_page / vp_ghcb_page)
non-NULL on failure leave dangling pointers to a freed page on L1VH?

hv_unmap_vp_state_page() unconditionally frees the overlay page even when t=
he
hypercall fails:

drivers/hv/mshv_root_hv_call.c:hv_unmap_vp_state_page() {
	int ret =3D hv_call_unmap_vp_state_page(partition_id, vp_index, type, inpu=
t_vtl);

	if (mshv_use_overlay_gpfn() && state_page)
		__free_page(state_page);

	return ret;
}

When mshv_use_overlay_gpfn() is true and the unmap fails, the page is
returned to the page allocator while still mapped by the hypervisor, and
destroy_partition() leaves the VP state page pointers dangling.  Guarding
__free_page(state_page) with !ret would keep the page retained on failure.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228101345.4087=
506-1-weh@linux.microsoft.com?part=3D2
