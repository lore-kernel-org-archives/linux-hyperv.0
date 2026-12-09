Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784856;
	b=TdUIIsGMI4mi/p4L0xQxIv6qVVBUS8LlrcbHwbTnqj+VCSNKJ3WBJDy5zOganGoywNvn
	 q2s5jWtgUXzDvdGbDd/M9Ao4JXIvagVeN7+AQta6t1JF/qKOmpjBJhGBjbddXKK3BClMH
	 uVJPirCOPye+AWZpMalGwHUS5O260WX2o+kIxPAkibOqTfW0f4+FYyLg1EpYXlFItU/eJ
	 KEYzep7lvCdSnPek612dXJVo3knLZ8+dZS/VHSDCwFsEXueSqFDfJTjYdqTKZFU/d3/c6
	 ut0/UvaBdj7LUxA+utjhR9L7+mUp+uYzHpVVd8jDHZP+Z0QorrU+C75ngBkkgwtjPMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784856;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1/jtoLXNKif8bVNGhg1vFgYbBnCIf7PjU5XNDLRoGvg=;
	b=fHQjaS9PZ5ODJRiZTS+j8cmGsVIDSxtpcq14QF7fKfkIdXBI8fl3pGTk4chRO0XSlpQp
	 rNlfEF+GlwM1mC+p/AaPli1u0YuSiUjv9kFEc7li2bYcS9piBgqPChvEfiHqoQrGfmdEx
	 Rz45P2J3VHKH4mIgGCXY+vksGeGA+yZMnwZxae5QFrgYCW/j1+oDbZ+xYTOKjiIlgPGyj
	 7mjstTCwP5HvBmBHmr0enecB0Kxv5nImhh2qpFbfgi3/1AQJcVRFXToWJl7gnTTusoUbZ
	 w7c3w/KCt/dw1lfwvtUImHpIQSb0v1x6LApcdfUOnt9OOdjuGURnvzaGTqDTsLqjjjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l2FlZFNT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6985606A31D
	for <linux-hyperv@vger.kernel.org>; Wed,  9 Dec 2026 02:54:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l2FlZFNT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79B191F00936;
	Wed,  9 Dec 2026 02:54:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796784855;
	bh=1/jtoLXNKif8bVNGhg1vFgYbBnCIf7PjU5XNDLRoGvg=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=l2FlZFNT01kVTm5rjv+14JT8Boh3SwOqJAZKCQO/EgnHFptSLYBTtBGB2RXhLnfqY
	 cdK7jItyQvetHZuVdzPvav5PXo65f5vFq9ASjrs2XP6FMCTBIxjxHJF+Idq9MtgWsy
	 WLHkCxMqhfQ8YJ/nuF9iIdV4YEvjGrPua7xcIgeu38gj2LYtBFZlU3zk7zsptW4KX5
	 f8OwSmW/XdrmP1tgU+w08+AW7l0vbzz2sXFUd8pf8EAn9rkKTRtRpjOB0rMNHd9+q1
	 vUuy82z2Lh2+6twJpYSxyCjNzU0H4RazkibVwkF/DT1x+oHKXhAbj2hsnyh60APp3c
	 r6WNsapfe8Bcw==
Message-ID: <sashiko-outbox-257929@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH V1] mshv: Do not map mmio in map user memory ioctl
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mukesh R" <mrathor@linux.microsoft.com>, linux-hyperv@vger.kernel.org
In-Reply-To: <20261209023818.427268-1-mrathor@linux.microsoft.com>
References: <20261209023818.427268-1-mrathor@linux.microsoft.com>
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
Date: Wed, 09 Dec 2026 02:54:15 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mshv: mshv_map_user_memory() accepts unmapped MMIO regions
  and returns 0
- [Low] mshv: mshv_map_user_memory() returns -EPERM on undisclosed MMIO
  size check
--

commit de450b418cec34f73a83efa3a19791cdfe62d29e
Author: Mukesh R <mrathor@linux.microsoft.com>

mshv: Do not map mmio in map user memory ioctl

This commit removes eager MMIO mapping via vma->vm_pgoff from
mshv_map_user_memory(), drops hv_call_map_mmio_pages() and the mmio_spa
parameter of hv_do_map_gpa_hcall(), and adds a VMA size check for MMIO
regions.

> diff --git a/drivers/hv/mshv_root_main.c b/drivers/hv/mshv_root_main.c
> index 89fe6fb9244a7..340e56b7b2b8b 100644
> --- a/drivers/hv/mshv_root_main.c
> +++ b/drivers/hv/mshv_root_main.c

[ ... ]

> @@ -1372,13 +1364,18 @@ mshv_map_user_memory(struct mshv_partition *parti=
tion,
> =20
>  	mmap_read_lock(current->mm);
>  	vma =3D vma_lookup(current->mm, mem->userspace_addr);
> -	is_mmio =3D vma ? !!(vma->vm_flags & (VM_IO | VM_PFNMAP)) : 0;
> -	mmio_pfn =3D is_mmio ? vma->vm_pgoff : 0;
> +	is_mmio =3D vma ? !!(vma->vm_flags & (VM_IO | VM_PFNMAP)) : false;
> +	if (is_mmio)
> +		vma_sz =3D vma->vm_end - mem->userspace_addr;
>  	mmap_read_unlock(current->mm);
> =20
>  	if (!vma)
>  		return -EINVAL;
> =20
> +	/* Upon mmio intercept, entire region will be mapped */
> +	if (is_mmio && mem->size > vma_sz)
> +		return -EPERM;

[Severity: Low]
Should this size check return -EINVAL instead of -EPERM, and be
documented in the commit message?

All other parameter and VMA checks in mshv_partition_ioctl_set_memory()
and mshv_map_user_memory() return -EINVAL.  Also, mmap_read_lock() is
dropped before this check and MMIO regions have no mmu_interval_notifier,
so userspace can still unmap or split the VMA before a later intercept.

[ ... ]

> @@ -1400,10 +1397,6 @@ mshv_map_user_memory(struct mshv_partition *partit=
ion,
>  					    HV_MAP_GPA_NO_ACCESS, NULL);
>  		break;
>  	case MSHV_REGION_TYPE_MMIO:
> -		ret =3D hv_call_map_mmio_pages(partition->pt_id,
> -					     region->start_gfn,
> -					     mmio_pfn,
> -					     region->nr_pages);
>  		break;
>  	}

[Severity: Medium]
Can mshv_map_user_memory() silently return 0 for MMIO regions even though
nothing maps them?

With hv_call_map_mmio_pages() removed, this path still allocates an
unused struct page pointer array in mshv_region_create(), inserts the
region into partition->pt_mem_regions, and returns 0.  Meanwhile,
mshv_handle_gpa_intercept() only handles MSHV_REGION_TYPE_MEM_MOVABLE.

MSHV_SET_GUEST_MEMORY will therefore succeed for VM_IO or VM_PFNMAP VMAs
and leave the guest hitting unhandled GPA intercepts at runtime, both
before any future iommufd series lands and permanently on stable kernels
backporting this Fixes commit.

Should MMIO regions be rejected with -EOPNOTSUPP or -EINVAL until
on-demand MMIO mapping is implemented?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209023818.4272=
68-1-mrathor@linux.microsoft.com?part=3D1
