Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797878095;
	b=lZDTAehFrAeqOZkcRbANwxozFuPF2SPV6VZ7FCGVWMZTGI1PMv8YUm4Xq/6lrdozadVp
	 C65Cos9F1sjW5AO30R4nD9T627cdrPmOIG21TKVxGrbjTFFr1j8ioJuAk3vDiG/wqVf+s
	 6k9PQuFCWQMzCYEFfWQ0R5ycv0ewA8Y051EMh/Xspt4nx5zJ9Rij0ppiXK/Dx97GYvLFw
	 PhYsQgpECRGJmkgs9BpHQZ79W/KBmV9d8SM0qxrteRCTvaUvO3ymnhbyOOEMN2grtACRl
	 yMLnmoroWT/8zswsv+W8ceC7069t+i7ZtTML9geptHN4DHyBA8NNJNdxP0W9F45hZMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878095;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=JsLjRtYx8DXl/DVUXK0yBs0xng2002UqNVoAsnvaiYk=;
	b=qvEg8YfNJwwsD0L7OXx8E2hGRzdSxDzrNp5jwS+jwvQpbqIAgZ+7TBbZj0IPO7M0wSSU
	 e6cOgjB104N0JHp1OMBSkX6/gAtfwpMbVWI9I046IsiwuFkfDBugDv8AYqpD8fmAPOHnn
	 idVxS89z0wIoaqFHymGfuFbVEcEGzxu45NYbdWDztWBDiYOe6W+ZM9fXM7hVc44AbL7xx
	 fbE+VBR7QginToUIUxcpRqmFoRQ+IuMcnAwp9TRahkvlfQwnW4Y636ZA+W1iR9/6ZvYJn
	 +wQM7XJNHs7svq7gCOFK5GJZolfn+qkjNbbVOwV6fYEVcrUO83KA8cnMu1TPugh5/3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GY54y77B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39974606B9AE;
	Mon, 21 Dec 2026 18:34:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GY54y77B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4F5B1F000D9;
	Mon, 21 Dec 2026 18:34:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797878094;
	bh=JsLjRtYx8DXl/DVUXK0yBs0xng2002UqNVoAsnvaiYk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GY54y77BAuwJqMgLrjRyK8aOiRfSFP0zKMo+pXZYKGchb8Esafzq4L3sBfNLP5cyq
	 5FdTxBG0cQ5GRarFQfjiOhHpFnilu8UbnBlWvHS7csIYZqomEPsKEtVZF0Q7DXA1PK
	 N/fuKUcTLKN95bF/R/gdldX0rULpMNcqV73c9b/HU5MeiEIqKiem32mgGGan8tCiPg
	 Sy7/YRgeZDFtd88BBJsXRtwNBth60ppkAuEuUut8S6JpFvgPWvfRVoUxXdBym7pbnB
	 bSXfSyDj02i+5kzI5EYJ5/ilqN1JLD9tTwgwY+Ttol8h6tMorp07c+xLr88e0oRgYQ
	 f8YroXsy4rGmA==
Date: Mon, 21 Dec 2026 13:34:51 -0500
From: Hamza Mahfooz <hamza@kernel.org>
To: Michael Kelley <mhklinux@outlook.com>
Cc: Linux on Hyper-V List <linux-hyperv@vger.kernel.org>,
	"wei.liu@kernel.org" <wei.liu@kernel.org>,
	"mukeshrathor@linux.microsoft.com" <mukeshrathor@linux.microsoft.com>,
	"magnuskulke@linux.microsoft.com" <magnuskulke@linux.microsoft.com>,
	"dblanzeanu@linux.microsoft.com" <dblanzeanu@linux.microsoft.com>,
	John Starks <jostarks@microsoft.com>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Dexuan Cui <decui@microsoft.com>,
	Naman Jain <namjain@linux.microsoft.com>,
	Nuno Das Neves <nunodasneves@linux.microsoft.com>,
	Muminul Islam <muislam@microsoft.com>,
	Anatol Belski <anbelski@linux.microsoft.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] mshv: Add an ioctl to scrub partition state
Message-ID: <e9c517cc-2f82-4228-8cb4-1bbf7a5c4f98-hamza@kernel.org>
References: <20261029062801.28598-2-wei.liu@kernel.org>
 <179727275739.991049.2509511357597618007.b4-ty@b4>
 <MN2PR02MB68634F033D66E07FAB3BFAF9D45B2@MN2PR02MB6863.namprd02.prod.outlook.com>
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <MN2PR02MB68634F033D66E07FAB3BFAF9D45B2@MN2PR02MB6863.namprd02.prod.outlook.com>

On Sat, Dec 19, 2026 at 08:50:20PM +0000, Michael Kelley wrote:
> I'm confused about the status of this patch. What got applied to 
> hyperv-next was v1 of the patch. But there's a v2 RESEND [1] that
> seems to be the latest version, with additional Sashiko comments on
> that v2 RESEND. Should be v1 be un-applied until v2 (or a v3) is ready?
> 

As it turns out, the issue Sashiko reported on v1 isn't actually
reproducible, so the extra code from v2 isn't actually nessacary (and
that is why v1 was applied as is).

> Michael
> 
> [1] https://lore.kernel.org/linux-hyperv/20261214164858.861149-1-hamza@kernel.org/
