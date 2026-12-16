Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797449623;
	b=N0wXPEo5BCRZUWjvzn0Egav0UESdCT8qhvSe1fFBiQJogWf0M9fzbFs6w/2JC7n83/V2
	 pC6T+g8jWBnwUdv408F6AyA84rN1oR2/mz1mocrJnwd+SmBo8fQ2abvgB6DDkcH26TWMz
	 RABXWvt/Ui5Dsu9GfSNSiryUo+Fpq7u3zIRwndn/k4a6mOjQibKIzNFcbVT+AOFmJCa93
	 6oyf9LPVL1OBc2mIgBJnW0a3OWpswSVnbGG8E7sIHpDI2tIvvmwsrWmnkBflZykxUR25D
	 KWTQpfqwav6tiN+6EbXlA3PnzocQCVCkacbgPbOKdU31GxrD08GfkasgR5W9509I05A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797449623;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=WpSiXSE+FUXTaxajZUv7WSGOw5hffxjL5l9COUFXM98=;
	b=WAg0h5A8ycmN/CH5GhBV9SEho652kmOB7t2tiROXDXE7FoTBFuPB5qSyP/NUnSiBPEK3
	 pONcBkpWjrgihni2C8Q0VOQxXHwYhgjTUMyvNtB8+L04mP1RTN871Wsi4jxwjDVDo4RPu
	 Qy9Gey3/NGeL/2OVi7g1PIzBmKTeZqhx24iwJP3YYIhN8ye+BuwkL2Rhpv+wFZTt4be8M
	 VvEMMB2fbA3t6PipIR/WB+cDnBMNQn/herT9XAGTfHRrrMZuziFr7FGuZgQTml3VQSmrU
	 VKKOp9mvhqjgMNA2XgaadW27Ubrzs9qf20hCBooe7B4fgBAXVSOiqDy8nbfGxs936+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HtNz7Mb6;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=p9jEoc5y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 655DB606A329
	for <linux-hyperv@vger.kernel.org>; Wed, 16 Dec 2026 19:33:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 655DB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HtNz7Mb6;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=p9jEoc5y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797449622;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=WpSiXSE+FUXTaxajZUv7WSGOw5hffxjL5l9COUFXM98=;
	b=HtNz7Mb6UxAjTYCPqmZTMC2Cgh/Q0JUzB+HOsyEH8qicEIwFg8/lD7RiCu28FuLqjHzNui
	osQ8jIy6mvhYov2cEEtzEDUzpDL2+Gq5TRBUfhqoWSVuq68qvB7A1sBsFu+4CKkxqpYsnt
	xiVbsEn/tUl/sOL6dqhj92ZfAlByLCM=
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com
 [209.85.214.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-435-2h7EkEDPP1i4xexRnBsJng-1; Wed, 16 Dec 2026 19:33:40 +0000
X-MC-Unique: 2h7EkEDPP1i4xexRnBsJng-1
X-Mimecast-MFC-AGG-ID: 2h7EkEDPP1i4xexRnBsJng_1797449619
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f51aeea895so21834725ad.3
        for <linux-hyperv@vger.kernel.org>; Wed, 16 Dec 2026 11:33:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797449619; cv=none;
        d=google.com; s=arc-20260327;
        b=MbTDecR1uzdHpIzdBUWukqYHYkOt6mikIKjGV3BxK2K72zSaayaen6atZwJD6ekqIe
         /0VtSK1nOhaAuDyzOrC/c08Zux3HwrGIcL+fgOr8jvCMORjylJ823g5LPTvIw/dYIa/z
         zCY4Xg+8/L+Nr8tUokZtJDAdEJKabsCJnwIohkp0Mcq4R0ZwbfW9ekA1x1C4GrINH6mp
         9vDv31GhbeYpRB0OsuXHAILO+ALDZGzit428xHrF+Fp8tvuKiSo+hPOPrmdrKd3Q4N00
         txix3Se83r9bbwZosgVK8vt7tstMHsoB1F+TGeTppXSL8q9hdIayIslyBYON2WNxsiFp
         Ff2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=WpSiXSE+FUXTaxajZUv7WSGOw5hffxjL5l9COUFXM98=;
        fh=YXfok/tSmTqdNwXBdkNEqupbnabGrX87YFSiWVpijOI=;
        b=CZZluntKXL2y9GyVz5IUivwuyuydtD9tBxI47jE+xAhcYHC31TsYoP8W8sslQa4L/o
         mUzznCy4BO3U/5ohcXj0BtC+9Qy5qSzJB8ZKjlBZUV/0+r2/himYJwk4q8n9hdJlYg1I
         AujH4SVsowCbtibIhcc0PAVcVIZwxYgVO3qgMcn7TD7xNd6iI9LzahM/K9F6k4Q+0iQv
         UlCre6Y2/jud3zLag929lOU4b63PJMzEb4FVAnCfWXY6G3mvQ49kly+dAGV6xykIUJIE
         VMYHLYEm5gNRRysRPM8/YKhrDRexXiXcXR1mEnhxMIKzlRZuQnJdgcQCUi2FuWl1SmqK
         qoIw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797449619; x=1798054419; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WpSiXSE+FUXTaxajZUv7WSGOw5hffxjL5l9COUFXM98=;
        b=p9jEoc5y7Eby5teK79Hr68pE6W2GKIhYSlGrSkaGM1a7QOrhH5k19scOeCJVreKfUQ
         cXdmBi4WQfvOm3kkWM7GtUdwTMrZQc3DXxfqCrb882YPKMli3pPOiNVZsSi5JBXKayuU
         O43acjuZ5P43aUYgEnekmIHDz93z9/xm4kebbxujW8gEh4HFJIawPhXL0agmU7O/HEc8
         HL0TvmYN64nZAAa5tTQWJGIvbM8RUD5ucW9jTcjM2aOEmF0WnbQcPwYeXmxv3lt5JcGy
         lKr3hsxUxQ/ZFJIhKBxfcwP+h0+6CVUMycAOaX+QKDi06kj5r9Z81tj3kgcW9S6RY8Ks
         t/sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797449619; x=1798054419;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WpSiXSE+FUXTaxajZUv7WSGOw5hffxjL5l9COUFXM98=;
        b=yRYDciPUNRtgz4QdWvX7CFEGWJ2DpzdpRMXbYUOKS3KKLJt3eGBlfUllguwmNkTCoy
         q4ruAjGSVCi3ejU7sHIwcGoYCWJ0TxoSTHy0u5JUfPF0JqrnFZ3U6LhISOlQWnxK5Omn
         3XXJfujK17lTpcczoeiDsxa8FQmLx+Dj+YBpRsShbZRyGtn58scsPM67abnvwQ/OcLCP
         NsK+1Q1D/nZHQJlxyWaz7UQVpXUrnUZ3cCLan3z4CNBaQ2SF7CcxQoGRD/JNKcT7qBEc
         j3+xJ/X1ic+FuTqgEqdvkIepNQ3qP5EWodv4trRjvsq38Up6m+oSsPZ/li7lph/wu1v+
         1PjQ==
X-Forwarded-Encrypted: i=1; AL+hErHdqgQdoxa3x0mjyED3ih02XCuB0abfBzNqJH/wiod5MHMLIL3LZgOAYEEzHPlRU8oy2WgXV/a3dpz/UMY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFX49zdbu8lqSydD909rJd5dBc56UfmWKGo6yr9yQEEwNn0bE9h
	pTjj9o8R2fS9Ga0ZjzXwriQ/ZjAAvBncHfpeTMUSj4csBYfzkkXzovsyifXlME9yOynR2jaoJKB
	GFf3URvB2aoUByzeF4zTegKctZKBxgqN4p2VrbrGPmYHQWv2T68JOzlaOP1O1po9tz3Xg544Iqh
	zaQhUZ6piqpuWJQ3w0lTIvoZFj7c4F3KC5DJAZ3Qwf
X-Gm-Gg: AZFdTZf23Jr8PpJE9xc305EQV5pc789iiPYwm27Yn1NVj2VgNM0Xn6gPeRWM/2t8gQP
	EQPaRePedy/vDipdwoT/JDZPTnVuTVX/QtY2avyEhCiZjeIZBMWVh+3kzDEfSkik0jEexo0A7Na
	pHFDxSScIiu95Ok2Bwyh7Di5ahtmM9x1MQQDbhKBPBUeISn/5580ZaFpIlMXjUQx7MV3VHYGGqQ
	x+O9pWg3/ulTH4AvJeEyCz3r8PgB90gynWMALNIzS93xwfPbegvpiMfDYCkGGhWMQChGZTxJf3n
	e+AAJKrHJ5tY9dYiBkh1gsmbmGeSr3I=
X-Received: by 2002:a17:90b:5906:b0:3b5:8f72:e47d with SMTP id 98e67ed59e1d1-3b94c9d595dmr2940037a91.48.1797449618593;
        Wed, 16 Dec 2026 11:33:38 -0800 (PST)
X-Received: by 2002:a17:90b:5906:b0:3b5:8f72:e47d with SMTP id
 98e67ed59e1d1-3b94c9d595dmr2940017a91.48.1797449618133; Wed, 16 Dec 2026
 11:33:38 -0800 (PST)
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260806233609.212337-1-seanjc@google.com> <aqLv9GwBNymyHs8q@google.com>
 <c9a6455eb88c24d4271b7a7c86f7a4e90799e40a.camel@infradead.org>
 <auuJjiowddGlysWI@google.com> <852ea35e-5db8-4527-a7c3-4c14b9fbd4da@intel.com>
 <ayLiXZFkDS5UXYvW@seanjc-mac.roam.internal>
In-Reply-To: <ayLiXZFkDS5UXYvW@seanjc-mac.roam.internal>
From: Paolo Bonzini <pbonzini@redhat.com>
Date: Wed, 16 Dec 2026 20:33:25 +0100
X-Gm-Features: Aa3M54r3enGaj_BdVc0u7VVAFLisHxCQ7Qdv6ZfHdGhdRMIowI2VWDZaervqO1w
Message-ID: <CABgObfZR9KYHqsFZZ10OQ-LqkL7v45=mmB-sF8iptkcAvSUZdA@mail.gmail.com>
Subject: Re: [PATCH v6 00/51] x86: Try to wrangle PV clocks vs. TSC
To: Sean Christopherson <seanjc@google.com>
Cc: Dave Hansen <dave.hansen@intel.com>, David Woodhouse <dwmw2@infradead.org>, 
	Kiryl Shutsemau <kas@kernel.org>, Rick Edgecombe <rick.p.edgecombe@intel.com>, 
	"K. Y. Srinivasan" <kys@microsoft.com>, Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
	Dexuan Cui <decui@microsoft.com>, Long Li <longli@microsoft.com>, 
	Ajay Kaher <ajay.kaher@broadcom.com>, Alexey Makhalov <alexey.makhalov@broadcom.com>, 
	Jan Kiszka <jan.kiszka@siemens.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>, Juergen Gross <jgross@suse.com>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	John Stultz <jstultz@google.com>, Vitaly Kuznetsov <vkuznets@redhat.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	Boris Ostrovsky <boris.ostrovsky@oracle.com>, Stephen Boyd <sboyd@kernel.org>, 
	Miroslav Lichvar <mlichvar@redhat.com>, "the arch/x86 maintainers" <x86@kernel.org>, linux-coco@lists.linux.dev, 
	kvm <kvm@vger.kernel.org>, linux-hyperv@vger.kernel.org, 
	"open list:VIRTIO BLOCK AND SCSI DRIVERS" <virtualization@lists.linux.dev>, 
	"Kernel Mailing List, Linux" <linux-kernel@vger.kernel.org>, 
	"open list:X86" <xen-devel@lists.xenproject.org>, Michael Kelley <mhklinux@outlook.com>, 
	Tom Lendacky <thomas.lendacky@amd.com>, Nikunj A Dadhania <nikunj@amd.com>, 
	Thomas Gleixner <tglx@linutronix.de>
Content-Type: text/plain; charset="UTF-8"

Il mer 16 dic 2026, 20:11 Sean Christopherson <seanjc@google.com> ha scritto:
> > We've got to find a way to do this that doesn't involve applying 51
> > patches to tip in one go. Keep me honest here, but I _suspect_ you've
> > never pulled 51 of someone else's patches into your tree at once,
> > either. I'm a bit surprised you'd expect tip to do that.

Well, TDX was more like 150. :)

