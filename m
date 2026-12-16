Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448287;
	b=Lx1XmHZ8Uni0OHVAjjh6cS/y97ugvb6TQ1k5fqttI0LslXDPh9IBufC39TD8XAMnVwZ1
	 uFydMPOS/2ItaoNbGuuJPJaeQ5swHjJ05ikoQbtgIriwbW3YeJyK7Tgbhjejxd97hsG+y
	 dseR6ocdQxdUxOaj8mEfwni2TYM10BXow0SghqoVuRGj6RHOMj8Ovdo2fpQKh2qgWqy3p
	 XlptNtLJ56MCi9Y3F2BKBUEWjS4pNIDn5Eqhp9iK5godu4aZ+WKALa6J05QeU3t31w5tM
	 eaCmkf+qI1/cPgrpngF1MCj0hcN0EjWjiRwVNke1H1EPlqB0HEXxnQ1EDw1+BGrj46w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=iwiGrftU1nEEUshb4GTCGaQQKvYYEpX0hhH+2nj+lTE=;
	b=e+fZhdnkUgx+9s+pYrc/I8SeW2mipGBjrvPLe59haIS2GmvynJ/3ZI5Gd7OZjvab4FLn
	 PnTGLbAvJCO1l2HoSusjjFGxGKTwAkxRRzmBFPBxjLR2HUjkE6T8k4wheylqltGJNxk9F
	 6bGQiItKppIef+WPKKWHsVWFQz4kIQ8vXd9PMzvu0zHkm86G/VevgOPHWw6OtYzq1KqhU
	 bGZSM17b9xh+f8k3aB0qYHD1SjqXOMTJ3vBXCZbecaBpP+nmzXl7uOI/mhusNzamJ8AhH
	 5H1qVv4xAp9q837JLQmTm4A4YUAZL1ZMrTHbje7mqOq598eenMfD3LTQahK08qG4DSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EIAMyxhe;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94A61606A333
	for <linux-hyperv@vger.kernel.org>; Wed, 16 Dec 2026 19:11:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94A61606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EIAMyxhe
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso2236454a91.1
        for <linux-hyperv@vger.kernel.org>; Wed, 16 Dec 2026 11:11:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797448287; x=1798053087; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iwiGrftU1nEEUshb4GTCGaQQKvYYEpX0hhH+2nj+lTE=;
        b=EIAMyxhehNfxu/4Xvv2VXYSL5HrUQQloK34od12/TqkP7iT+I37aiqhW3Z4ayqdwuz
         Io9WNqmqBDaH45ZrI2ECZgpVpIDSX+YmGilidCE4WlTsAZL+zYIlE8IAd1lIqP1f5kW5
         Z41DWsjM0L4dXiApp503afrPeHGRp6Bgvr+Qw9MZwXkOvSRALipbFtp6jtg9kCxXQDrV
         lW+gOHf/EAvPY7cKEqTpYZ/DsDfHMQJKKk65WKqwdwpPjRqXcGlkGo+Hi2fOtat8qfpr
         F+m9d6WwhrtguW0rvOPo2kPnjzoxJGaLhVwjKWGZctCiAJMgGujfC6DaXNYXnUPviEZM
         cv7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797448287; x=1798053087;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iwiGrftU1nEEUshb4GTCGaQQKvYYEpX0hhH+2nj+lTE=;
        b=jpCPWfd944tkn/nOIZKQG2WFYOx5Pr+enifB4rTKssbBHWxk6lHR6NVYTKHBn+AIH8
         Sc7YPYeS/IDQxl8GkZaknUQtLBctemWwIOFZFWfup/CgnwYocAKG6i28djHX10L8Gqh7
         23P+GEsjt92L1bj3AFfkVOi5aL8jCay0xe0I39rH9fhxCSgU7ffuuzqpEGrUWsHtJ7bz
         M2N9pv5NQfc4sJ5yp5XM8j2a0bVa2TrOMM74rIAaHowNLvwikxzPnAITq4TBWMSu+nCd
         XV8RwbR24Ee+CEo8qH6t4b9efUVpJw6HTiDgvUxyY2mbiF4WKke8WgPZAvmKJKWpFIFD
         IwKg==
X-Forwarded-Encrypted: i=1; AL+hErGHYjIUcBYSMhzhM27Bfq437oqCpglh1k2mhgpGztKMbhhNF7yvfY5t8Wa+3rZrBgRNh7GcHreSN4l9Ky8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUoTEpuN3fTA5vz9aM9QSWC6xDKEeCJl4cT2k7qqh40jXWmguc
	fSg4AyNVVYYTTUmw3grczIPBYWPXhUdJ1FH57BkQIH07hqwBzl1bJiMkk/UpKP+WKEMPg22VhVE
	WkWbahA==
