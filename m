Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796954146;
	b=FlloH5T6qW0AYNaM62WtGJ4/eEcRm/34F53MaoMurzaHzhX5jH9CCWMwp/H39oLjdy7A
	 GxQAE3bN4xzFhUYK7gAR5PaBEneH5RJGdwQfBHGM5akMaeFMFinIG8msyCMVXAK4w5n8l
	 XaAV5+JanEmZFLj8eBlug2upZHQbHcJl1aAfWb00tyxI13PNJqDAdLiZnIiusa0K7d+gX
	 9cEKjxwmaYTMY0msyWz3WPxt9YB+syHSdDEMyN/P+enSwnn9mS9+q2cymmCog3CtbdVGE
	 8kpgl3nNN0iZhvWtjeup2q1Xtcd1nnoO2pkdId1UsGdpJ2qwtOzsNsl2ci9qqEJh3Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796954146;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=paS3mOX/fNWVJZ53Iwk/ADC4L16vT62RwRdsDb2PRuc=;
	b=Pc5gyYedr6hHbitTp/jPl9FcazEWD8aTGZ+F3yU6jxmFWb1SK8lUgcjQFKsWGnG5MEI+
	 k2fCYgF0kayJJk2pwgjkw+f1C4yp6uKsToXwZmYfR83srDYODRH2qEtd3hkOgBVTFFNTV
	 qiou89XbxQbzkRuK3MdtZuXQUvBd9I/teDZxLlIe8HDmlbmSqExR2AstynsgmSS7YfYzf
	 PKIdXlvk1HfUJAod21nauMZwWIu362cVfgSz6XY31FFOsUaScDIH0alEC+oJewaaVbtoB
	 u4V1xlYEd1v148bq0yboEdh0CGPEpIR/hNL2f8pBt/veqq5zqwTIJJimWk8kBcjRzbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="l/488yMY";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EA4B606A31A
	for <linux-hyperv@vger.kernel.org>; Fri, 11 Dec 2026 01:55:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l/488yMY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37BD61F0092B;
	Fri, 11 Dec 2026 01:55:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796954146;
	bh=paS3mOX/fNWVJZ53Iwk/ADC4L16vT62RwRdsDb2PRuc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=l/488yMYU+148YGVqpOdct1uJU+Bs9oneeczzsGmX4nxQrGvkLXYRXMceJLOS+ooc
	 5MWL1hqeez3vBCxxUek2P+42HlrhmC1PGz7QPHKI8SnbtJ2zBw3QLUYS8VG85ii1pb
	 Q0uroJf0agdCapiJPOx049VEeQlvajkrCVrb6grUeUKqIVucJzyroQGv9utW9mKwfW
	 9Z+xiv/IJyxyH61LVwZecCkvvUQGPP8Tt49GsadXp81JTwKVPP1jLobyQ9jw95QwRo
	 RwtwiXzEnhbUsLSseHoIlEE2T1SZMjchLy2oCcVy2TSy73UGg9ahasK/4adO1d6i2O
	 75J9iQjCq9V9w==
Message-ID: <sashiko-outbox-262326@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH V5 1/5] mshv: Add gfp flags to deposit memory logic
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mukesh R" <mrathor@linux.microsoft.com>, linux-hyperv@vger.kernel.org
In-Reply-To: <20261211014556.972667-2-mrathor@linux.microsoft.com>
References: <20261211014556.972667-1-mrathor@linux.microsoft.com>
 <20261211014556.972667-2-mrathor@linux.microsoft.com>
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
Date: Fri, 11 Dec 2026 01:55:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mshv: GFP_ATOMIC 2 MB deposit loop in hv_call_deposit_pages()
  drains reserves
--

commit cf5110833955f5dab8d890aab7bc0b8be6bb08a9
Author: Mukesh R <mrathor@linux.microsoft.com>

mshv: Add gfp flags to deposit memory logic

