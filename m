Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579565;
	b=M8pTrvOGjlzZXTXDZ81XbK0cWdKVDLCOZIQsFTVbKkfcOyaqqZZfUWomI36vzL0EbdxE
	 oj1EoxWfbwDPSZdTS8doY6e/TubtzbRHb49MbWKwzulEd+oId6TdhFF89QmD2yGAOBKUm
	 4rghCMEBEkUAZI0ZoN1lBb+Sb0e/XWWfxvRTrlvYRmXFEfXg39wwXdREsbpNPg3bs3HqG
	 lnuE+Gu47jX8CrXQ9vQlh0dWHk4MK0/h27TLkUKlPXHAAefj9FnFxgnpTwptdGlH4EOI4
	 ASt7pQ3zNKLIh4YYIkkMCPIdaj/+4wDb1XRgS8Xq8GZB5u6QJfae5Hi1pwBbQrfxTmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579565;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PHokUye8RARAvaqgLp+KmTbCVwSv1/EUsAK/dKFSOZU=;
	b=Sdr/mxu6jRRHlwi/yIjdiv9gSiKxVHTkaEXW4ajBMnRCXUKR8qorV4UtmUHrNyRNDDFu
	 KWQRpy4ZJ7LtoqnbYylwzmlZf/ySQfWXH+mvvYsybBTKu2d/MfQU2TxXjK/mBd+0p4NUS
	 v3BsAc1I0hFrhgq7c6+9sIWijWCpBU1jqUt616ic74E8oDt56C3UQz2O7SkvCHgXef8LO
	 y1xNd8YQArT/bwNLJz3UR6EtoTF9Fo5AKNzxYAC7PuTUd4Q7236A622Ek+JXEib3s4glI
	 wEv0nj+0UjebmThar26usXCVfuln1YIrHinR+Vf4NK5uHLNi4vTz8RhPBs3UyYyXx5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TOPEXqQx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62D74606A32D
	for <linux-hyperv@vger.kernel.org>; Fri, 18 Dec 2026 07:39:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TOPEXqQx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D91141F000D9;
	Fri, 18 Dec 2026 07:39:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797579565;
	bh=PHokUye8RARAvaqgLp+KmTbCVwSv1/EUsAK/dKFSOZU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TOPEXqQxr2qA1+TrRgg7zuj4oaBakqGet7S6OyksITqYPk8fZHk1hUaeKEyElOUxk
	 5y+VDsM16lMKh0zLPbIgTdAaXoRmiMS3n/db+WIBKjajvyE+2Z1cCvokLq3/z1q1h0
	 gsS+5afkdhv9LNUTEOVFuYCTM+0b215URbgzZuhzZ7KMMg4KDZCcU/rbHFpC46RppX
	 hLeBA1QAXpMvU6VYyafUtA+w4rmB+98SPX0hx322iWIR+9K8hXLYsbEobkSibiZhID
	 Oj8yK2Nm6A4ePo2xWkHzY7jFyRLSdfqwhTuej8g34t9Sq+j2G5R9y/Tw8FSrW2rGse
	 FJHCpduymju4w==
Message-ID: <sashiko-outbox-276930@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 3/3] iommu/hyperv: Implement SVA support for Hyper-V
 guests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Easwar Hariharan" <easwar.hariharan@linux.microsoft.com>
Cc: linux-hyperv@vger.kernel.org
In-Reply-To: <20261218-hyperv-pviommu-gsva-v1-3-4e3501505ea1@linux.microsoft.com>
References: <20261218-hyperv-pviommu-gsva-v1-0-4e3501505ea1@linux.microsoft.com>
 <20261218-hyperv-pviommu-gsva-v1-3-4e3501505ea1@linux.microsoft.com>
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
Date: Fri, 18 Dec 2026 07:39:24 +0000

Thank you for your contribution! Sashiko AI review found 19 potential
issues to consider:
- [Critical] iommu/hyperv: HV_PASID_SPACE_LA57 mismatches guest CPU
  paging depth
- [Critical] iommu/hyperv: IOTLB flushed before disabling PASID on
  detach and mm release
