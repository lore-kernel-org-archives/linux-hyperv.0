Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797210604;
	b=FHB1xpFWMxb/XmzuNEKlt9CaJXh5w1/nVpocI9Ntl83SigWvwLCN2hFlHZ8R7u/y7ZyD
	 ch718IhCX1CaRovFZnSuyDbCYuNAuUcpStI5cjDMwRFxytlkAQ1lFBekZ5BeEikHiCIsS
	 lqIy8qfXWWaUvP0kCBs4aUT3jkmjIEQJgDICG+vsWLHKc/ttUSHqW2FPgOsHuUjPKPOFK
	 ZUsmHjv0RTS8QNqT8ydPmmI4oBNKqJCIdwQBrbsXHWAxXS1+EpNepP1xnHCenW7U+BPyH
	 gdoHP1iRCPXAzGO2s+uzlPJ39nUWZUjsqakUUefUgDzqqZRaxm5129c85rLQwu+a+0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797210604;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=oEqBMYKC0Ab6EVQbOgbLefhsIAOyWxTsRvXPPLYQf0c=;
	b=YJpcwy1i8hcBRf4v1PrxmK9NRHxafOpTQ3mdncFmHCWzVknPBbdfSnVxVRbu2TJMwWm6
	 H6XVhBuoRbOiTJZnAusEGMCaIiRdIGwVSqys6GN/p+vsarI/poaSaoFBypkes9bvJwCGZ
	 wWm5ZE/Qw7IvscgxAyQoTDgK5N74+0HK2lWMqiLQx6RgIkhExwAzsGKGhFNdSke0sB/n2
	 mzq0DMSax/nSbDhGzbG7H++5Kpd/bPZBJLR7IaUOEY7j2OliiwvwYlOK8L4vPvZD5gB+L
	 ObMttarFrqL1JX2bV+FX4u86fQzr6+bRd2TAGd79vUG0CwUzeDtBFXNf0sWHWkWicAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UceL+pKk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29A85606A327;
	Mon, 14 Dec 2026 01:10:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UceL+pKk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81CBC1F00936;
	Mon, 14 Dec 2026 01:10:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797210603;
	bh=oEqBMYKC0Ab6EVQbOgbLefhsIAOyWxTsRvXPPLYQf0c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UceL+pKk5Nmr4JZhE2175eVqsFva9hZKJR5jG5MuWuEWV/N0/kWAIStD4uL00QcRF
	 yUL4pe+Rv5349mMel7X7mH0T2RD483oXG4/HrUx+RUrSKelzI9W0wmqLg+dGikyK4p
	 b3pBhte1Qo4oMGcQert+ehR37A42I/oiOhIYj1cFvvUQYnSWfW5xVZJWCI3CrDc12f
	 FJYAM7Y6ySguTLOedoDNVhlBLg9Fi35j7QRYKuDuvYAu0GykWQWyd7+AJdPVTP6cSB
	 gJJCc5PXmpjt0MiH/lQ5si+mcdr2r7yrQbN+Rc8G/TflvtIX7KzA0p+aBeugN22w0l
	 XEJbDelucgdbw==
Date: Sun, 13 Dec 2026 17:10:02 -0800
From: Wei Liu <wei.liu@kernel.org>
To: Naman Jain <namjain@linux.microsoft.com>
Cc: mhklinux@outlook.com, haiyangz@microsoft.com, wei.liu@kernel.org,
	decui@microsoft.com, corbet@lwn.net, skhan@linuxfoundation.org,
	rdunlap@infradead.org, linux-kernel@vger.kernel.org,
	linux-hyperv@vger.kernel.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH v2 1/1] Documentation: hyperv: Update docs for PCI
 pass-thru device support
Message-ID: <20261214011002.GB2764453@liuwe-devbox-debian-v2.local>
References: <20261105180922.69256-1-mhklinux@outlook.com>
 <1a768ba9-5848-49d0-b842-b3de2b3e4503@linux.microsoft.com>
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
In-Reply-To: <1a768ba9-5848-49d0-b842-b3de2b3e4503@linux.microsoft.com>

On Fri, Nov 06, 2026 at 11:11:20AM +0530, Naman Jain wrote:
> 
> 
> On 11/5/2026 11:39 PM, Michael Kelley wrote:
> > Add a section to the documentation describing the IRQ domain and IRQ chip
> > hierarchy that is created for virtual PCI devices, including the
> > differences on x86 and arm64, and the reasons for those differences.
> > 
> > In the context of the IRQ domain and chip hierarchies, describe how the
> > CPU selected for effective affinity is spread across CPUs in the affinity
> > masks. Again, account for the differences in x86 and arm64.
> > 
> > Finally, rework existing text on how MSI messages are composed. Provide
> > an expanded section on the overall approach that Hyper-V takes to MSI
> > messages. The section provides more context on the handling of MSI messages
> > in the Hyper-V vPCI driver, and why it is structured the way it is.
> > 
> > Signed-off-by: Michael Kelley <mhklinux@outlook.com>
> > ---
> > This doc update assumes that the patch to implement effective
> > affinity spreading for arm64 SPIs [1] is accepted.
> > 
> > [1] https://lore.kernel.org/linux-hyperv/20261101021928.52649-1-mhklinux@outlook.com/
> > 
> 
> Subject to above patch going in first.
> Reviewed-by: Naman Jain <namjain@linux.microsoft.com>

There is a pending comment on the prerequisite patch so I'm holding off
applying this.

Wei
