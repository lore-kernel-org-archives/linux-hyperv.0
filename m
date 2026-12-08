Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745130;
	b=XAe0v3jqaLd5vXeX9UxqiMj5151mIBFuiA6SUpmXZI1dTjK0H9Y9/4/0TxczYcm2MLO2
	 jaU7wqyJRmwI5Y3cYRTPoiKSU+QZx+R6tSH8Ee7N1sC/xYusKdqbkzZqZ+/0CbOkF0Pkx
	 gDd0sME/pDtkqay5btp9fbfAA0jVDB46Xt0YqMAA9gcvyVsIP6oScYxZsE43WXHdzfT/i
	 K3250S1g+ykmUznSeAPP3zfs6K8xfhwYR+ASKK9I66f+XXOYUwSGukUKOKAbzT02jx5c8
	 xG6itsdvi/TVl2NtHsZ5WI///iCgpt/QTed8JHcScqbvokh8R9QMwjpqM9ZYL2j5h8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745130;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=C7GneWl9hq+VSADQtrk3tvffK3OOONlHT+zY3DBMm3k=;
	b=uljtJKYYYch2gZ+i1RwkX0jBG7wN9HgE25n8973gXTx72QZqWi9D65s/uCkidYQsgJB9
	 l9EjFzuEWxSUU9tsjfn9FVanIAKPS6dWYk4ttoRNloMP8B3akNwp70GCxpkNp5L63GLT/
	 qdmjmRnpGdCiLWGfy4L4wVHFg4BevGerpOAjrR7r1HpP1wFyphiO9du2RGV2BaVu4fooL
	 0QzpckXpgkepWx0w7BGemn3c/ATPW/UCDWK2nyuYi1Gy/nzxzMAqB13hRgNwK9NJ8YciP
	 p6vSJ5LYmWsAFcGYfF93gEWMp0tSU6I26/l04R4xEzlfLxCtbM5EhlWsqU4YSYvJBOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="O7mXmI3/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1044B606A32F;
	Tue,  8 Dec 2026 15:52:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O7mXmI3/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC7171F0092B;
	Tue,  8 Dec 2026 15:52:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796745129;
	bh=C7GneWl9hq+VSADQtrk3tvffK3OOONlHT+zY3DBMm3k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O7mXmI3/GS7SsT0TyIxbGTQUPTb553+6H/JGIyB200tkNkppJXjs4lhxM1hU/4pku
	 3bRX45O5pP2ZjMNZ7X242xz/3dqpB18WQl8LuGsT9Papbr8SXBxdO1Wx1qdFUGfrk0
	 2p/ljODJhifon8A06yzAdf/Vk7sbuQ6MPvithgmDwvOCr/EJhm8f5lPXVn0Cl6FNq0
	 000Uj+LHB2TzolmIGQzblkCvoX9CFHTPmnh/z01FdDfT+0+QKQoDDufY6RMxdJoy4g
	 T5le31qquBKzWuqSJuMxxFSSCbL8pnhpAo3IdeaPP6Ma/195mNJ1F3XU7/ViA0TeK3
	 /fTHG3mJ/tA9g==
Message-ID: <sashiko-outbox-256949@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 1/1] PCI: hv: Keep MSIX table decrypted in the CoCo
 VM
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tianyu Lan" <ltykernel@gmail.com>
Cc: linux-hyperv@vger.kernel.org, linux-pci@vger.kernel.org
In-Reply-To: <20261208153708.130491-1-tiala@microsoft.com>
References: <20261208153708.130491-1-tiala@microsoft.com>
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
Date: Tue, 08 Dec 2026 15:52:09 +0000

Thank you for your contribution! Sashiko AI review found 18 potential
issues to consider:
- [High] PCI: hv: missing Signed-off-by trailer in commit message
- [High] PCI: hv: hv_pci_msix_prepare_desc() misses initial descs and
  leaks ioremap
- [High] PCI: hv: pci_free_msi_irqs() calls iounmap() on vmap_pfn()
  msix_base