- [Critical] iommu/hyperv: heap buffer overflow in
  hv_flush_pasid_address_list()
- [High] iommu/hyperv: broken old handling and rollback in
  hv_iommu_set_dev_pasid()
- [High] iommu/hyperv: leak hv_domain in hv_iommu_sva_domain_free()
- [High] iommu/hyperv: leak pasid_dev_data and UAF pci_dev in
  hv_iommu_mm_release()
- [High] iommu/hyperv: unsynchronized pasid_dev_list and
  set_dev_pasid/mm_release race
- [High] iommu/hyperv: PASID address space PGD never cleared via NULL on
  teardown
- [High] iommu/hyperv: premature mmu_notifier register in
  hv_iommu_domain_alloc_sva()
- [High] iommu/hyperv: BUG_ON() guest panic on hypercall error in PASID
  flush helpers
- [High] iommu/hyperv: unvalidated max_pasid_width shift and missing
  PASID gating
- [High] iommu/hyperv: missing release_device leaves hv_disable_pasid()
  unused
- [Medium] iommu/hyperv: hv_init_sva() does not validate hugepage
  pgsize_bitmap support
- [Medium] iommu/hyperv: broken old-domain and error rollback in
  hv_iommu_set_dev_pasid()
- [Medium] iommu/hyperv: hv_blocking_set_dev_pasid() breaks infallible
  detach contract
- [Medium] iommu/hyperv: synchronous mmu_notifier_unregister() under
  iommu_sva_lock
- [Medium] iommu/hyperv: hv_blocking_set_dev_pasid() violates infallible
  contract
- [Medium] iommu/hyperv: missing rollback and ignored errors in
  hv_enable_pasid()
- [Medium] iommu/hyperv: BUG_ON() crashes guest on PASID flush hypercall
  failure
--

commit ec3acc67bf78ac50d4893cf5c441ec68361bf351
Author: Easwar Hariharan <easwar.hariharan@linux.microsoft.com>

iommu/hyperv: Implement SVA support for Hyper-V guests

This patch adds Shared Virtual Addressing (SVA) support for Linux guests
running on Hyper-V by managing PASID spaces, per-device PASID state, SVA
domains, and MMU notifier IOTLB invalidation via Hyper-V hypercalls.

> diff --git a/drivers/iommu/hyperv/hv-iommu-gsva.c b/drivers/iommu/hyperv/=
hv-iommu-gsva.c
> new file mode 100644
> index 0000000000000..4bf45d9359290
> --- /dev/null
> +++ b/drivers/iommu/hyperv/hv-iommu-gsva.c
> @@ -0,0 +1,455 @@
[ ... ]
> +static int hv_flush_pasid_address_space(ioasid_t pasid)
> +{
[ ... ]
> +	status =3D hv_do_hypercall(HVCALL_FLUSH_PASID_ADDRESS_SPACE, input, NUL=
L);
> +	local_irq_restore(irq_flags);
> +
> +	BUG_ON(!hv_result_success(status));
> +
> +	return hv_result_to_errno(status);
> +}

[Severity: High]
Does BUG_ON() here and in hv_flush_pasid_address_list() panic the guest on
any failed flush hypercall?  Since unprivileged SVA paths such as munmap()
or process exit reach these helpers, a rejected or transient hypercall error
crashes the guest and makes the hv_result_to_errno() return unreachable.
Using WARN_ONCE() like hv_flush_device_domain_list() avoids crashing the
guest.

