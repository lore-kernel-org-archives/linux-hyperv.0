Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579137;
	b=nMR/LV6xpUQnYH9O7fqfdPJud9gNVD3wXVK/zfKqQhiHhIOpUWoiaRRi2DvFyX1vBiyU
	 X1tYN3mwSH8WYYyADdwaUzYfAbk1oXsTzueFlOn3I8Xhrp+XotsP7qAoNhmaN2tZZiAD7
	 WxBHxKRiDd/fayqIQ8xnNgVuHILIFBAJQ2y2X+vaOfeA0/lQLRaGSSiOwYxIBGllk5ktD
	 0dbLR7j8Jb4+R3Iy42dWq/lC/c+RuZLTpknwvlEHoNjSidIFDdopoAzQzIATquD9y2Dvn
	 4B+m3BPnUZbdTDbzZ4CThIojIMyIh74+4I38C/o1XUoZj3JoSoS/w/mw4hHiCk61eNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579137;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mQQrN3n+Yf0cW0Cq2W3PG0wvcn37aseOf1b4AZIY1fI=;
	b=4BAdq3TGvgeWeDy3mUwSmL9a2p9nSiFPmVFF/rYzybDVZ7089yW+YZ1Tn2wIWAXCftvJ
	 WOiqP5p7+X7CFSHzpYMsF0+Z6iY24ctewU43LHFMoj4lStt2SEInQeTjonEuU7rBInYLC
	 DZAoCMcBFnp52VPVEC9b5Uy3u55b2pWFaCrbmCbDW9AX+UoBUzc7YSNlsA4RJs8y3sGbx
	 enxKnm+3t0erIjrL8UyIF7IcPVkRH+zJ5u342SoH8UIUKR/AODXcT3/rgBYE6tihkEDVD
	 WKLgWsslotVbPFyMNjj/5JsgKZysBqIAOyjQnBMedibLADYJHKj1YXLM+wX4+JMqt1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DfsSViHx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CD46606A32D
	for <linux-hyperv@vger.kernel.org>; Fri, 18 Dec 2026 07:32:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DfsSViHx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC1CF1F000D9;
	Fri, 18 Dec 2026 07:32:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797579136;
	bh=mQQrN3n+Yf0cW0Cq2W3PG0wvcn37aseOf1b4AZIY1fI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DfsSViHxirebrAAbgRUOrxHBZZkX8FfaUmV5P0AO4P2wvfCEKC8HJlx0lhLujEj8Z
	 e+6uAfEE4+RUpljgZ2D7dSrIBcAx5/xIKqbz9j18ApSBkMo+NUBk1gokyFfU1Qi9pm
	 sNtF2b24SI0yCYxC4Fm8/uTxuDlI7HNUDmy8njDZzg5Plt0VwCin1goRCXdD68cP+Z
	 WXRMMyUql9RaKQ9aOoI8M4XL74a6x5JAFA6aNkU3Jvhi4wSSc6zOi+x7qn5rzicFyB
	 9mIEm30jfLh7sdQQ3E5nzHUj70WWAAwlUnb7oIGQEzJtOJpSNYYbg1olK24U9jgkE+
	 RTM1yD30QOCFw==
Message-ID: <sashiko-outbox-276914@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 2/3] x86/hyperv: Make fill_gva_list() available
 outside of mmu
Reply-To: sashiko-reviews@lists.linux.dev
To: "Easwar Hariharan" <easwar.hariharan@linux.microsoft.com>
Cc: linux-hyperv@vger.kernel.org
In-Reply-To: <20261218-hyperv-pviommu-gsva-v1-2-4e3501505ea1@linux.microsoft.com>
References: <20261218-hyperv-pviommu-gsva-v1-0-4e3501505ea1@linux.microsoft.com>
 <20261218-hyperv-pviommu-gsva-v1-2-4e3501505ea1@linux.microsoft.com>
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
Date: Fri, 18 Dec 2026 07:32:16 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] x86/hyperv: exported hv_fill_gva_list() lacks a buffer
  capacity bound
- [Low] x86/hyperv: HV_TLB_FLUSH_UNIT missing when CONFIG_HYPERV is
  disabled
--

commit 7b43c673bb93aacc544621c23158af4076b10654
Author: Easwar Hariharan <easwar.hariharan@linux.microsoft.com>

