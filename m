Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796955273;
	b=0imcdl8y6ScP5O1cX0s/m5TfyufAWN+g1xDzwbX5F0etOTboQ9gimogaGa2w8Heb5C3U
	 eTyMYNmTX8dyyTIXwga/k8arjWnHtSRogeuWRfaJDqhz0Kdwk5ig4U4SuC4hMCJPygOTP
	 tznP5/YhEME02tTD5ScRd1eAAcLvxJ0PzwyPRcYLV0nL3gjUAoN4xJP/6Xbe2mYlFOzIl
	 9WQCpSibFKGmhuOl9d6M0Q1Xfid0AxzwyPOuaQHHgkz7l0gEeM5ybnX/C7aZwUWqMPUh5
	 KEhQz8lOZXQwBuD2t6kVN+iZHZsaux7F9PAmnQ1AgErHYtFbHnFaX1QuK+ydvPdRmvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796955273;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VFu79XDbZIqwDSvhmnBL+g8CJAPd4CYH/Ngp+iVA6p0=;
	b=MwOgEo0EwSB8hmhQYsMjeH8SMWh/gHa9jw42NaajwIF++qFGJVaq+e9qDYiPJbqgxw8H
	 e281n+sEDTVxTKeoAdunUrqtYzsjnOil309HFWrN+wRt3lU9QCHx/vOHXN7yfgpVSzghc
	 UYPkuqPQHfiZlFbkh1SoShl9JqZDmHOh2gxGQ3+sQzlYSCONu+kpwd21FbU5oIRQRJJsC
	 yh+KbEJwUmEMdfmZZK4EgcXj3j1BES6BjpK0/EO5A0XADmNX3/nCE56h+LHz8/rS+TzNF
	 jtCAO+mZkcNzxGt0e31Kum7o/wd/Sx56Ohkkp0FVUtZ/i90yvLkx23h07H5wDi+38Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oy0x5bbE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C34A9606A31D
	for <linux-hyperv@vger.kernel.org>; Fri, 11 Dec 2026 02:14:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oy0x5bbE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C2A81F0093B;
	Fri, 11 Dec 2026 02:14:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796955273;
	bh=VFu79XDbZIqwDSvhmnBL+g8CJAPd4CYH/Ngp+iVA6p0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=oy0x5bbEMmrJXJf1JG6XODUdrNXuOMpOEjTBFZ6UN0toOyQQIb0TMLsVZYdaBpWD7
	 z3L4JM8nErQGcdXUUQMWxpTo0R3uZGxeE26wslLH0KvXzBQWZPK2+b78sGF8LG56cj
	 J87KbLxsOft43EDY7kaLTx+M0iOHFkmFJvQwiYs+AQFbUHR9PQKlmK3HTSijZ1D2b9
	 nO99u9MEJ3/6EwkR2qAp5yRkKwtXhFw3RY6OLfYTPQT7wsQvQOrRkWAn/Wghp5a9hb
	 EydsRcTyxIDJgWhNZcxjRKDrBsZhyNmb1+7Ppu5rsFri/tE1URgCo0fJdy/xfKUdHb
	 bzHOo9bgVNxGg==
Message-ID: <sashiko-outbox-262349@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH V5 5/5] x86/hyperv: Implement root partition IOMMU
 kernel only driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mukesh R" <mrathor@linux.microsoft.com>, linux-hyperv@vger.kernel.org
In-Reply-To: <20261211014556.972667-6-mrathor@linux.microsoft.com>
References: <20261211014556.972667-1-mrathor@linux.microsoft.com>
 <20261211014556.972667-6-mrathor@linux.microsoft.com>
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
Date: Fri, 11 Dec 2026 02:14:33 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [Medium] iommu/hyperv: hv_iommu_unmap_pages() desyncs tree and
  over-reports unmap size
- [Medium] iommu/hyperv: hv_iommu_domain_free() leaks hvdom on delete
  hypercall failure
- [Medium] iommu/hyperv: hv_root_iommu_detect() misses
  !hv_root_partition() check
- [Medium] x86/hyperv: hv_root_iommu_detect() runs after native IOMMU
  detectors
- [Medium] iommu/hyperv: default-on root IOMMU forces strict per-DMA
  hypercalls