X-Received: from pgam7.prod.google.com ([2002:a05:6a02:2b47:b0:ce1:65c3:4e06])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:530b:b0:3b3:ba43:54bf
 with SMTP id 98e67ed59e1d1-3b94c9a2c09mr2983126a91.27.1797448286721; Wed, 16
 Dec 2026 11:11:26 -0800 (PST)
Date: Wed, 16 Dec 2026 11:11:25 -0800
In-Reply-To: <852ea35e-5db8-4527-a7c3-4c14b9fbd4da@intel.com>
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20260806233609.212337-1-seanjc@google.com> <aqLv9GwBNymyHs8q@google.com>
 <c9a6455eb88c24d4271b7a7c86f7a4e90799e40a.camel@infradead.org>
 <auuJjiowddGlysWI@google.com> <852ea35e-5db8-4527-a7c3-4c14b9fbd4da@intel.com>
Message-ID: <ayLiXZFkDS5UXYvW@seanjc-mac.roam.internal>
Subject: Re: [PATCH v6 00/51] x86: Try to wrangle PV clocks vs. TSC
From: Sean Christopherson <seanjc@google.com>
To: Dave Hansen <dave.hansen@intel.com>
Cc: David Woodhouse <dwmw2@infradead.org>, Kiryl Shutsemau <kas@kernel.org>, 
	Rick Edgecombe <rick.p.edgecombe@intel.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	"K. Y. Srinivasan" <kys@microsoft.com>, Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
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
	Thomas Gleixner <tglx@linutronix.de>
Content-Type: text/plain; charset="us-ascii"

On Wed, Dec 16, 2026, Dave Hansen wrote:
> On 11/4/26 11:37, Sean Christopherson wrote:
> > Note, this also provides meaningful hardening for SNP and TDX.  /me stares intently
> > in the direction of Dave and Boris.
> 
> We've got to find a way to do this that doesn't involve applying 51
> patches to tip in one go. Keep me honest here, but I _suspect_ you've
> never pulled 51 of someone else's patches into your tree at once,
> either. I'm a bit surprised you'd expect tip to do that.

I don't care if it takes multiple rounds, but I've been working on this for nearly
two years, and have heard little more than crickets.  And I put a *lot* of effort
into ordering the patches such that the more urgent stuff is earlier in the series
and can be grabbed in stages.

> That said, there does appear to be some good material here, including
> some no-brainers, like 02/51 and 05/51.
> 
> I'm not sure why it takes ~51 patches to get TDX/SEV guests to ignore a
> potentially bogus host PV clock. Timekeeping also isn't my strong suit.

There are multiple affected clocks in the kernel: sched_clock, wall time, and
the clocksources used for core timekeeping.

Each of those clocks has interactions with PV behavior, multiplied by each supported
hypervisor having different capabilities, behaviors, and bugs.

The crux of the problem is that no one has actively maintained the resulting mess
for the 10+ years that we've been piling PV hacks on top, probably precisely because
trying to properly fix anything requires touching three different types of clocks,
gory TSC quirks, and code for half a dozen hypervisors.

E.g. the whole thing that kicked off my interest in this was a hack to force the
kernel to use SNP's secure TSC for sched_clock[*].  We've collectively been piling
on those types of hacks for *years*, all over the place.  So yeah, disentangling
that in a way that is remotely reviewable and doesn't break existing setups for
one hypervisor or another takes a ton of patches.

[*] https://lore.kernel.org/all/20250106124633.1418972-13-nikunj@amd.com

> So, how about this: As long as somebody who knows their stuff in this
> area, like:
> 
> 	TIMEKEEPING, CLOCKSOURCE CORE, NTP, ALARMTIMER
> 	M:      John Stultz <jstultz@google.com>
> 	M:      Thomas Gleixner <tglx@kernel.org>
> 
> gives a broad thumbs up on this (not a detailed review), we can start
> peeling off the cleanups or other independent, reviewed pieces of this.

I think that's going to fail miserably.  This series is bisection-friendly and so
can be taken in chunks, but in my experience, decomposing this into multiple
independent series is a fool's errand.

E.g. patch 1 came about based on Sashiko feedback to patch 36/38 of v2 (which is
now patch 51).