> +
> +static int hv_flush_pasid_address_list(unsigned long start, unsigned lon=
g end, ioasid_t pasid)
> +{
[ ... ]
> +	/*
> +	 * Like hyperv_flush_tlb_multi(), we might want to optimize to flush
> +	 * the entire address space if va_n exceeds the number of maximum pages
> +	 * we can flush in 1 rep hypercall, if needed for performance
> +	 */
> +	va_n =3D hv_fill_gva_list(input->va_list, 0, start, end);
> +
> +	status =3D hv_do_rep_hypercall(HVCALL_FLUSH_PASID_ADDRESS_LIST, va_n, 0=
, input, NULL);
> +	local_irq_restore(irq_flags);

[Severity: Critical]
Can hv_fill_gva_list() overflow the 4 KiB hyperv_pcpu_input_arg buffer?
input->va_list[] holds at most 510 u64 entries (8160 MiB at 16 MiB per
entry), and hv_fill_gva_list() does not check buffer bounds.

hv_iommu_mm_arch_invalidate_secondary_tlbs() only falls back to a full flush
when start =3D=3D 0 && end =3D=3D ULONG_MAX.  An unprivileged process calli=
ng
munmap() on a range larger than 8160 MiB, or kernel_pgtable_work_func()
calling iommu_sva_invalidate_kva_range(PAGE_OFFSET, TLB_FLUSH_ALL), writes
past the end of the kmalloc page and corrupts kernel heap memory.  Ranges
over ~1 TiB also truncate va_n to u16 in hv_do_rep_hypercall().  Checking
the range against max_gvas before calling hv_fill_gva_list() and falling
back to hv_flush_pasid_address_space(), like hyperv_flush_tlb_multi(), would
prevent the overflow.

> +
> +	BUG_ON(!hv_result_success(status));
> +
> +	return hv_result_to_errno(status);
> +}

[Severity: Medium]
Should this BUG_ON() instead warn and fall back to
hv_flush_pasid_address_space() on error?  As in
hv_flush_pasid_address_space(), crashing the guest on a non-success status
renders the error return dead code, whereas hv_flush_device_domain_list()
uses WARN_ONCE() and falls back to a full flush.

