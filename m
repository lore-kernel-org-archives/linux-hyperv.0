Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453725;
	b=FqVPjNY0Ws5eaCr0AmZzVHIbyYooolwUjrPudKEI1hQLDIdRyToZmGQ0cn339oi10Jyd
	 i5XZKIPmEBXlpEKM7Db9mPp/DkK2PXBd2oltA3cNLokuGwweRofnCcqo89vfT3VzJsjsW
	 Hz7wK1Bgd5udoSgzTPCYLDaGBsvh/SK/9GFh26RE4FHbelfEF419AQRQO3M7iq3AXrh0Y
	 l4PFDghpT5aI2bFN9g9Y06ffoJMXlkuqx0FttelA9lGQrNphL1HjHphTS/DCrpY5cUoEP
	 cusgXLUbSFlgD/zAeYYPfA2Re59FDcnNz6CaNT62kGw/f2l8si/Lf2h3d8MrJu7bOqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453725;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=h8RfIGhEI703uhJWxOeAFrGn1IG6TGIpcmyeenTj9Lo=;
	b=VN1OGLqrUKcqOWYIAq2wD8YUDBStuPYrqhtnL+raW4iiHgWu7oSZ5FbvkRFnMV7uameK
	 SLVanlmVfPMfl2rkDrSaQlU0brSCGHxpOJaGOJVcWez9gzy8XzPugCTLFQ0maHaGh5bN8
	 voepNmDW1VMN0j9WZMrdoUhRMJ4BtrdKyW8u3fFKy1y1IWUcDVXAdQF4e2KDC6iyXvmRs
	 Q5KnJUTCXBp6/wLChGZvwkSegZVhw8JbPB5Zo/iyVmYeUPGMuxRer91xxBjyvir96gnOs
	 s5N8mQeyk+TZMEClid7AmRAQ2JrcXjTcF2IeXvJ81YZP/gwumggw9le51KtEsD6C24g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FC2BoWJA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7844606A31F
	for <linux-hyperv@vger.kernel.org>; Mon, 28 Dec 2026 10:28:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FC2BoWJA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6467F1F000D9;
	Mon, 28 Dec 2026 10:28:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798453724;
	bh=h8RfIGhEI703uhJWxOeAFrGn1IG6TGIpcmyeenTj9Lo=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=FC2BoWJA30LKNQw3VBMHWA5JEHCmTDhoSHRGur326PBIl6GvydMOSasU6ByngF9A1
	 6dE6EWKUG9pUc6m28KZpyrULcj1OuK2/dtshsS+yDa69gi2tDqsOk0IyauNifTv1zp
	 YniPVhVA/B6DZcPkjGF9++0EtM+ms5vdUKO34W2UQKUftC6ky78N+t7lW6LG4YmS2v
	 nV8BYh3MuzflcvKowmymuEjKeYHJKkUtJFSBJU/D9FDcJZfcC9Xl5173u3Zv4dYyaf
	 8XXuLW5D5vEAFT3nswTe8E5mLbq0yTJdPmp7JUW7BQ0UTeC9fAuLFvochdFjSmLMx1
	 k4OfwmknD9VuQ==
Message-ID: <sashiko-outbox-290222@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 08/13] mshv: track per-page host access for encrypted
 regions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wei Hu" <weh@linux.microsoft.com>, linux-hyperv@vger.kernel.org
In-Reply-To: <20261228101345.4087506-9-weh@linux.microsoft.com>
References: <20261026141512.2987985-1-weh@linux.microsoft.com>
 <20261228101345.4087506-1-weh@linux.microsoft.com>
 <20261228101345.4087506-9-weh@linux.microsoft.com>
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
Date: Mon, 28 Dec 2026 10:28:44 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] mshv: IRQ-off xa_destroy() stall and slab bloat in PFN
  duplicate audit
- [Medium] mshv: single-partition PFN audit allows cross-partition SPA
  aliasing
- [Medium] mshv: bitmap_fill() overflow in
  mshv_region_host_access_init() near UINT_MAX
- [Medium] mshv: quadratic O(M * N) PFN rescan under pt_mutex on region
  mapping
- [Medium] mshv: per-4K-page atomic assign_bit() overhead in host-access
  updates
- [Medium] mshv: mshv_region_share() demotes 2M pages to 4K on unaligned
  run ends