- [High] PCI: hv: PAGE_KERNEL_IO in msix_remap() breaks ARM64 build
- [High] PCI: hv: msix_remap() maps PCI MSI-X MMIO as Write-Back
  cacheable on x86
- [High] PCI: hv: msix_remap() drops sub-page offset in size and
  returned address
- [High] PCI: hv: NULL pointer dereference of hpdev in
  hv_pci_msix_prepare_desc()
- [High] PCI: hv: hpdev reference count leak in
  hv_pci_msix_prepare_desc()
- [High] PCI: hv: broken lifecycle and data race on hpdev->msix_remap
- [High] PCI: hv: missing config-read and BAR validation in msix_remap()
- [Medium] PCI: hv: commit message contradicts T-Disp MMIO and runs on
  non-CoCo VMs
- [Medium] PCI: hv: hpdev->msix_remap races with bus relations and is
  stale on re-enable
- [Medium] PCI: hv: hv_pci_msix_prepare_desc() stores ERR_PTR(-ENOMEM)
  in msix_base
- [Medium] PCI: hv: prepare_desc installed unconditionally for non-MSI-X
  domains
- [Medium] PCI: hv: missing static on hv_pci_msix_prepare_desc() and
  __iomem mismatch
- [Medium] PCI: hv: per-vector lock scan and unconditional vmap_pfn() in
  prepare_desc
- [Low] PCI: hv: msix_remap() returns void * as void __iomem *
- [Low] PCI: hv: msix_remap() frees kvmalloc_array() buffer with kfree()
--

commit ea9cdc953fa4e129265c52d1d912ed15ca2c3d73
Author: Tianyu Lan <ltykernel@gmail.com>

> PCI: hv: Keep MSIX table decrypted in the CoCo VM
>
> MSIX table should be decrypted in the CoCo and hypervisor
> may get guest interrupt information to emulate
> interrupt deliver.
>
> MSIX table locates in the PCI Bar and these MMIOs are mapped
> as decrypted now in the CoCo VM. PCI device with T-Disp support
> in CoCo VM may support decrypted MMIO and so the MSIX also may
> be mapped as decrypted in the MSI core code.
>
> To keep MSIX table to be mapped as decrypted in T-Disp case, remap
> the table in PCI Hyper-V driver and T-Disp capability check will be
> added in the future.

[Severity: High]
This commit message is missing a Signed-off-by trailer.

> diff --git a/drivers/pci/controller/pci-hyperv.c b/drivers/pci/controller=
/pci-hyperv.c
> index 824cf27e85e67..0dae582eeee91 100644
> --- a/drivers/pci/controller/pci-hyperv.c
> +++ b/drivers/pci/controller/pci-hyperv.c

[ ... ]