> +
> +static int hv_set_pasid_address_space(ioasid_t pasid, pgd_t *pgd)
> +{
[ ... ]
> +	if (pgd !=3D NULL)
> +		input->address_space.as_uint64 =3D virt_to_phys(pgd);
> +	else
> +		input->address_space.as_uint64 =3D 0;
> +	input->address_space.x64.present =3D (pgd !=3D NULL);

[Severity: High]
Is hv_set_pasid_address_space(pasid, NULL) ever called during teardown?
Neither hv_iommu_mm_release(), hv_iommu_sva_domain_free(), nor the error
path in hv_iommu_set_dev_pasid() clears the PASID entry, so after process
exit frees mm->pgd the hypervisor PASID table retains present =3D 1 pointing
at a freed guest physical address.

[ ... ]

> +int hv_remove_dev_pasid(struct pci_dev *pdev, ioasid_t pasid)
> +{
> +	hv_flush_pasid_address_space(pasid);
> +
> +	return hv_disable_this_pasid(pdev, pasid);
> +}

[Severity: Critical]
Should the PASID be disabled before flushing the IOTLB here and in
hv_iommu_mm_release()?

Flushing before hv_disable_this_pasid() leaves a window where in-flight DMA
or ATS requests can walk the still-live page tables and refill the IOTLB
before the PASID is disabled.  In hv_iommu_mm_release(), exit_mmap()
immediately frees the process pages after returning, leaving stale
translations active and allowing DMA use-after-free.

> +
> +static int hv_iommu_set_dev_pasid(struct iommu_domain *domain, struct de=
vice *dev,
> +			ioasid_t pasid, struct iommu_domain *old)
> +{
[ ... ]
> +	if (old) {
> +		ret =3D hv_remove_dev_pasid(pdev, pasid);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	ret =3D hv_set_pasid_address_space(pasid, domain->mm->pgd);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D hv_enable_this_pasid(pdev, pasid);
> +	if (ret)
> +		goto remove_pasid;

[Severity: High]
Can checking if (old) unconditionally break PCI reset recovery and PASID
replacement?

During PCI reset recovery, pci_dev_reset_iommu_prepare() already disables
the PASID and pci_dev_reset_iommu_done() then calls set_dev_pasid() with
old set to group->blocking_domain.  Calling hv_remove_dev_pasid() again
tries to disable an already-disabled PASID, triggering WARN_ON() on error
or duplicating the pasid_dev_data entry.

When replacing a live domain, __iommu_set_group_pasid()'s rollback skips
the failing device and expects old to remain attached on error, so tearing
down old before fallible steps leaves the device detached.  This function
also does not check pdev->pasid_enabled or pasid_space_allocated before
issuing PASID hypercalls.

> +
> +	pasid_dev_data =3D kzalloc_obj(*pasid_dev_data);
> +	if (!pasid_dev_data) {
> +		ret =3D -ENOMEM;
> +		goto remove_pasid;
> +	}
> +
> +	pasid_dev_data->pasid =3D pasid;
> +	pasid_dev_data->dev =3D dev;
> +	list_add(&pasid_dev_data->list, &hv_domain->pasid_dev_list);

[Severity: High]
Are pasid_dev_data entries ever removed from hv_domain->pasid_dev_list and
freed?

Nothing in hv_blocking_set_dev_pasid(), hv_iommu_set_dev_pasid(),
hv_iommu_mm_release(), or hv_iommu_sva_domain_free() unlinks or frees these
allocations, leaking one struct pasid_dev_data per attach.  If two devices
share an SVA domain and one unbinds and is hot-unplugged,
hv_iommu_mm_release() later iterates the stale entry and passes the freed
struct pci_dev to hv_disable_this_pasid(), causing a use-after-free on
pdev->bus and pdev->devfn.

> +
> +	return 0;
> +
> +remove_pasid:
> +	hv_remove_dev_pasid(pdev, pasid);
> +	return ret;
> +}

[Severity: Medium]
If hv_enable_this_pasid() fails, does jumping to remove_pasid disable a
PASID that was never enabled on pdev?  This error path also leaves the
PASID address space programmed and does not restore old when a replacement
fails after hv_remove_dev_pasid() has already detached it.

> +
> +static int hv_create_pasid_space(struct hv_iommu_dev *hv_iommu)
> +{
[ ... ]
> +	if (hv_iommu_5lvl_supported(hv_iommu->cap))
> +		input->flags |=3D HV_PASID_SPACE_LA57;

[Severity: Critical]
Should HV_PASID_SPACE_LA57 depend on the guest CPU paging mode rather than
just hv_iommu_5lvl_supported()?

Because SVA shares the guest's mm->pgd directly, setting
HV_PASID_SPACE_LA57 on a 4-level guest (such as one booted with no5lvl)
makes Hyper-V walk a 4-level page table as 5-level, interpreting user data
pages as page tables and breaking DMA isolation.  Conversely, hv_init_sva()
does not disable SVA when pgtable_l5_enabled() is true but
hv_iommu_5lvl_supported() is false.

[ ... ]

> +int hv_enable_pasid(struct pci_dev *pdev)
> +{
[ ... ]
> +	ret =3D pci_enable_pasid(pdev, features);
> +	if (ret) {
> +		dev_err(&pdev->dev, "Failed to enable PASID\n");
> +		return ret;
> +	}
> +
> +	return hv_attach_to_pasid_space(pdev);
> +}

[Severity: Medium]
If hv_attach_to_pasid_space() fails, should pci_disable_pasid() be called
to roll back PCI config space?  Because hv_iommu_probe_device() also
ignores the return value of hv_enable_pasid(), iommu_init_device() still
sets a non-zero dev->iommu->max_pasids from PCI capability registers even
when PASID setup failed.

Passing unmasked features from pci_pasid_features() also enables
PCI_PASID_CAP_PRIV even though hv_set_pasid_address_space() only sets up
user-mode page tables.

[ ... ]

> +static void hv_iommu_mm_release(struct mmu_notifier *mn, struct mm_struc=
t *mm)
> +{
> +	ioasid_t pasid =3D mm->iommu_mm->pasid;
> +	struct pasid_dev_data *pasid_dev_data, *next;
> +	struct hv_iommu_domain *hv_domain =3D
> +		container_of(mn, struct hv_iommu_domain, mmu_notifier);
> +
> +	hv_flush_pasid_address_space(pasid);
> +
> +	for_each_hvdom_dev_safe(pasid_dev_data, next, hv_domain)
> +		hv_disable_this_pasid(to_pci_dev(pasid_dev_data->dev), pasid);
> +}

[Severity: High]
What synchronizes hv_domain->pasid_dev_list between
hv_iommu_set_dev_pasid() and hv_iommu_mm_release()?

hv_iommu_set_dev_pasid() can run under only group->mutex (for example from
pci_dev_reset_iommu_done()), while hv_iommu_mm_release() runs under only
srcu_read_lock(&srcu):

CPU0                                  CPU1
pci_dev_reset_iommu_done()            exit_mmap()
  hv_iommu_set_dev_pasid()              __mmu_notifier_release()
    hv_set_pasid_address_space()          hv_iommu_mm_release()
    hv_enable_this_pasid()                  for_each_hvdom_dev_safe()
                                          free user pages & pgd
    list_add(..., &pasid_dev_list)  <-- PASID left enabled on freed pgd

Concurrent set_dev_pasid() across two groups sharing an SVA domain can also
corrupt pasid_dev_list, and mn_hlist_release() can race with
mmu_notifier_unregister() running hv_iommu_mm_release() concurrently.  A
per-domain lock and a released flag would serialize both the list and
teardown.

[ ... ]

> +static void hv_iommu_sva_domain_free(struct iommu_domain *domain)
> +{
> +	struct hv_iommu_domain *hv_domain =3D to_hv_iommu_domain(domain);
> +
> +	if (hv_domain->mmu_notifier.ops)
> +		mmu_notifier_unregister(&hv_domain->mmu_notifier, domain->mm);
> +}

[Severity: High]
Does hv_iommu_sva_domain_free() leak hv_domain?  hv_iommu_domain_alloc_sva()
allocates it with kzalloc_obj(), but this callback returns without freeing
it.

[Severity: Medium]
Does calling synchronous mmu_notifier_unregister() here stall all SVA
operations across the guest?  iommu_sva_unbind_device() calls
iommu_domain_free() while holding the global iommu_sva_lock, so
synchronize_srcu() inside mmu_notifier_unregister() blocks all concurrent
SVA binds, unbinds, and KVA invalidations.  Using mmu_notifier_put() with a
free_notifier callback, like intel_svm_domain_free(), avoids holding
iommu_sva_lock across the SRCU grace period.

[ ... ]

> +struct iommu_domain *hv_iommu_domain_alloc_sva(struct device *dev,
> +						 struct mm_struct *mm)
> +{
[ ... ]
> +	ret =3D mmu_notifier_register(&hv_domain->mmu_notifier, mm);
> +	if (ret)
> +		goto out_free;

[Severity: High]
Can registering the mmu_notifier here trigger a PASID flush before the PASID
is configured?  If iommu_attach_device_pasid() fails in
iommu_sva_bind_device(), the unwind calls iommu_domain_free() ->
mmu_notifier_unregister() -> hv_iommu_mm_release() ->
hv_flush_pasid_address_space() on an unconfigured PASID, which hits
BUG_ON() if the hypervisor rejects the flush.

[ ... ]

> +int __init hv_init_sva(struct hv_iommu_dev *hv_iommu)
> +{
> +	if (!hv_iommu_pasid_supported(hv_iommu->cap))
> +		return 0;
> +
> +	return hv_create_pasid_space(hv_iommu);
> +}

[Severity: Medium]
Should hv_init_sva() verify that hv_iommu->pgsize_bitmap supports 2 MiB and
(when X86_FEATURE_GBPAGES is enabled) 1 GiB pages before enabling SVA?
hv_iommu_init() only requires 4 KiB page support, whereas x86_64 user page
tables shared via SVA can contain 2 MiB and 1 GiB leaf mappings that would
fail IOMMU walks if unsupported by the host.

> diff --git a/drivers/iommu/hyperv/hv-iommu-guest.c b/drivers/iommu/hyperv=
/hv-iommu-guest.c
> index 876a22f21f1ee..b994fae8b045f 100644
> --- a/drivers/iommu/hyperv/hv-iommu-guest.c
> +++ b/drivers/iommu/hyperv/hv-iommu-guest.c
[ ... ]
> @@ -474,12 +461,19 @@ static void hv_iommu_paging_domain_free(struct iomm=
u_domain *domain)
>  	kfree(hv_domain);
>  }
> =20
> +static int hv_blocking_set_dev_pasid(struct iommu_domain *domain, struct=
 device *dev,
> +			ioasid_t pasid, struct iommu_domain *old)
> +{
> +	return hv_remove_dev_pasid(to_pci_dev(dev), pasid);
> +}

[Severity: Medium]
Can propagating errors from hv_remove_dev_pasid() trigger WARN_ON() in
iommu_remove_dev_pasid()?  The IOMMU core requires
blocked_domain->ops->set_dev_pasid to be infallible, so a failed
hv_pci_lookup_dev_id() or HVCALL_DISABLE_PASID should not return an error
here.

[Severity: Medium]
If a process exits before iommu_sva_unbind_device() runs,
hv_iommu_mm_release() disables the PASID without removing the entry from
pasid_dev_list, so hv_blocking_set_dev_pasid() later issues a second
HVCALL_DISABLE_PASID on the already-disabled PASID.  Tracking detached
state idempotently and returning 0 unconditionally would avoid both the
duplicate hypercall and the WARN_ON() in iommu_remove_dev_pasid().

[ ... ]

> @@ -547,6 +542,7 @@ static struct iommu_domain *hv_iommu_domain_alloc_pag=
ing(struct device *dev)
>  static struct iommu_ops hv_iommu_ops =3D {
>  	.capable		  =3D hv_iommu_capable,
>  	.domain_alloc_paging	  =3D hv_iommu_domain_alloc_paging,
> +	.domain_alloc_sva	  =3D hv_iommu_domain_alloc_sva,
>  	.probe_device		  =3D hv_iommu_probe_device,
>  	.device_group		  =3D hv_iommu_device_group,
>  	.get_resv_regions	  =3D hv_iommu_get_resv_regions,

[Severity: High]
Is .release_device missing from hv_iommu_ops?  hv_disable_pasid() is never
called anywhere, so PCI device hot-unplug or probe rollback leaks both the
PCI PASID enable state (causing WARN_ON(pdev->pasid_enabled) on re-probe)
and the hypervisor PASID-space attachment.

In addition, hv_disable_pasid() returns early when !pdev->pasid_enabled,
which skips hv_detach_from_pasid_space() for SR-IOV VFs because
pci_enable_pasid() does not set pdev->pasid_enabled on VFs.

[ ... ]

> @@ -598,6 +596,7 @@ hv_init_iommu_device(struct hv_iommu_dev *hv_iommu,
>  	hv_iommu->first_domain =3D HV_DEVICE_DOMAIN_ID_DEFAULT + 1;
>  	hv_iommu->last_domain =3D HV_DEVICE_DOMAIN_ID_NULL - 1;
>  	hv_iommu->pgsize_bitmap =3D hv_iommu_cap->pgsize_bitmap;
> +	hv_iommu->iommu.max_pasids =3D 1UL << hv_iommu_cap->max_pasid_width;
>  	hv_iommu_device =3D hv_iommu;
>  }

[Severity: High]
What happens here when the host does not advertise HV_IOMMU_CAP_PASID or
reports a large max_pasid_width?

When PASID is unsupported and max_pasid_width is 0, 1UL << 0 sets
max_pasids to 1 instead of 0, so dev_iommu_get_max_pasids() falsely
advertises PASID support while hv_iommu_probe_device() still enables PCI
PASID and calls HVCALL_ATTACH_PASID_SPACE with no PASID space allocated.
An unvalidated u8 max_pasid_width >=3D 32 also truncates u32 max_pasids and
input->pasid_count to 0 or invokes undefined shift behavior at >=3D 64.
hv_iommu_domain_alloc_sva() likewise needs to gate on HV_IOMMU_CAP_PASID
and pasid_space_allocated.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-hyperv-pvi=
ommu-gsva-v1-0-4e3501505ea1@linux.microsoft.com?part=3D3
