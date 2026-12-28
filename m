Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798454111;
	b=nGqqDq2p+IYNmL1OKr+bGYIY4Kl6NSaV5C1ivpOl81J+YtzifBdDj/4vWiVF/vaN7XBo
	 rZyhIqTebpThxDL1LZ3A4FX1SH1jw7BMsWN1n+R/52Sh31ZwvwEcxjiajbuD3crdFJrlQ
	 vhETjnlkodBxideiwS2hW5dlj4edPQFtyLWdliomcbiWVhinyZOHQtv+41BFIKIqg8kqj
	 nzuUYaIjmS0RzamGWfwSvFwASyWu0tb883FoIuFmb9Y+WPi/3utlBxsGLUHckHPMToMuU
	 j5IArC++eghP8142rWrgaZ73QiUyqJjMFALT9/qKKkCHuoAoxZ3WpxP18byQpACLfdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798454111;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iiARGpmXEoKFKjjYczBalAR7Mzwzr8W+9BntCxeDelM=;
	b=BVMPgslA9Fn1hliei3qDCzqNIDmF+EVZc0JhbR8Hcp2wAsWUrI8SddM2xnn0xwLSgjzD
	 WDRWiC08cX/LZ5pRDCW1ki8VSk7DH9s1SNfASrAJkiYNIdKuuDstIfvSPl3Z23vin2TG9
	 gHS8+0kkXV8G+Jq03jyxjSzrohdgZd1P1CkouwehtWGD2aR3Eoi9dDZDQWaPE6To7OaRL
	 Tdj1/gTmL1tLVM3eRrK+PeFKNFqu/6C7T6HlftrXuTYKG+/tKb1bDeAXlGg05MgJpRN7n
	 V1JetALSZaIAkV/Rd6YmqHFOyvRsjmp4H3TZKroSVc8I/hyiywR4g78oLAghrqR/wog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OVM6Y8+F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32BAB606A31F
	for <linux-hyperv@vger.kernel.org>; Mon, 28 Dec 2026 10:35:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OVM6Y8+F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDD171F000D9;
	Mon, 28 Dec 2026 10:35:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798454110;
	bh=iiARGpmXEoKFKjjYczBalAR7Mzwzr8W+9BntCxeDelM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=OVM6Y8+FDV/iDoY7ci3ydbWUS32rUmIG0oV4EqSZUU3QYqCQ41VffKShFVLbiOJEu
	 oi2aBgiDHlsHVwuOdd85RAle1cPYDB8DElobYHThiGDOTyqJqJV1ePYKrDKQSyfb2G
	 u7XV4T7QLfYjlQ6zv+MrSEUffKD56jBUNrx966jGvdEZtrVlic9aOEuldA/R3Th+be
	 Uw9S+MfVvwHsLHAuJR32hRYQFzS6VdS2gLPG4sKNZ+ovdF+wA6yx5EcQ5uF7IGpMIz
	 /GByuLSs2Jc9ACrWW9VDVSSNboJP7cgwe14RrkjFazzTzwsQ4fKQRdMb+RU1XtA9So
	 z73Ut9xAqZ/RQ==
Message-ID: <sashiko-outbox-290234@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 10/13] mshv: wire SEV-SNP partition ioctls
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wei Hu" <weh@linux.microsoft.com>, linux-hyperv@vger.kernel.org
In-Reply-To: <20261228101345.4087506-11-weh@linux.microsoft.com>
References: <20261026141512.2987985-1-weh@linux.microsoft.com>
 <20261228101345.4087506-1-weh@linux.microsoft.com>
 <20261228101345.4087506-11-weh@linux.microsoft.com>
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
Date: Mon, 28 Dec 2026 10:35:10 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] mshv: 2M host-access ioctl splits 128-page requests into 16
  hypercalls
- [Medium] mshv: per-page region lookup and lock churn in
  mshv_gpfns_to_host_pages()
- [Medium] mshv: redundant O(N log N) heapsorts and 512 KB alloc in
  host-access ioctl
- [Medium] mshv: MSHV_PT_ISOLATION_SNP leaves isolation_host_type unset
  in create_partition
--

commit 64bd9bf0b9a9b633fd457501d38193acf1506c7d
Author: Wei Liu <wei.liu@kernel.org>

mshv: wire SEV-SNP partition ioctls

This commit wires up the five SEV-SNP partition ioctls, enables
MSHV_PT_ISOLATION_SNP partition creation, and uses
mshv_vp_interrupt_pending() in trace_mshv_hvcall_dispatch_vp().

