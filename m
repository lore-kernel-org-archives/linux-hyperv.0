Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882180;
	b=uY4sF8zoQ5tVIGx138ck8GFEDFtO1rEH4sflD/fWAuZbPSMu08s00pUQRqtwy4AcrHTy
	 VPfit7EZDwp3oB2uTLyt09MvGNOheMsWUqzV5l/TTCpymWv4ugO111PGicddGYqGChUii
	 2zx6VxfO9epoYf4XCO++urDCJdReR6I+4ujFzCBDpHQ+E6TFpPty3/7M8Mgf5bqF20rZ1
	 Mmbazk+HrabdvY9V2hv8V60Znm6hO59IrbWYcbzBZFtHv1cqJmvmYiMpX/xhXdP/5LXpM
	 TzZG1dOSGsvBnvIR2pYnv6SeS9M8NZ6SANudwkN8OTkmub64/tsH00wimd25Gzibqhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882180;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=sgfWS+tWsMj7/YZJe8ysFZifO6IUqmbF10/EvwEiiMk=;
	b=ISiODFjApPi0RRUN0ZHbatIHawnjvt7HYFqiGgcNin5Oz17sWaQOGVw0X6DJm/CCMZI8
	 p1efSOTfGdGM1q24WWSL7q4POFS5ZF5OHWdtRtJjAlM+JC6haWsAAVw9Z71com9OPyMJp
	 IsGF2L3siR91CrLpFJQ8h+UWOOlhKpTDNUO84ppmb0kxoEReXw/W27A5CY3CHwBBZQXbE
	 ergcxTNYTLsSni9nUKBxgjdfxxvAB5G/FbaudwOmFSRQg9AF/IXND0ylxfXZsWG7CDFY6
	 uL/LGFn354QD3zzCSlO116CAqm/judt0BGWkI5PdYCbzOfgNgyFZ8/2jwB4ho4TaSAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CF28u8PW;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CE01606A333
	for <linux-hyperv@vger.kernel.org>; Mon, 21 Dec 2026 19:43:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CE01606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CF28u8PW
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b5dd3ea77eso11401a91.0
        for <linux-hyperv@vger.kernel.org>; Mon, 21 Dec 2026 11:43:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797882179; x=1798486979; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sgfWS+tWsMj7/YZJe8ysFZifO6IUqmbF10/EvwEiiMk=;
        b=CF28u8PWj46K9fbDENYkfHWDWN9+fAid2axpnlcvJZkPF4gDEY5M0pG4xEsHo25F6p
         uEEkoZ7t6x2TPeczDb7EnD+qYdrE+mugGFBDLjWXStqZTkqf6uoXJZmcdR+pTIy6gijD
         bhHQF+KehMk3PGOQXAJVDTRfPkqc/ju7r3Offo8TSxQFCsBniNgL2DKd+AD+qGtYw4Cq
         xh3w3ENxbA222R/5ZRmygxVvDQfuXKI+yncTUWz+byuXCJMKJsq0puyFHbtgqD4Gb/UM
         yT2Of/PgjJGzk1XDDIR3ATxocUh7mfXF/twQu4do+CMT4N7rUKeyKZWkY8QZzZYO85qn
         9gFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882179; x=1798486979;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sgfWS+tWsMj7/YZJe8ysFZifO6IUqmbF10/EvwEiiMk=;
        b=qxSY5MEtSsjBG1+CSbB1Zj8UB5Xl7lfeZbEorsZbenD9usmvbdb62HlTEA1y/pspH5
         ycO9bArkPFsmR9QoBzjJ5JFoxStHebUasStUqcT+gA9biohS9q/D9bptDNlOy0QYNiYZ
         EmcyU+mOJIBsy97eo1OVwBYgXFuaC2+dvnwfEsN2WIseVmdvl/G3y25bvUDIxYedHvTF
         KMnl9zRf8uRuwhUODJ6IJ9U4Vp9NDVK00wB2ZnQILz+fodJx4NlaJjD775dZ1oiiogS9
         CwOih0RdFRkiCxU3DSu93GoJahVDAbJ/R1VO1ipSQM4JLD+tOGtzDy+7eSa9S/ApneO9
         IFug==
X-Forwarded-Encrypted: i=1; AL+hErFQVZ49RNlRqVoRDMS3fwM3rYtGiw5xnFZ5lf7d/bri02XezCUf3clPqf9ZGngd86udGs2pP2JNvBLPuO4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHc7sFOO96zXyb6yIsyzr9KMc0qOauPYlwvK/tMTP9vkyREqCms
	aGlhU+TN3aa0eqv8SBTh8Yt+Aysq7C5e08beGgvkVeLQkvh4st+CIq/A65w/F2RWA78kVViVlcv
	KWwrOBA==
X-Received: from pjbpd14.prod.google.com ([2002:a17:90b:1dce:b0:3b3:e9f1:8371])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:3b4b:b0:3b0:e2a9:3466
 with SMTP id 98e67ed59e1d1-3b9b3f24f72mr5979214a91.16.1797882179331; Mon, 21
 Dec 2026 11:42:59 -0800 (PST)