> @@ -1879,6 +1881,41 @@ static u32 hv_compose_msi_req_v3(
>  	return sizeof(*int_pkt);
>  }
> =20
> +static void __iomem *msix_remap(struct pci_dev *dev)
> +{
> +	resource_size_t phys_addr;
> +	u32 table_offset;
> +	int nr_entries, i;
> +	unsigned long n_pfn, pfn;
> +	unsigned long *pfns;
> +	u16 control;
> +	void *vaddr;
> +	u8 bir;
> +
> +	pci_read_config_word(dev, dev->msix_cap + PCI_MSIX_FLAGS, &control);
> +	nr_entries =3D ((control & PCI_MSIX_FLAGS_QSIZE) + 1);
> +
> +	pci_read_config_dword(dev, dev->msix_cap + PCI_MSIX_TABLE,
> +			      &table_offset);
> +	bir =3D (u8)(table_offset & PCI_MSIX_TABLE_BIR);
> +	table_offset &=3D PCI_MSIX_TABLE_OFFSET;
> +
> +	phys_addr =3D pci_resource_start(dev, bir) + table_offset;

[Severity: High]
Can msix_remap() map invalid or out-of-BAR physical addresses here?

The return values of pci_read_config_word() and pci_read_config_dword()
are ignored, and neither bir < PCI_STD_NUM_BARS, pci_resource_flags(dev,
bir), nor the table bounds against pci_resource_len(dev, bir) are checked.
On a disconnected device returning all-ones, or if an untrusted CoCo host
alters PCI_MSIX_TABLE, bir can index past standard BARs or table_offset
can escape the BAR, passing unintended PFNs to vmap_pfn() or hitting
WARN_ON_ONCE(pfn_valid(pfn)) in vmap_pfn_apply().

> +	n_pfn =3D PFN_UP(nr_entries * PCI_MSIX_ENTRY_SIZE);
> +
> +	pfns =3D kvmalloc_array(n_pfn, sizeof(*pfns), GFP_KERNEL);
> +	if (!pfns)
> +		return ERR_PTR(-ENOMEM);
> +
> +	for (i =3D 0, pfn =3D PFN_DOWN(phys_addr); i < n_pfn; i++, pfn++)
> +		pfns[i] =3D pfn;

[Severity: High]
Does msix_remap() drop the sub-page offset of phys_addr in both n_pfn and
the returned virtual address?

PCI_MSIX_TABLE_OFFSET is only 8-byte aligned.  When
offset_in_page(phys_addr) is non-zero, returning the page-aligned vaddr
causes MSI-X writes to corrupt BAR registers before the table, and
omitting offset_in_page(phys_addr) from n_pfn leaves the last page
unmapped when the table crosses an extra page boundary, faulting on the
vmalloc guard page.

> +	vaddr =3D vmap_pfn(pfns, n_pfn, pgprot_decrypted(PAGE_KERNEL_IO));

[Severity: High]
Does PAGE_KERNEL_IO break the ARM64 build?

PCI_HYPERV depends on ARM64 as well as x86_64 in drivers/pci/Kconfig, but
PAGE_KERNEL_IO is not defined on ARM64.

[Severity: High]
Does PAGE_KERNEL_IO map the MSI-X MMIO table as Write-Back cacheable on
x86?

On x86, __PAGE_KERNEL_IO is identical to __PAGE_KERNEL (Write-Back),
whereas ioremap() explicitly adds _PAGE_CACHE_MODE_UC_MINUS on top of it
(or PAGE_KERNEL_IO_NOCACHE can be used).  Mapping PCI MMIO registers as
Write-Back breaks MMIO ordering and visibility and creates conflicting WB
and UC- PAT aliases for the BAR pages.

[Severity: High]
Will pci_free_msi_irqs() corrupt x86 PAT accounting when it calls
iounmap() on this vmap_pfn() mapping?

vmap_pfn() leaves area->phys_addr as 0 without reserving a PAT memtype and
expects teardown via vunmap().  When MSI-X is disabled,
pci_free_msi_irqs() calls iounmap(dev->msix_base), which on x86 invokes
memtype_free(0, size) on unrelated low RAM or logs an invalid memtype
error.

> +	kfree(pfns);

[Severity: Low]
Should pfns be freed with kvfree() instead of kfree() since it was
allocated with kvmalloc_array()?  Because the array is at most 72 bytes on
4KB pages, kmalloc_array() with kfree() would also work.

> +	return vaddr;
> +}

[Severity: Low]
Does returning plain void * vaddr from a void __iomem * function trigger a
sparse address-space mismatch warning?

[ ... ]

> @@ -2126,6 +2163,33 @@ static void hv_compose_msi_msg(struct irq_data *da=
ta, struct msi_msg *msg)
>  	msg->data =3D 0;
>  }
> =20
> +void hv_pci_msix_prepare_desc(struct irq_domain *domain, msi_alloc_info_=
t *arg,
> +			   struct msi_desc *desc)

[Severity: Medium]
Should hv_pci_msix_prepare_desc() be static?  It has no header prototype,
which triggers -Wmissing-prototypes and fails builds under CONFIG_WERROR.
Separately, msix_remap() returns void * as void __iomem *, causing a
sparse warning.