- [Low] mshv: undocumented locking contract on new host-access fields
  and helpers
--

commit 079d72db4c85cd9abd9dbe9c1219019ce3f5248e
Author: Wei Liu <wei.liu@kernel.org>

mshv: track per-page host access for encrypted regions

This commit tracks per-4K-page host access permissions and ownership for
pinned encrypted regions using four per-region bitmaps, hardens
hv_call_modify_spa_host_access() completion handling, and adds duplicate
PFN auditing and mshv_region_reclaim().

> diff --git a/drivers/hv/mshv_regions.c b/drivers/hv/mshv_regions.c
> index ad3eec03767de..021c342284cf2 100644
> --- a/drivers/hv/mshv_regions.c
> +++ b/drivers/hv/mshv_regions.c

[ ... ]

> @@ -231,51 +236,353 @@ struct mshv_mem_region *mshv_region_create(u64 gue=
st_pfn, u64 nr_pages,
>  	return region;
>  }
> =20
> -static int mshv_region_chunk_share(struct mshv_mem_region *region,
> -				   u32 flags,
> -				   u64 page_offset, u64 page_count,
> -				   bool huge_page)
> +int mshv_region_host_access_init(struct mshv_mem_region *region)
> +{
> +	unsigned int nr_pages;
> +	unsigned int longs;
> +	size_t bytes;
> +
> +	if (region->nr_pages > UINT_MAX)
> +		return -E2BIG;
> +
> +	nr_pages =3D region->nr_pages;
> +	longs =3D BITS_TO_LONGS(nr_pages);
> +	bytes =3D array_size(longs, sizeof(unsigned long));
> +	region->host_access_read =3D kvcalloc(4, bytes, GFP_KERNEL);
> +	if (!region->host_access_read)
> +		return -ENOMEM;
> +
> +	region->host_access_write =3D region->host_access_read + longs;
> +	region->host_access_exclusive =3D region->host_access_write + longs;
> +	region->host_access_uncertain =3D
> +		region->host_access_exclusive + longs;
> +	bitmap_fill(region->host_access_read, nr_pages);
> +	bitmap_fill(region->host_access_write, nr_pages);
> +	return 0;
> +}

[Severity: Medium]
Can bitmap_fill() overflow and leave host_access_read and host_access_write
zeroed when region->nr_pages is near UINT_MAX?

bitmap_fill() computes unsigned int len =3D bitmap_size(nbits), which expan=
ds
to ALIGN(nbits, BITS_PER_LONG) / BITS_PER_BYTE in 32-bit unsigned int
arithmetic.  For nr_pages in [UINT_MAX - 62, UINT_MAX], ALIGN() wraps to 0
so memset(dst, 0xff, 0) writes nothing.

mshv_region_host_access_set() then sees old =3D=3D 0 instead of
MSHV_HOST_ACCESS_BASELINE when pages become exclusive and never increments
host_nonbaseline_pages, so mshv_region_host_access_is_baseline() falsely
returns true and allows pages with revoked host SLAT access to be unpinned
and returned to the host allocator.  Capping region->nr_pages at
ALIGN_DOWN(UINT_MAX, BITS_PER_LONG) or using memset(..., 0xff, bytes) avoids
the wraparound.

