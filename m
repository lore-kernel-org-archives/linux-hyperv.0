Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797459784;
	b=d+SAoByy9YLCdVrPS+VoKD81yoRCvydy1rZFlbW/KA1VIBer5zEKZQ5oHxBfLJ+MeueR
	 WQAudY94RodkrZJTkVbkOi1GHXea/V7tvlxADR6hFoY2pDogZra83DenZNFIALcxGn1GQ
	 qbWkZTXAErJ7LurYMFGpieD6wEFuh3esMfH6wHrqOhht6HZyzzwzMqbTkCyEhGU6vyMFH
	 1+mbyu4iXvKY5BIUAZtvIT6DNnd1QW0Ef8BPy/cICYZY9/FR99Wt7vqgj+jn58OexUHOu
	 hKBH0wZlHJ2aBaf2off8NncAvlB5qS5FKZ606WRcOhcCt10IEVHXcvhC8Yjtnb0Fz5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797459784;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8L1YeTSMh/RkAMQrvGnDKTlycWY3yWOskiwTUba63Wk=;
	b=uKI9Xr5gsc408cMlTXYfW4h6H+jFses45WnaQnzTNf+YMXx5dmpaYxnFN3cJTXD+UcVw
	 n4lfUW3pdgNJcPd7TWqnRPXTneavoCwr7vTKS9WOb4lO4t9I0lWyvS3XJJL9Xujbwq1xe
	 TivNla5HeSGZj2EeL2FhmUevdLykqRtWdi9TrVpdCrHwsdwsszjzLco05BTLcZCExTaoR
	 9r3bQQW08zQRf++DethCQJBN414MnWJQpRd2gPzSWuTIaTtKlR4FGhS3X0Mht5oRlXfiC
	 pB5aAyoBGRhKXDi3mqSRS67Nl+Y8XMDfb7fjBFCR/IWpLTshcGQicGq8RahhYn1Uxog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="S/LfnK2J";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEC82606A31D
	for <linux-hyperv@vger.kernel.org>; Wed, 16 Dec 2026 22:23:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S/LfnK2J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 600C31F00936;
	Wed, 16 Dec 2026 22:23:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797459784;
	bh=8L1YeTSMh/RkAMQrvGnDKTlycWY3yWOskiwTUba63Wk=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=S/LfnK2JsUgqVB5g6s+miI0v+1xKkmb1aWlYF63x0beQlB540zbvYXUFrFZdwuB2y
	 GBSNLtRZakZgFmGQLUIiLy46bIF7VYOBjHmQW7vi2jIaZ4IaxF7dQyD6NS74f7V/JK
	 jLUKydMGL4ZotLZBefF03YpAcqJYM5JOsge9587kavTCoHaDsuJANmT+E+2MGBa14t
	 nMyE4XBc5R54KtN0Nv22eIBLTJvHeByF0AWWimL5Ckb8zenXhxdCSH0RABnansJC71
	 iwOjqOyPOtaULVk2CxaVd8VqW+CLBjhfHETJ/NoEMqMbHpdXNF2AsbWjwG6sgQeeER
	 WdGsCV52HKQFg==
Message-ID: <sashiko-outbox-274115@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH V1 2/3] Drivers: hv: Create REP_COUNT define
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mukesh R" <mrathor@linux.microsoft.com>, linux-hyperv@vger.kernel.org
In-Reply-To: <20261216221443.1983133-3-mrathor@linux.microsoft.com>
References: <20261216221443.1983133-1-mrathor@linux.microsoft.com>
 <20261216221443.1983133-3-mrathor@linux.microsoft.com>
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
Date: Wed, 16 Dec 2026 22:23:03 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] hv: HV_HYPERCALL_REP_COMP_1 left unrenamed under
  HV_HYPERCALL_INPUT
- [Low] hv: commit message contradicts diff on REP_COUNT macro usage
--

commit f90f61f7053cb60b708d2a0358dc56490a58c56d
Author: Mukesh R <mrathor@linux.microsoft.com>

Drivers: hv: Create REP_COUNT define

This commit adds HV_HYPERCALL_REP_COUNT_OFFSET and
HV_HYPERCALL_REP_COUNT_MASK for hypercall inputs, moves the existing
HV_HYPERCALL_REP_COMP_* macros under an output status comment, and
updates hv_do_rep_hypercall_ex() and kvm_hv_hypercall() to use
HV_HYPERCALL_REP_COUNT_OFFSET.

> When issuing a hypercall, the actual repeat
> count is part of the input struct at same bits. However, the same
> COMP_MASK is used to set it. This maybe confusing for anyone reading
> the code. Add HV_HYPERCALL_REP_COUNT_MASK and use it for counts
> instead of REP_COMP.

[Severity: Low]
Is the commit message accurate about which macros were used and updated?

HV_HYPERCALL_REP_COMP_MASK was only used in hv_repcomp() for output
status; hv_do_rep_hypercall_ex() and kvm_hv_hypercall() used
HV_HYPERCALL_REP_COMP_OFFSET.

This patch adds both HV_HYPERCALL_REP_COUNT_OFFSET and
HV_HYPERCALL_REP_COUNT_MASK, and updates those callers to
HV_HYPERCALL_REP_COUNT_OFFSET rather than HV_HYPERCALL_REP_COUNT_MASK.

[ ... ]

> diff --git a/include/hyperv/hvgdk_mini.h b/include/hyperv/hvgdk_mini.h
> index c7ab9e50ef6b5..948f09bb4bddc 100644
> --- a/include/hyperv/hvgdk_mini.h
> +++ b/include/hyperv/hvgdk_mini.h
> @@ -522,9 +522,9 @@ union hv_vp_assist_msr_contents {	 /* HV_REGISTER_VP_=
ASSIST_PAGE */
>  #define HV_HYPERCALL_VARHEAD_MASK	GENMASK_ULL(26, 17)
>  #define HV_HYPERCALL_RSVD0_MASK		GENMASK_ULL(31, 27)
>  #define HV_HYPERCALL_NESTED		BIT_ULL(31)
> -#define HV_HYPERCALL_REP_COMP_OFFSET	32
>  #define HV_HYPERCALL_REP_COMP_1		BIT_ULL(32)
> -#define HV_HYPERCALL_REP_COMP_MASK	GENMASK_ULL(43, 32)
> +#define HV_HYPERCALL_REP_COUNT_OFFSET	32
> +#define HV_HYPERCALL_REP_COUNT_MASK	GENMASK_ULL(43, 32)

[Severity: Low]
Should HV_HYPERCALL_REP_COMP_1 also be renamed to match the new
HV_HYPERCALL_REP_COUNT_* definitions?

Every in-tree caller, such as hv_apicid_to_vp_index() and get_vtl(),
uses it to set an input repeat count of 1 rather than output
completions.  Leaving a REP_COMP macro under HV_HYPERCALL_INPUT leaves
the naming cleanup incomplete.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216221443.1983=
133-1-mrathor@linux.microsoft.com?part=3D2