- [Medium] iommu/hyperv: missing hv_deposit_memory() retry in
  create/attach hypercalls
- [Medium] iommu/hyperv: SZ_4K-only pgsize_bitmap disables higher-order
  DMA allocs
- [Medium] iommu/hyperv: 2 MiB GFP_ATOMIC memory deposit in
  hv_iommu_map_pages()
- [Medium] iommu/hyperv: hv_iommu_map_pages() leaks memcg charges via
  __GFP_ACCOUNT
--

commit 861609dcc0e04c2deabe085aeeb005d15a5f015a
Author: Mukesh R <mrathor@linux.microsoft.com>

x86/hyperv: Implement root partition IOMMU kernel only driver

This commit adds a kernel-only virtual IOMMU driver for baremetal Hyper-V
root partitions, communicating with the hypervisor for paging domain
management, device attachment, and GPA mapping and unmapping.

> diff --git a/arch/x86/kernel/pci-dma.c b/arch/x86/kernel/pci-dma.c
> index 75cf8f6ae8cd0..560d8a4f6e1d4 100644
> --- a/arch/x86/kernel/pci-dma.c
> +++ b/arch/x86/kernel/pci-dma.c

[ ... ]

> @@ -103,6 +104,7 @@ void __init pci_iommu_alloc(void)
>  	gart_iommu_hole_init();
>  	amd_iommu_detect();
>  	detect_intel_iommu();
> +	hv_root_iommu_detect();
>  	swiotlb_init(x86_swiotlb_enable, x86_swiotlb_flags);
>  }

[Severity: Medium]
Can native IOMMU detection preempt hv_root_iommu_detect() when ACPI IVRS or
DMAR tables are visible to the root partition?

Neither amd_iommu_detect() nor detect_intel_iommu() checks for a Hyper-V
root partition, and both set iommu_detected =3D 1 and overwrite
x86_init.iommu.iommu_init unless intel_iommu=3Doff and amd_iommu=3Doff are
passed on the command line.  hv_root_iommu_detect() then bails out on
iommu_detected, leaving the native driver to program hypervisor-owned
IOMMU hardware.

Running hv_root_iommu_detect() first and skipping the native detectors when
it detects the Hyper-V root IOMMU would avoid relying on manual boot
parameters.

> diff --git a/drivers/iommu/hyperv/Kconfig b/drivers/iommu/hyperv/Kconfig
> index f2f993f647c3c..6ba5125ed5014 100644
> --- a/drivers/iommu/hyperv/Kconfig
> +++ b/drivers/iommu/hyperv/Kconfig
> @@ -13,3 +13,16 @@ config HYPERV_PVIOMMU
>  	  Microsoft Hyper-V. Provides DMA remapping and IOTLB
>  	  flush support to enable DMA isolation for PCI devices
>  	  assigned to the guest.
> +
> +config HYPERV_ROOT_IOMMU
> +	bool "Hyper-V IOMMU Device in root partition"
> +	depends on HYPERV && X86 && PCI_MSI && MSHV_ROOT
> +	select IOMMU_API
> +	default HYPERV

[Severity: Medium]
Does enabling CONFIG_HYPERV_ROOT_IOMMU by default cause a DMA performance
regression on existing MSHV_ROOT deployments?

Because hv_iommu_ops does not set def_domain_type and hv_iommu_capable()
does not advertise IOMMU_CAP_DEFERRED_FLUSH, x86's default
IOMMU_DEFAULT_DMA_LAZY falls back to strict IOMMU_DOMAIN_DMA in
iommu_dma_init_domain().  PCI devices that previously ran zero-overhead
dma-direct on the hypervisor's identity domain now do a slab allocation,
acquire the domain-wide mappings_lock with IRQs disabled, and issue
synchronous map and unmap hypercalls on every DMA operation.

Defaulting CONFIG_HYPERV_ROOT_IOMMU to n or defaulting root-partition
devices to IOMMU_DOMAIN_IDENTITY would avoid silently regressing host DMA
throughput.

> diff --git a/drivers/iommu/hyperv/hv-iommu-root.c b/drivers/iommu/hyperv/=
hv-iommu-root.c
> new file mode 100644
> index 0000000000000..f720415fbe2bc
> --- /dev/null
> +++ b/drivers/iommu/hyperv/hv-iommu-root.c

