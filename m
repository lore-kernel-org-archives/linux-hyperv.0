Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797080373;
	b=dlzNBezWUpsQl+2Ulk88J0XvNtmlnhuM4i8Hg66wvznGna/N4rfe7G20ZIsjQjv4yQrf
	 wnpVsoyZNz+GBbkEr4I+10oiXiKObSUDsf9vis7CknzQ+xG2oawRLKfbf0U3S4I6Dz0Wm
	 cH2YSahXb1v5G0jvnRBR7BD4otxjzkGOBPnmqReA2BRlwd9DzwzWlbTrnuZzAEXdbiLLJ
	 clWik2xAS/d6xCk4m8BaOTvagCIJCguQGWtHiBI52xjfI7kStBS1kKHrotLXSTDiRDc0k
	 RwbKtKimF+DmFtDd6SsgkqD95P3cryN2bZqDRVlmdFW+yYePi2m5TqcEkrzoHjhsOhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797080373;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xqUWOsi+ezulFpX4VEQ4hkkRXGNp9lqx9j9hRdxBskQ=;
	b=dSndbcLWkkNNQ1rh4HbSbBsccwbyuYYQMAvUWev1qu6n+8cbKeTDv7fZX97bUZNwosyt
	 xSZYCstXNaeogpb2Sd0Gk/j1iNOICjTpA5TAxTRb6vzEUY8luIrtSBcGt3o1EtR2lByI7
	 GI4Rl37ST0iolpIOAw/vXvZAzbOI7VN6OVAU3O1vEYUiytICJo+bWPn5CTyAvMmVxHLPs
	 ty++KWkDaC9w5dK7Y1n59TwjdayILGSJRtcYkWnnQgqM4f8cJthrbH4JEbCNqUguRB79q
	 59RrnOPhewHpQPELIWrt8zvuHPx9zaDwGrNMdDlPq4+tqOiKEnge6mT8Bll6XQ/AQlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j1h1OzT8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA03E606A31A;
	Sat, 12 Dec 2026 12:59:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j1h1OzT8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 614731F00936;
	Sat, 12 Dec 2026 12:59:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797080373;
	bh=xqUWOsi+ezulFpX4VEQ4hkkRXGNp9lqx9j9hRdxBskQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j1h1OzT8WWxm+cdVqT7UvSvR0HTWXAHO8WlfmmHVY6cT3vlC7fIYe+e6/vyo7XVaF
	 24RWcVfoOqhj56Hp/nrfZNEupy43g0n8e2dFRoWzfFiLwqnrptz5g+7r4l3KZQW/DP
	 +xr2oJbt364mfRSIp7Vxsyd/EAYPsLUqvdmxUb26p8l2rSuf0scSxageVZDCzz0ntJ
	 Y3Mk9I5mE8NMOqyGR1ncec1lGdg5N/fxaNOi3S5qI66mkNL7kSAi0OQ96RBVXWF/sv
	 duI8gx/60IGbIWznU1i2PiC1HstLdYlWf+fCvCXz8BwkAU5A3RP7YqZSzADO5d2Ic7
	 ar6IJhKjeaFmg==
Message-ID: <sashiko-outbox-265559@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 5/7] x86/cacheinfo: Don't return the AMD L3
 attribute group before it is set up
Reply-To: sashiko-reviews@lists.linux.dev
To: "Saurabh Sengar" <ssengar@linux.microsoft.com>
Cc: linux-pci@vger.kernel.org, linux-hyperv@vger.kernel.org
In-Reply-To: <20261212124607.1623011-14-ssengar@linux.microsoft.com>
References: <20261212124607.1623011-9-ssengar@linux.microsoft.com>
 <20261212124607.1623011-14-ssengar@linux.microsoft.com>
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
Date: Sat, 12 Dec 2026 12:59:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] x86/cacheinfo: unnecessary dynamic attr allocation in
  init_amd_l3_attrs()
--

commit 9553feb8fdde1924a48e5087cb2907f3aae0db89
Author: Saurabh Sengar <ssengar@linux.microsoft.com>

x86/cacheinfo: Don't return the AMD L3 attribute group before it is set up

This commit makes cache_get_priv_group() return NULL when
cache_private_group.attrs has not been initialized yet, so that
cache_private_group is not handed out before init_amd_l3_attrs()
populates it.

> diff --git a/arch/x86/kernel/cpu/amd_cache_disable.c b/arch/x86/kernel/cp=
u/amd_cache_disable.c
> index 9ab460bc11a25..df4c3689febca 100644
> --- a/arch/x86/kernel/cpu/amd_cache_disable.c
> +++ b/arch/x86/kernel/cpu/amd_cache_disable.c
> @@ -280,6 +280,9 @@ const struct attribute_group *cache_get_priv_group(st=
ruct cacheinfo *ci)
>  	if (nb && nb->l3_cache.indices)
>  		init_amd_l3_attrs();
> =20
> +	if (!cache_private_group.attrs)
> +		return NULL;
> +
>  	return &cache_private_group;
>  }

[Severity: Low]
Can init_amd_l3_attrs() be removed altogether instead of guarding
cache_private_group.attrs at runtime?

cache_private_attrs_is_visible() already checks AMD_NB_L3_INDEX_DISABLE
and AMD_NB_L3_PARTITIONING for all three attributes and hides unsupported
ones.

Using a static attribute array and a static const cache_private_group,
with cache_get_priv_group() checking !nb->l3_cache.indices, removes the
heap allocation, its failure path, and the mutable global state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212124607.1623=
011-9-ssengar@linux.microsoft.com?part=3D5