> +{
> +	struct pci_dev *pdev =3D msi_desc_to_pci_dev(desc);
> +	struct hv_pcibus_device *hbus;
> +	struct hv_pci_dev *hpdev;
> +	void __iomem *base;
> +
> +	hbus =3D container_of(pdev->bus->sysdata, struct hv_pcibus_device, sysd=
ata);
> +	hpdev =3D get_pcichild_wslot(hbus, devfn_to_wslot(pdev->devfn));

[Severity: High]
Can hpdev be NULL here and cause a NULL pointer dereference on
hpdev->msix_remap?

get_pcichild_wslot() returns NULL if the child device was concurrently
removed from hbus->children (for example during hot-unplug or a host
PCI_EJECT).

[Severity: High]
Does hv_pci_msix_prepare_desc() leak the hpdev reference taken by
get_pcichild_wslot()?

get_pcichild_wslot() increments hpdev->refs, but put_pcichild(hpdev) is
never called before returning.  Because ops->prepare_desc runs for every
allocated vector, hpdev->refs never reaches zero and struct hv_pci_dev can
never be freed.

[Severity: Medium]
Does running get_pcichild_wslot() and msix_remap() inside prepare_desc
regress MSI-X setup performance across all Hyper-V guests?

__msi_domain_alloc_irqs() calls ops->prepare_desc in a loop for every
allocated vector (up to 2048 per device), so every vector now takes
hbus->device_list_lock with IRQs disabled and linearly scans
hbus->children.  Without a CoCo guard, it also runs kvmalloc_array() and
vmap_pfn() on every non-CoCo guest after msix_map_region() already called
ioremap().

> +
> +	/*
> +	 * The msix remap should only work in CVM with T-Disp
> +	 * and will add such check later.
> +	 */
> +	if (pdev->msix_enabled && !hpdev->msix_remap) {
> +		base  =3D msix_remap(pdev);
> +		if (!base)
> +			pr_err("Fail to remap MSIX table.\n");
> +		else
> +			pdev->msix_base =3D base;
> +		hpdev->msix_remap =3D true;
> +	}
> +
> +	pci_msix_prepare_desc(domain, arg, desc);
> +}

[Severity: Medium]
Should this remap be gated on a Confidential Computing or isolation check
such as cc_platform_has(CC_ATTR_GUEST_MEM_ENCRYPT) or
hv_is_isolation_supported()?

As written, every standard non-CoCo Hyper-V guest executes msix_remap()
unconditionally.  Also, the second paragraph of the commit message
contradicts the third by stating that T-Disp devices may support decrypted
MMIO and be mapped decrypted in MSI core code, when T-Disp supports
encrypted MMIO.

[Severity: Medium]
Can this install ERR_PTR(-ENOMEM) into pdev->msix_base and crash the
kernel?

When kvmalloc_array() fails, msix_remap() returns ERR_PTR(-ENOMEM), which
passes the if (!base) check.  msix_capability_init() then calls
msix_mask_all(dev->msix_base, tsize) and faults on writel().
Additionally, hpdev->msix_remap is set to true even when remapping fails.

[Severity: High]
Does overwriting pdev->msix_base here leak the original ioremap() mapping
and leave all initial MSI-X descriptors pointing to it?

msix_capability_init() maps dev->msix_base via msix_map_region() and then
calls __msix_setup_interrupts(), which populates all initial descriptors
via msix_setup_msi_descs() before calling pci_msi_setup_msi_irqs():

drivers/pci/msi/msi.c:__msix_setup_interrupts() {
    ...
	int ret =3D msix_setup_msi_descs(dev, entries, nvec, masks);
	if (ret)
		return ret;

	ret =3D pci_msi_setup_msi_irqs(dev, nvec, PCI_CAP_ID_MSIX);
    ...
}