[ ... ]

> +/*
> + * The hypervisor owns the IOMMU. As such it will choose the best page s=
ize
> + * and whenever possible use larger page sizes automatically. The map gpa
> + * hypercall to map the iova however currently uses only 4K pfns as inpu=
t.
> + * So we specify 4K as the IOMMU PAGE_SIZE.
> + */
> +#define HV_IOMMU_PGSIZES SZ_4K

[Severity: Medium]
Does restricting pgsize_bitmap to SZ_4K prevent higher-order DMA
allocations and hypervisor superpage promotion?

__iommu_dma_alloc_noncontiguous() derives its page-allocation order mask
from domain->pgsize_bitmap >> PAGE_SHIFT, so blocking dma_alloc_coherent()
and dma_alloc_noncontiguous() calls only ever allocate order-0 4 KB pages.
Discontiguous 4 KB pages cannot be coalesced in iommu_map_sg(), multiplying
hv_iommu_map_pages() calls, interval-tree nodes, and hypercalls while
preventing the hypervisor from promoting mappings to 2 MB superpages.

If HV_IOMMU_PGSIZES is expanded to include larger sizes,
hv_iommu_unmap_pages() will also need to resolve and remove mappings from
mappings_tree before unmapping in the hypervisor so split unmaps do not
desync.

[ ... ]

> +	status =3D hv_do_hypercall(HVCALL_CREATE_DEVICE_DOMAIN, input, NULL);
> +
> +	local_irq_restore(flags);
> +
> +	if (!hv_result_success(status))
> +		hv_status_err(status, "\n");
> +
> +	return hv_result_to_errno(status);
> +}

[Severity: Medium]
Should hv_iommu_create_hyp_devdom() and hv_iommu_att_dev2dom() loop on
hv_result_needs_memory(status) and call hv_deposit_memory()?

Both run in sleepable context and allocate or update hypervisor device
domain state for HV_PARTITION_ID_SELF, just like hv_iommu_map_pages().
If the root partition's deposited memory pool runs low, domain allocation
or device attachment fails with -ENOMEM, including on must-succeed
transitions such as iommu_deinit_device() attaching to release_domain
before freeing the old domain.

[ ... ]

> +	status =3D hv_do_hypercall(HVCALL_DELETE_DEVICE_DOMAIN, input,
> +				 NULL);
> +	local_irq_restore(flags);
> +
> +	if (!hv_result_success(status)) {
> +		hv_status_err(status, "\n");
> +		return;
> +	}
> +
> +	ida_free(&hv_iommu_domids, hvdom->domid_num);
> +	kfree(hvdom);
> +}

[Severity: Medium]
Does this early return leak hvdom when HVCALL_DELETE_DEVICE_DOMAIN fails?

iommu_domain_free() drops all references to the domain after this void
callback returns.  Skipping ida_free() avoids recycling a domain ID that
may still exist in the hypervisor, but hvdom itself is no longer referenced
by anything and should still be freed.

[ ... ]

> +static size_t hv_iommu_unmap_pages(struct iommu_domain *immdom, ulong io=
va,
> +				   size_t pgsize, size_t pgcount,
> +				   struct iommu_iotlb_gather *gather)
> +{
> +	struct hv_iommu_domain *hvdom =3D to_hv_domain(immdom);
> +	size_t unmap_sz, size =3D pgsize * pgcount;
> +
> +	/* For valid input, the hypervisor guarantees unmap will succeed */
> +	unmap_sz =3D hv_iommu_hyp_unmap_pages(immdom, iova, size);
> +	if (unmap_sz !=3D size)
> +		WARN(1, "Failed to unmap device gpa(%lx/%lx)\n", unmap_sz,
> +		     size);
> +
> +	if (unmap_sz =3D=3D 0)
> +		return 0;
> +
> +	size =3D hv_iommu_del_tree_mappings(hvdom, iova, unmap_sz);
> +	if (size !=3D unmap_sz)
> +		pr_err("%s: could not delete tree mappings (%lx:%lx/%lx)\n",
> +		       __func__, iova, unmap_sz, size);
> +
> +	return size;
> +}