This commit threads a gfp_t parameter through hv_deposit_memory_node(),
hv_call_deposit_pages(), and hv_alloc_dep_pages(), and adds
hv_deposit_memory_gfp() so callers can deposit hypervisor memory from
atomic context.

> diff --git a/drivers/hv/hv_proc.c b/drivers/hv/hv_proc.c
> index f811bb5c42a1d..8380e9050f467 100644
> --- a/drivers/hv/hv_proc.c
> +++ b/drivers/hv/hv_proc.c
> @@ -22,7 +22,7 @@
>   * Returns: number of pages allocated or -ENOMEM
>   */
>  static int hv_alloc_dep_pages(int node, u64 *pfna, u64 *lastpfnp, int nu=
m_pages,
> -			      bool single)
> +			      bool single, gfp_t gfp_flags)
>  {
>  	struct page *page;
>  	int num_allocd, count =3D 0;
> @@ -37,7 +37,6 @@ static int hv_alloc_dep_pages(int node, u64 *pfna, u64 =
*lastpfnp, int num_pages,
>  	while (num_pages) {
>  		/* Find highest order we can actually allocate */
>  		int order =3D 31 - __builtin_clz(num_pages);
> -		gfp_t gfp_flags =3D GFP_KERNEL;
> =20
>  		if (!single)
>  			gfp_flags |=3D __GFP_NOWARN;
> @@ -81,7 +80,8 @@ static int hv_alloc_dep_pages(int node, u64 *pfna, u64 =
*lastpfnp, int num_pages,
>   * so we must split that also. Lastly, HV_MAX_CONTIGUOUS_ALLOCATION_PAGE=
S is
>   * not guaranteed to always be power of 2.
>   */
> -static int hv_call_deposit_pages(int node, u64 partition_id, bool contig=
uous)
> +static int hv_call_deposit_pages(int node, u64 partition_id, bool contig=
uous,
> +				 gfp_t gfp_flags)
>  {
>  	struct hv_deposit_memory *hc_input;
>  	int i, rc, num_pages;
> @@ -98,14 +98,15 @@ static int hv_call_deposit_pages(int node, u64 partit=
ion_id, bool contiguous)
>  		num_pages =3D HV_DEPOSIT_MAX;
>  	}
> =20
> -	hc_input =3D (struct hv_deposit_memory *)get_zeroed_page(GFP_KERNEL);
> +	hc_input =3D (struct hv_deposit_memory *)get_zeroed_page(gfp_flags);
>  	if (hc_input =3D=3D NULL)
>  		return -ENOMEM;
> =20
>  	hc_input->partition_id =3D partition_id;
>  	pfna =3D hc_input->gpa_page_list;
> =20
> -	rc =3D hv_alloc_dep_pages(node, pfna, &lastpfn, num_pages, contiguous);
> +	rc =3D hv_alloc_dep_pages(node, pfna, &lastpfn, num_pages, contiguous,
> +				gfp_flags);
>  	if (rc < 0)
>  		goto out_free;

[Severity: Medium]
Can forwarding GFP_ATOMIC directly into hv_call_deposit_pages() drain
emergency atomic reserves and cause long stalls in atomic context?

For non-contiguous deposits, hv_call_deposit_pages() requests
HV_DEPOSIT_MAX (512 pages, 2 MB) with gfp_flags unchanged.  When called
with GFP_ATOMIC from iommu_domain_ops.map_pages(), every page retains
__GFP_HIGH and can drain emergency reserves below WMARK_MIN.

Under fragmentation, hv_alloc_dep_pages() also recomputes order from
num_pages on every iteration without capping failed orders.  Without
direct compaction or reclaim, this can run up to 3,595 failing
high-order slowpath probes plus 512 order-0 allocations atomically.

When !gfpflags_allow_blocking(gfp_flags), consider capping the deposit
batch size, tracking the highest failed order in hv_alloc_dep_pages(),
and dropping __GFP_HIGH (for example using GFP_NOWAIT | __GFP_NOWARN)
for speculative bulk pages.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211014556.9726=
67-1-mrathor@linux.microsoft.com?part=3D1