> diff --git a/drivers/hv/mshv_root_main.c b/drivers/hv/mshv_root_main.c
> index 472ce1caeac10..fbd71b82132eb 100644
> --- a/drivers/hv/mshv_root_main.c
> +++ b/drivers/hv/mshv_root_main.c

[ ... ]

> @@ -643,6 +641,74 @@ mshv_partition_region_by_gfn_get(struct mshv_partiti=
on *p, u64 gfn)
>  	return region;
>  }
> =20
> +#ifdef HV_SUPPORTS_SEV_SNP_GUESTS
> +static int
> +mshv_gpfns_to_host_pages(struct mshv_partition *partition, const u64 *gp=
fns,
> +			 u64 page_count,
> +			 struct mshv_host_access_page *host_pages)
> +{
> +	struct mshv_mem_region *region;
> +	u64 i;
> +	int ret =3D 0;
> +
> +	for (i =3D 0; i < page_count; i++) {
> +		u64 offset;
> +
> +		region =3D mshv_partition_region_by_gfn_get(partition, gpfns[i]);
> +		if (!region) {
> +			pt_err_ratelimited(partition,
> +					   "Failed to find region for GFN %#llx\n",
> +					   gpfns[i]);
> +			ret =3D -ERANGE;
> +			goto put_pages;
> +		}
> +
> +		offset =3D gpfns[i] - region->start_gfn;
> +		mutex_lock(&region->mreg_mutex);
> +		if (region->mreg_type !=3D MSHV_REGION_TYPE_MEM_PINNED ||
> +		    !region->host_access_read || offset >=3D region->nr_pages ||
> +		    !region->mreg_pages[offset]) {
> +			ret =3D -EFAULT;
> +			mutex_unlock(&region->mreg_mutex);
> +			mshv_region_put(region);
> +			goto put_pages;
> +		}
> +
> +		host_pages[i].page =3D region->mreg_pages[offset];
> +		host_pages[i].region =3D region;
> +		host_pages[i].index =3D offset;
> +		mutex_unlock(&region->mreg_mutex);
> +		mshv_user_loop_cond_resched(i + 1);
> +	}
> +	return 0;

[Severity: Medium]
Can mshv_gpfns_to_host_pages() cache the last resolved region instead of
repeating the lookup, refcount update, and mutex cycle for every 4K page?

On a 65536-page MSHV_MODIFY_GPA_HOST_ACCESS call, this loop acquires
partition->pt_mem_regions_lock, linearly scans partition->pt_mem_regions,
increments region->mreg_refcount, and locks region->mreg_mutex 65536 times,
followed by 65536 refcount decrements in mshv_host_pages_put().  Because
pt_mem_regions_lock is shared with mshv_handle_gpa_intercept() on running
vCPUs, this creates avoidable spinlock contention and O(N * R) overhead whi=
le
holding partition->pt_mutex.

Checking whether gpfns[i] still falls within the previously resolved region
(since pt_mutex already stabilizes the region list and pinned SNP regions do
not mutate mreg_pages[]) would avoid the per-page lock and refcount churn.

[ ... ]

> +	duplicates =3D kvmalloc_array(args.page_count, sizeof(*duplicates),
> +				    GFP_KERNEL);
> +	pages =3D kvmalloc_array(MSHV_USER_PAGE_BATCH_SIZE, sizeof(*pages),
> +			       GFP_KERNEL);
> +	if (!host_pages || !duplicates || !pages) {
> +		ret =3D -ENOMEM;
> +		goto out;
> +	}
> +
> +	for (i =3D 0; i < args.page_count; i++) {
> +		if (!IS_ALIGNED(gpfns[i], MSHV_HV_PAGE_SIZE)) {
> +			ret =3D -EINVAL;
> +			goto out;
> +		}
> +		gpfns[i] =3D HVPFN_DOWN(gpfns[i]);
> +		duplicates[i] =3D gpfns[i];
> +		mshv_user_loop_cond_resched(i + 1);
> +	}
> +	if (mshv_u64_array_has_duplicates(duplicates, args.page_count)) {
> +		ret =3D -EINVAL;
> +		goto out;
> +	}
> +
> +	ret =3D mshv_gpfns_to_host_pages(partition, gpfns, args.page_count,
> +				       host_pages);
> +	if (ret)
> +		goto out;
> +
> +	for (i =3D 0; i < args.page_count; i++) {
> +		duplicates[i] =3D page_to_pfn(host_pages[i].page);
> +		mshv_user_loop_cond_resched(i + 1);
> +	}
> +	if (mshv_u64_array_has_duplicates(duplicates, args.page_count)) {
> +		ret =3D -EINVAL;
> +		goto out_put_pages;
> +	}
> +
> +	if (args.flags & BIT(MSHV_GPA_HOST_ACCESS_BIT_LARGE_PAGE)) {
> +		if (!mshv_host_pages_are_valid_2m(gpfns, host_pages,
> +						  args.page_count)) {
> +			ret =3D -EINVAL;
> +			goto out_put_pages;
> +		}
> +		flags |=3D HV_MODIFY_SPA_PAGE_HOST_ACCESS_LARGE_PAGE;
> +	}

[Severity: Medium]
Are both sort_nonatomic() passes and the 512 KB duplicates allocation needed
here?

mshv_region_check_duplicate_pfns() already enforces unique backing PFNs acr=
oss
all active and retired pinned regions at map time, and
mshv_gpfns_to_host_pages() only accepts pinned regions, so once duplicate
GPAs are rejected the second PFN heapsort is redundant.

For strictly increasing GPAs, checking monotonicity in the alignment loop
verifies uniqueness in O(N) without allocating the duplicates buffer or
running heapsort.  For MSHV_GPA_HOST_ACCESS_BIT_LARGE_PAGE requests,
validating 2M grouping first also reduces duplicate checking from 65536
entries to at most 128 2M base GPAs.

On a 65536-page request, running both heapsorts incurs roughly 2 million
indirect-call comparisons and a 512 KB vmalloc/vfree cycle while holding
partition->pt_mutex.

> +	while (offset < args.page_count) {
> +		struct mshv_host_access_result result =3D {};
> +		u64 count =3D min_t(u64, args.page_count - offset,
> +				  MSHV_USER_PAGE_BATCH_SIZE);
> +
> +		for (i =3D 0; i < count; i++)
> +			pages[i] =3D host_pages[offset + i].page;
> +
> +		mshv_modify_host_access(partition->pt_id, pages, count,
> +					host_access, flags, acquire, &result);

[Severity: Medium]
Does capping each batch at MSHV_USER_PAGE_BATCH_SIZE (4096 4K entries)
unnecessarily split 2M host-access requests into 16 hypercalls?

In hv_call_modify_spa_host_access(), HV_MODIFY_SPA_PAGE_HOST_ACCESS_LARGE_P=
AGE
shifts page_count right by 9, turning a 4096-entry batch into only 8 2M
hypercall reps even though HV_MODIFY_SPARSE_SPA_PAGE_HOST_ACCESS_MAX_PAGE_C=
OUNT
allows 510 reps per hypercall.  A full 65536-entry (128 x 2M) request fits =
in
a single hypercall, as mshv_region_modify_host_access() already does, inste=
ad
of 16 hypercalls while holding partition->pt_mutex.

For 4K requests, batching at 4096 also adds an extra 16-entry tail hypercall
per batch (144 vs 129 hypercalls per 65536 pages), and the fixed pages array
allocates 32 KB even for single-page requests.

[ ... ]

> @@ -2654,6 +3366,13 @@ static long mshv_ioctl_process_pt_flags(void __use=
r *user_arg, u64 *pt_flags,
>  	case MSHV_PT_ISOLATION_NONE:
>  		isol_props->isolation_type =3D HV_PARTITION_ISOLATION_TYPE_NONE;
>  		break;
> +#ifdef HV_SUPPORTS_SEV_SNP_GUESTS
> +	case MSHV_PT_ISOLATION_SNP:
> +		isol_props->isolation_type =3D HV_PARTITION_ISOLATION_TYPE_SNP;
> +		break;
> +#endif
> +	default:
> +		return -EINVAL;
>  	}

[Severity: Medium]
Should the MSHV_PT_ISOLATION_SNP case also set isol_props->isolation_host_t=
ype
to HV_PARTITION_ISOLATION_HOST_TYPE_HARDWARE?

isol_props->as_uint64 is zeroed just above this switch, so
isolation_host_type is passed to HVCALL_CREATE_PARTITION as
HV_PARTITION_ISOLATION_HOST_TYPE_NONE (0), leaving
HV_PARTITION_ISOLATION_HOST_TYPE_HARDWARE unused anywhere in the driver.  If
the hypervisor requires HV_PARTITION_ISOLATION_HOST_TYPE_HARDWARE for SEV-S=
NP
partitions, partition creation will be rejected or misconfigured.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228101345.4087=
506-1-weh@linux.microsoft.com?part=3D10