By the time hv_pci_msix_prepare_desc() runs, every initial descriptor has
already cached the original mapping in desc->pci.mask_base, and
pci_msix_prepare_desc() skips updating it because desc->pci.mask_base is
non-NULL.  Overwriting pdev->msix_base without unmapping also permanently
leaks the original ioremap() vm_struct, page tables, and PAT reservation.

[Severity: Medium]
Can hpdev->msix_remap stay stale across MSI-X disable/re-enable, or race
with pci_devices_present_work()?

Disabling and re-enabling MSI-X (for example on driver reload or device
reset) clears dev->msix_base in pci_free_msi_irqs() without resetting
hpdev->msix_remap, so the new mapping is never remapped.  Conversely,
pci_devices_present_work() resets hpdev->msix_remap under
hbus->device_list_lock while hv_pci_msix_prepare_desc() accesses it
without that lock, racing and leaking mappings on later dynamic MSI-X
allocations.

>  static bool hv_pcie_init_dev_msi_info(struct device *dev, struct irq_dom=
ain *domain,
>  				      struct irq_domain *real_parent, struct msi_domain_info *info)
>  {
> @@ -2135,6 +2199,7 @@ static bool hv_pcie_init_dev_msi_info(struct device=
 *dev, struct irq_domain *dom
>  		return false;
> =20
>  	info->ops->msi_prepare =3D hv_msi_prepare;
> +	info->ops->prepare_desc =3D hv_pci_msix_prepare_desc;

[Severity: Medium]
Should overriding info->ops->prepare_desc be restricted to
info->bus_token =3D=3D DOMAIN_BUS_PCI_DEVICE_MSIX?

msi_lib_init_dev_msi_info() also accepts DOMAIN_BUS_PCI_DEVICE_MSI,
DOMAIN_BUS_DEVICE_MSI, and DOMAIN_BUS_WIRED_TO_MSI.  Running
hv_pci_msix_prepare_desc() and pci_msix_prepare_desc() on non-MSI-X
domains invokes msi_desc_to_pci_dev() and checks desc->pci.mask_base on
descriptors where desc->dev may not be a pci_dev or mask_base aliases
other union fields.

[ ... ]

> @@ -2757,6 +2822,7 @@ static void pci_devices_present_work(struct work_st=
ruct *work)
>  	spin_lock_irqsave(&hbus->device_list_lock, flags);
>  	list_for_each_entry(hpdev, &hbus->children, list_entry) {
>  		hpdev->reported_missing =3D true;
> +		hpdev->msix_remap =3D false;
>  	}
>  	spin_unlock_irqrestore(&hbus->device_list_lock, flags);

[Severity: High]
Does unconditionally clearing hpdev->msix_remap here race with
hv_pci_msix_prepare_desc() and leak mappings on active devices?

pci_devices_present_work() writes hpdev->msix_remap under
hbus->device_list_lock, while hv_pci_msix_prepare_desc() reads and writes
it under msi_descs_lock without holding hbus->device_list_lock:

CPU0                                  CPU1
__msi_domain_alloc_irqs()
  hv_pci_msix_prepare_desc()
    pdev->msix_base =3D msix_remap()
    hpdev->msix_remap =3D true
                                      pci_devices_present_work()
                                        lock(&hbus->device_list_lock)
                                        hpdev->msix_remap =3D false  <-- ra=
ce
                                        unlock(&hbus->device_list_lock)
  hv_pci_msix_prepare_desc()
    pdev->msix_base =3D msix_remap()    <-- overwrites and leaks previous m=
ap

Even without a concurrent race, any bus-relations update (such as sibling
hotplug or resume) resets hpdev->msix_remap for still-present devices, so
a subsequent dynamic pci_msix_alloc_irq_at() remaps and leaks the previous
vmap_pfn() mapping while splitting descriptors across mismatched bases.
Meanwhile, pci_free_msi_irqs() never resets hpdev->msix_remap on MSI-X
teardown, so re-enabling MSI-X skips remapping, and remap failures still
latch hpdev->msix_remap to true.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208153708.1304=
91-1-tiala@microsoft.com?part=3D1