x86/hyperv: Make fill_gva_list() available outside of mmu

This commit moves HV_TLB_FLUSH_UNIT and fill_gva_list() from
arch/x86/hyperv/mmu.c to arch/x86/include/asm/mshyperv.h, renames the
helper to hv_fill_gva_list(), and adds a stub for CONFIG_HYPERV=3Dn.

> diff --git a/arch/x86/include/asm/mshyperv.h b/arch/x86/include/asm/mshyp=
erv.h
> index 20d947c2c758b..cb81a21497794 100644
> --- a/arch/x86/include/asm/mshyperv.h
> +++ b/arch/x86/include/asm/mshyperv.h
> @@ -56,6 +56,41 @@ bool hv_isolation_type_tdx(void);
>  DECLARE_STATIC_CALL(hv_hypercall, hv_std_hypercall);
>  #endif
> =20
> +/* Each gva in gva_list encodes up to 4096 pages to flush */
> +#define HV_TLB_FLUSH_UNIT (4096 * PAGE_SIZE)
> +
> +/*
> + * Fills in gva_list starting from offset. Returns the number of items a=
dded.
> + */
> +static inline int hv_fill_gva_list(u64 gva_list[], int offset,
> +				unsigned long start, unsigned long end)
> +{
> +	int gva_n =3D offset;
> +	unsigned long cur =3D start, diff;
> +
> +	do {
> +		diff =3D end > cur ? end - cur : 0;
> +
> +		gva_list[gva_n] =3D cur & PAGE_MASK;
> +		/*
> +		 * Lower 12 bits encode the number of additional
> +		 * pages to flush (in addition to the 'cur' page).
> +		 */
> +		if (diff >=3D HV_TLB_FLUSH_UNIT) {
> +			gva_list[gva_n] |=3D ~PAGE_MASK;
> +			cur +=3D HV_TLB_FLUSH_UNIT;
> +		}  else if (diff) {
> +			gva_list[gva_n] |=3D (diff - 1) >> PAGE_SHIFT;
> +			cur =3D end;
> +		}
> +
> +		gva_n++;
> +
> +	} while (cur < end);
> +
> +	return gva_n - offset;
> +}

[Severity: Medium]
Should hv_fill_gva_list() take a buffer capacity parameter instead of
relying on callers to bound gva_list[]?

Now that this helper is a cross-subsystem API in mshyperv.h, leaving
bounds checking to callers makes it easy to overflow the per-CPU
hyperv_pcpu_input_arg page.  The existing callers in
hyperv_flush_tlb_multi() and hyperv_flush_tlb_others_ex() already have
an off-by-one in their HV_TLB_FLUSH_UNIT division check, and the later
commit "iommu/hyperv: Implement SVA support for Hyper-V guests" calls
hv_fill_gva_list() in hv_flush_pasid_address_list() with no capacity
check at all.

The other flush-list helper declared in this header,
hyperv_fill_flush_guest_mapping_list(), checks the limit internally and
returns -ENOSPC.  Passing a max_gvas bound to hv_fill_gva_list() and
returning -ENOSPC when exceeded would prevent out-of-bounds writes.

[ ... ]

> @@ -258,6 +293,11 @@ static inline struct hv_vp_assist_page *hv_get_vp_as=
sist_page(unsigned int cpu)
>  {
>  	return NULL;
>  }
> +static inline int hv_fill_gva_list(u64 gva_list[], int offset,
> +				unsigned long start, unsigned long end)
> +{
> +	return 0;
> +}

[Severity: Low]
Should HV_TLB_FLUSH_UNIT also be defined when CONFIG_HYPERV is disabled?

Callers of hv_fill_gva_list() need HV_TLB_FLUSH_UNIT to check whether a
range fits in gva_list[], as arch/x86/hyperv/mmu.c does.  Because
HV_TLB_FLUSH_UNIT is defined inside #if IS_ENABLED(CONFIG_HYPERV), any
code compiled with CONFIG_HYPERV=3Dn that uses both this stub and
HV_TLB_FLUSH_UNIT will fail to build.  Moving HV_TLB_FLUSH_UNIT outside
#if IS_ENABLED(CONFIG_HYPERV) would keep the CONFIG_HYPERV=3Dn contract
intact.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-hyperv-pvi=
ommu-gsva-v1-0-4e3501505ea1@linux.microsoft.com?part=3D2