Date: Mon, 21 Dec 2026 11:42:58 -0800
In-Reply-To: <d85fa5be-0361-4e67-a3d3-5bde26e15a9c@intel.com>
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20260806233609.212337-1-seanjc@google.com> <20260806233609.212337-12-seanjc@google.com>
 <d85fa5be-0361-4e67-a3d3-5bde26e15a9c@intel.com>
Message-ID: <aymBQnzso8z2STkc@seanjc-mac.roam.internal>
Subject: Re: [PATCH v6 11/51] x86/tsc: Add dedicated hypervisor hooks for
 getting known TSC/CPU frequencies
From: Sean Christopherson <seanjc@google.com>
To: Dave Hansen <dave.hansen@intel.com>
Cc: Kiryl Shutsemau <kas@kernel.org>, Rick Edgecombe <rick.p.edgecombe@intel.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, "K. Y. Srinivasan" <kys@microsoft.com>, 
	Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
	Dexuan Cui <decui@microsoft.com>, Long Li <longli@microsoft.com>, 
	Ajay Kaher <ajay.kaher@broadcom.com>, Alexey Makhalov <alexey.makhalov@broadcom.com>, 
	Jan Kiszka <jan.kiszka@siemens.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>, Juergen Gross <jgross@suse.com>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	John Stultz <jstultz@google.com>, Vitaly Kuznetsov <vkuznets@redhat.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	Boris Ostrovsky <boris.ostrovsky@oracle.com>, Stephen Boyd <sboyd@kernel.org>, 
	Miroslav Lichvar <mlichvar@redhat.com>, x86@kernel.org, linux-coco@lists.linux.dev, 
	kvm@vger.kernel.org, linux-hyperv@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org, 
	xen-devel@lists.xenproject.org, Michael Kelley <mhklinux@outlook.com>, 
	Tom Lendacky <thomas.lendacky@amd.com>, Nikunj A Dadhania <nikunj@amd.com>, 
	David Woodhouse <dwmw@amazon.co.uk>, David Woodhouse <dwmw2@infradead.org>, 
	Thomas Gleixner <tglx@linutronix.de>
Content-Type: text/plain; charset="us-ascii"

On Wed, Dec 16, 2026, Dave Hansen wrote:
> On 8/6/26 16:35, Sean Christopherson wrote:
> >  .../admin-guide/kernel-parameters.txt         |  3 +-
> >  arch/x86/include/asm/acrn.h                   |  5 ----
> >  arch/x86/include/asm/x86_init.h               |  4 +++
> >  arch/x86/kernel/cpu/acrn.c                    | 10 +++++--
> >  arch/x86/kernel/cpu/mshyperv.c                |  6 ++--
> >  arch/x86/kernel/cpu/vmware.c                  |  8 ++---
> >  arch/x86/kernel/jailhouse.c                   |  6 ++--
> >  arch/x86/kernel/kvmclock.c                    |  6 ++--
> >  arch/x86/kernel/tsc.c                         | 29 ++++++++++++++-----
> >  arch/x86/xen/time.c                           |  4 +--
> >  10 files changed, 50 insertions(+), 31 deletions(-)
> 
> I think this needs to be refactored. This is both adding the new
> hypervisor hooks and the code that interacts with the platform hooks.
> Simultaneously, it moves several guests over.
>
> I was also surprised that the TDX/SEV hacks here:
> 
> >  	if (cc_platform_has(CC_ATTR_GUEST_SNP_SECURE_TSC))
> >  		known_tsc_khz = snp_secure_tsc_init();
> >  	else if (boot_cpu_has(X86_FEATURE_TDX_GUEST))
> >  		known_tsc_khz = tdx_tsc_init();
> >  
> > +	/*
> > +	 * If the TSC frequency wasn't provided by trusted firmware, try to get
> > +	 * it from the hypervisor (which is untrusted when running as a CoCo guest).
> > +	 */
> > +	if (!known_tsc_khz && x86_init.hyper.get_tsc_khz)
> > +		known_tsc_khz = x86_init.hyper.get_tsc_khz();
> 
> never ended up getting replaced by a "x86_init.hyper.get_tsc_khz" even
> later in the series (unless my grepping is failing me).

Because they aren't hypervisor specific hooks, they're vendor specific "arch"
hooks.  Critically, the information from snp_secure_tsc_init() and tdx_tsc_init()
comes from trusted firmware, not from the untrusted hypervisor.

> Some of this:
> 
> >  	if (early) {
> > -		cpu_khz = x86_platform.calibrate_cpu();
> > +		if (known_cpu_khz)
> > +			cpu_khz = known_cpu_khz;
> > +		else
> > +			cpu_khz = x86_platform.calibrate_cpu();
> 
> looks, to my untrained eye, like it is simply adding functionality for
> (known_)cpu_khz that's already present for tsc_early_khz/tsc_khz.

No?  tsc_early_khz is a user-provided param, and this code *sets* tsc_khz. 

> It _seems_ like something that deserves its own, separate patch and
> discussion.

This is that patch.  I can elaborate on:

  explicitly prioritize hypervisor-provided frequencies over native methods

if that would help.  The TL;DR is that hypervisors have been hacking in overrides
of native methods for years, this just formalizes that with dedicated APIs to
clean up the hackery.

> I _think_ I like where this is all going, though. This does start to pay
> off in ~17/51.