> I don't care if it takes multiple rounds, but I've been working on this for nearly
> two years, and have heard little more than crickets.  And I put a *lot* of effort
> into ordering the patches such that the more urgent stuff is earlier in the series
> and can be grabbed in stages.

Everything up to "x86/tdx: Force TSC frequency with CPUID-based info
provided by the TDX-Module" (patch 10) perhaps can be split? It's the
SEV/TDX parts so it's a bit different in that it doesn't include many
hypervisor hooks. Most of it is a no brainer.

Then if you want a second split it would be more arbitrary but
probably around patch 36, after all the hypervisor specific stuff is
done.

It is not a perfect split, but it's a start.  However, it would be
better to have a plan to avoid that three parts = three releases.

Paolo

> > That said, there does appear to be some good material here, including
> > some no-brainers, like 02/51 and 05/51.
> >
> > I'm not sure why it takes ~51 patches to get TDX/SEV guests to ignore a
> > potentially bogus host PV clock. Timekeeping also isn't my strong suit.
>
> There are multiple affected clocks in the kernel: sched_clock, wall time, and
> the clocksources used for core timekeeping.
>
> Each of those clocks has interactions with PV behavior, multiplied by each supported
> hypervisor having different capabilities, behaviors, and bugs.
>
> The crux of the problem is that no one has actively maintained the resulting mess
> for the 10+ years that we've been piling PV hacks on top, probably precisely because
> trying to properly fix anything requires touching three different types of clocks,
> gory TSC quirks, and code for half a dozen hypervisors.
>
> E.g. the whole thing that kicked off my interest in this was a hack to force the
> kernel to use SNP's secure TSC for sched_clock[*].  We've collectively been piling
> on those types of hacks for *years*, all over the place.  So yeah, disentangling
> that in a way that is remotely reviewable and doesn't break existing setups for
> one hypervisor or another takes a ton of patches.
>
> [*] https://lore.kernel.org/all/20250106124633.1418972-13-nikunj@amd.com
>
> > So, how about this: As long as somebody who knows their stuff in this
> > area, like:
> >
> >       TIMEKEEPING, CLOCKSOURCE CORE, NTP, ALARMTIMER
> >       M:      John Stultz <jstultz@google.com>
> >       M:      Thomas Gleixner <tglx@kernel.org>
> >
> > gives a broad thumbs up on this (not a detailed review), we can start
> > peeling off the cleanups or other independent, reviewed pieces of this.
>
> I think that's going to fail miserably.  This series is bisection-friendly and so
> can be taken in chunks, but in my experience, decomposing this into multiple
> independent series is a fool's errand.
>
> E.g. patch 1 came about based on Sashiko feedback to patch 36/38 of v2 (which is
> now patch 51).
>