> +static int mshv_check_dup_pfns_list(struct hlist_head *head,
> +				    struct xarray *pfns)
> +{
> +	struct mshv_mem_region *existing;
> +	u64 i;
> +
> +	hlist_for_each_entry(existing, head, hnode) {
> +		if (existing->mreg_type !=3D MSHV_REGION_TYPE_MEM_PINNED)
> +			continue;
> +		for (i =3D 0; i < existing->nr_pages; i++) {
> +			mshv_user_loop_cond_resched(i + 1);
> +			if (!existing->mreg_pages[i])
> +				continue;
> +			if (xa_load(pfns, page_to_pfn(existing->mreg_pages[i])))
> +				return -EEXIST;
> +		}
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
Does rescanning every existing pinned region on each new map introduce
quadratic O(M * N) scaling under partition->pt_mutex?

Because the temporary XArray is discarded after each call, adding the k-th
pinned region walks every 4K page of all previously mapped pinned regions
with xa_load() while mshv_partition_ioctl() holds partition->pt_mutex.
Even adding a single 4 KiB region to a partition with 128 GiB already mapped
performs ~33.5 million radix-tree lookups under pt_mutex, stalling
concurrent partition ioctls during multi-region setup or memory hotplug.

Maintaining a persistent PFN or extent index instead of rescanning existing
regions would avoid this.

> +int mshv_region_check_duplicate_pfns(struct mshv_mem_region *region)
> +{
> +	struct mshv_partition *partition =3D region->partition;
> +	DEFINE_XARRAY(pfns);
> +	u64 i;
> +	int ret =3D 0;
> +
> +	lockdep_assert_held(&partition->pt_mutex);
> +
> +	/* Index new PFNs temporarily to reject aliased pages. */
> +	for (i =3D 0; i < region->nr_pages; i++) {
> +		ret =3D xa_insert(&pfns, page_to_pfn(region->mreg_pages[i]),
> +				region, GFP_KERNEL);
> +		if (ret) {
> +			if (ret =3D=3D -EBUSY)
> +				ret =3D -EEXIST;
> +			goto out;
> +		}
> +		mshv_user_loop_cond_resched(i + 1);
> +	}
> +
> +	ret =3D mshv_check_dup_pfns_list(&partition->pt_mem_regions, &pfns);

[Severity: Medium]
Is auditing duplicate PFNs only within partition->pt_mem_regions sufficient
when Hyper-V SPA host-access ownership is host-global?

mshv_region_check_duplicate_pfns() only scans pinned regions of a single
partition under its private pt_mutex, skipping other active partitions in
mshv_root.pt_htable and movable regions, with no cross-partition lock around
mshv_prepare_pinned_region().

Two partitions mapping the same shared backing memory (such as MAP_SHARED or
memfd) both pass this check.  An encrypted partition can then revoke host
SLAT access on PFNs actively mapped into another partition, or two encrypted
partitions can race host-global SPA transitions (including
ACQUIRE+MAKE_SHARED and permission-only calls that pass partition_id =3D 0 =
via
mshv_host_access_partition_id()) behind each other's per-region bitmaps,
desynchronizing host-access tracking and permitting premature unpinning or
quarantine failures.

> +
> +out:
> +	xa_destroy(&pfns);
> +	return ret;
> +}

[Severity: High]
Will building and destroying a per-4K-page XArray here cause long
IRQ-disabled stalls, an RCU callback storm, and large transient slab usage
on large SNP VMs?

xa_destroy() acquires xas_lock_irqsave() and holds local hardware IRQs
disabled across the entire xas_free_nodes() walk, queueing call_rcu() via
xa_node_free() for every xa_node even though pfns is a private stack-local
XArray.

For a 64 GiB to 512 GiB SNP VM region (16.7M to 134M 4K pages), this
allocates ~153 MiB to ~1.23 GiB of transient xa_node slab memory and holds
IRQs off for hundreds of milliseconds to seconds during teardown, risking
hard lockups, missed timers/IPIs, and RCU callback overload.

[ ... ]

> +static void mshv_region_host_access_set(struct mshv_mem_region *region,
> +					u64 index, u8 state)
> +{
> +	u8 old =3D mshv_region_host_access_get(region, index);
> +
> +	if (mshv_host_access_state_is_baseline(old) &&
> +	    !mshv_host_access_state_is_baseline(state))
> +		region->host_nonbaseline_pages++;
> +	else if (!mshv_host_access_state_is_baseline(old) &&
> +		 mshv_host_access_state_is_baseline(state))
> +		region->host_nonbaseline_pages--;
> +
> +	assign_bit(index, region->host_access_read,
> +		   state & MSHV_HOST_ACCESS_READ);
> +	assign_bit(index, region->host_access_write,
> +		   state & MSHV_HOST_ACCESS_WRITE);
> +	assign_bit(index, region->host_access_exclusive,
> +		   state & MSHV_HOST_ACCESS_EXCLUSIVE);
> +	assign_bit(index, region->host_access_uncertain,
> +		   state & MSHV_HOST_ACCESS_UNCERTAIN);
> +}

[Severity: Medium]
Do the four bitmaps need atomic assign_bit() updates and a second bitmap
read for every 4K page?

assign_bit() expands to atomic set_bit()/clear_bit(), even though
host_nonbaseline_pages right above is updated non-atomically because callers
are externally serialized.  Every caller also calls
mshv_region_host_access_get() right before calling
mshv_region_host_access_set(), and mshv_apply_region_host_access() runs this
per 4K page even for 2M huge-page chunks, resulting in 67M to 536M atomic
RMWs per unshare or share on 64 to 512 GiB SNP VMs.

Using non-atomic __assign_bit() (or word-wise bitmap_set()/bitmap_clear()
for uniform ranges) and passing old_state from callers avoids both the
atomic RMW overhead and the redundant bitmap reads.

[ ... ]

> +		/*
> +		 * One call may cover only pages with identical restore state.
> +		 */
> +		for (count =3D 1; offset + count < region->nr_pages; count++) {
> +			u8 next =3D mshv_region_host_access_get(region,
> +							      offset + count);
> =20
> -	return mshv_region_process_range(region, flags,
> -					 0, region->nr_pages,
> -					 mshv_region_chunk_share);
> +			if (next !=3D state)
> +				break;
> +			mshv_user_loop_cond_resched(count);
> +		}
> +
> +		ret =3D mshv_region_process_range(region, flags, offset, count,
> +						mshv_region_chunk_share);

[Severity: Medium]
Does passing an unaligned run length to mshv_region_process_range() demote
all leading 2M huge pages in that run to 4K operations?

mshv_chunk_stride() requires both gfn and the entire remaining page_count to
be 2M-aligned:

drivers/hv/mshv_regions.c:mshv_chunk_stride() {
	...
	if (page_count < PTRS_PER_PMD ||
	    !IS_ALIGNED(gfn, PTRS_PER_PMD) ||
	    !IS_ALIGNED(page_count, PTRS_PER_PMD))
		return 1;
	...
}

Whenever a run's end GFN is not 2M-aligned (for example, after a single 4K
page at a non-2M-aligned offset has been transitioned to a different state,
or after a partial unshare failure), no offset in the run can have both
gfn + c and count - c 2M-aligned.  Every leading 2M huge page in the run
then falls back to 4K stride 1 without
HV_MODIFY_SPA_PAGE_HOST_ACCESS_LARGE_PAGE, causing up to 512x hypercall
amplification during recovery, unmap, and reclaim in addition to the
per-4K-page scan above.

Splitting the 2M-aligned portion of each run from any unaligned tail (or
dropping the remaining page_count alignment check in mshv_chunk_stride())
and scanning bitmaps word-at-a-time would preserve the 2M fast path.

> diff --git a/drivers/hv/mshv_root.h b/drivers/hv/mshv_root.h
> index e876b9c67dd4a..a422608938354 100644
> --- a/drivers/hv/mshv_root.h
> +++ b/drivers/hv/mshv_root.h
> @@ -91,6 +91,15 @@ struct mshv_mem_region {
>  	u32 hv_map_flags;
>  	/* True until a checked hypervisor unmap has completed. */
>  	bool mapping_may_exist;
> +	/*
> +	 * SNP host access is tracked per 4K page. The four bitmaps are one
> +	 * contiguous allocation rooted at host_access_read.
> +	 */
> +	unsigned long *host_access_read;
> +	unsigned long *host_access_write;
> +	unsigned long *host_access_exclusive;
> +	unsigned long *host_access_uncertain;
> +	u64 host_nonbaseline_pages;
>  	struct mshv_partition *partition;

[Severity: Low]
Should the locking contract for these host-access fields and the new
cross-file helpers be documented and enforced with lockdep_assert_held()?

mshv_region_host_access_set() performs a multi-bitmap read-modify-write and
non-atomic updates to host_nonbaseline_pages, so callers must serialize
access externally.  Neither these struct fields nor the new cross-file
helpers (mshv_region_host_access_init(), mshv_region_host_access_get(),
mshv_apply_host_access(), mshv_region_host_access_is_baseline(),
mshv_region_host_access_uncertain(), and mshv_region_reclaim()) document
whether partition->pt_mutex, region->mreg_mutex, or refcount-zero teardown
serialization is required, and unlike mshv_region_check_duplicate_pfns()
they omit lockdep_assert_held().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228101345.4087=
506-1-weh@linux.microsoft.com?part=3D8