[Severity: Medium]
Can hv_iommu_unmap_pages() desynchronize mappings_tree from the hypervisor
page tables and over-report the unmapped size?

hv_iommu_del_tree_mappings() checks mapping->iova.start < iova, but never
checks mapping->iova.last > last.  If hv_iommu_hyp_unmap_pages() returns a
partial unmap (for instance when a later HV_REP_COUNT_MAX batch fails),
hv_iommu_del_tree_mappings() still removes the entire mapping node and
returns its full length, hiding the partial unmap from the IOMMU core while
the tail remains DMA-mapped in hardware.

Conversely, if an unmap begins inside an existing mapping,
hv_iommu_hyp_unmap_pages() has already unmapped it in the hypervisor before
hv_iommu_del_tree_mappings() breaks out and returns 0, leaving stale
entries in mappings_tree.  Validating and updating mappings_tree before
calling hv_iommu_hyp_unmap_pages() would keep both in sync.

[ ... ]

> +		if (hv_result_needs_memory(status)) {
> +			ret =3D hv_deposit_memory_gfp(hv_current_partition_id,
> +						    status, gfp);
> +			if (ret)
> +				break;
> +			continue;
> +		}

[Severity: Medium]
Is it safe to pass GFP_ATOMIC from DMA-API callers directly into
hv_deposit_memory_gfp()?

__iommu_dma_map(), iommu_dma_map_sg(), and __dma_iova_link() invoke
iommu_map() with GFP_ATOMIC.  hv_call_deposit_pages() unconditionally
requests HV_DEPOSIT_MAX (512 pages, 2 MiB) or a contiguous order-3 block
with that gfp and runs synchronous HVCALL_DEPOSIT_MEMORY hypercalls inline,
which can drain emergency atomic reserves, spike IRQ/softirq tail latency,
and fail under fragmentation (where hv_alloc_dep_pages() also retries
failed high-order allocations on every loop iteration).

[Severity: Medium]
Does forwarding gfp unmodified to hv_deposit_memory_gfp() permanently leak
memcg charges when __GFP_ACCOUNT is set?

Callers such as iommufd (batch_to_domain()) pass GFP_KERNEL_ACCOUNT to
iommu_map().  hv_alloc_dep_pages() charges the deposited pages to the
caller's memcg and split_page() takes an obj_cgroup reference per sub-page,
but root-partition deposited pages are never withdrawn or freed back to
Linux, leaking up to 2 MiB of kmem charges per deposit and pinning the
obj_cgroup forever.

Stripping __GFP_ACCOUNT (gfp & ~__GFP_ACCOUNT) before depositing root
partition memory would avoid charging permanent hypervisor deposits to a
caller's cgroup.

[ ... ]

> +void __init hv_root_iommu_detect(void)
> +{
> +	if (no_iommu || iommu_detected || hv_l1vh_partition())
> +		return;
> +
> +	/* This is set for root partitions only, it is never set for non-root */
> +	if (!(ms_hyperv.misc_features & HV_DEVICE_DOMAIN_AVAILABLE))
> +		return;
> +
> +	iommu_detected =3D 1;
> +	x86_init.iommu.iommu_init =3D hv_root_iommu_init;

[Severity: Medium]
Should hv_root_iommu_detect() check !hv_root_partition() instead of
hv_l1vh_partition()?

In Confidential VMs, hypervisor CPUID leaf 0x40000003 is controlled by the
untrusted host, and hv_identify_partition_type() forces
HV_PARTITION_TYPE_GUEST specifically to prevent root-partition paths from
running.  If HV_DEVICE_DOMAIN_AVAILABLE is advertised to a guest or CVM,
hv_root_iommu_detect() sets iommu_detected =3D 1 and installs
hv_root_iommu_init(); with CONFIG_HYPERV_PVIOMMU=3Dn, hv_iommu_get_caps()
then dereferences *this_cpu_ptr(hyperv_pcpu_output_arg) while
hyperv_pcpu_output_arg is NULL (since hv_output_page_exists() is false for
guest partitions), and with CONFIG_HYPERV_PVIOMMU=3Dy, hv_pviommu_init()
aborts with -ENODEV because iommu_detected is already set.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211014556.9726=
67-1-mrathor@linux.microsoft.com?part=3D5
