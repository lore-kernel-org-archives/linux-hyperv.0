Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797450058;
	b=3bc6Rui6ms6/OVDmGVUyILNP5ZlEhomziRmZuqs5v3hp0XU8l0SHk9IXqftZ4+OSwfl3
	 jl/EFVY3KYj3InSlSLus0CNpLBEFL3ubV/vt2TbRrfeY5Dskt6JR45EBRzre3CK/z/vLv
	 gIybfwOdPQHLsYtoy+1h5pRy5I96zZsiZrErqrSJ9aAXt2XVemHVHq6tS2AiP5VbGuxA9
	 8eVLpURxlv/NHzJUQCfxQWrfhaAMr9a36VN4QPBhupwVFcTamHJlgozwbgvlym/CLxww6
	 Oiib2emIj2AF5aT+/DeW6TUPMQwny81ohg/gF8SrZJGsPQhml5rvq3HM/BbBRP+BVBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797450058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=52yEoDKLkpnhJZSLE1lELy93M5f9TqQop9gAEQJCduc=;
	b=3GqBYLdva0Bmuoh6WR4ciIx+FS5zpSOCYkrhsa5EpDPk2S8m5jVI0iXuW4vgDigV19Zv
	 mcNwRYqaqUpCO8jLAR1zGipjmSLSi0JMsNULs98oklK6z6Lgdb58mVLEFFGcKphAKl4KW
	 K0vJIesmYChEc0oVJwrKSQ2v4qwQi8/GRU7wGPIXEMLqk/nXmOhG/Uz0EodrHfLKnYQSH
	 NpI7NYUe+w/oSioGMWExZM1DljIKQKnkUJCjVKnt95nH1QgspRJTyBDz1WkemKzTTvtFL
	 d7cs0CifLDtIN+uRPcwzrmgHpJ45I1zsyxcmhg8V/jpLRvwox//PZM/qk0vSWubevgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nXX+nyjw;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67ED2606A322
	for <linux-hyperv@vger.kernel.org>; Wed, 16 Dec 2026 19:40:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67ED2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nXX+nyjw
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f05c68629cso24245965ad.1
        for <linux-hyperv@vger.kernel.org>; Wed, 16 Dec 2026 11:40:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797450056; x=1798054856; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=52yEoDKLkpnhJZSLE1lELy93M5f9TqQop9gAEQJCduc=;
        b=nXX+nyjw9poOzwEiBlTDc4lU+/W/dN5h9v267FvtEk9Iut4bKNbCA2duVGBefolgYs
         zN7+LmzoBsV4GWp23HPVMwXHBDhU19G8++YAeGdsI8Ud9inwbMeimYqOkapn+N66MIM2
         ENr1k0maGafsDrObiky8VmRRDiAB1rNy2CfVcNxk29UmprlQCt+3FYs08y7yRvmzA2GW
         OZPRwaB1TDHnEkB2h+xiHOqh64b20J5VEXrOmyzpELkGu1gHZEvr98XFBk3Wa7u0iNXc
         1EkJCp9sisBElLg5TEBeFpSORcPBV99uvICAHqiJZM1McFBAbCBY2LpSih0666qGMhC7
         wujQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797450056; x=1798054856;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=52yEoDKLkpnhJZSLE1lELy93M5f9TqQop9gAEQJCduc=;
        b=DDD1Vkg/1rFzYI9p24g59DASdSUffBOv0WodRT4JsIaE3MTJo2PfNmIQGrOhCYjrpn
         dZBLrBRG930MZPaDF/wCwF6NQgWoVzyRWkf5yI3um/8jK+X1h5W9UaiAu0+yz/eIjIC7
         oln7dOiWXUvZhgmr/vVSo3NQJJNVhA1OMEmSToa8lOR+0czI8GG8RZEIrLKMMyNHin16
         eDlmqAeY6j76TQhGzlv0uNQD6ZKjmnLtPMUEXzvh5JV8Uteu+DGX0fV1yDSG/UuGhJVw
         qzrgdKsU4mFc+0tIQT9FMknRQMKVtOrAbCUbwnuNN7l9irMPJ7dUFs+b6/KozKgXSe17
         0R7g==
X-Forwarded-Encrypted: i=1; AL+hErHA1fvUZoZBkZK+8LuX9dEB8x1JR6+TxqwoQoREgciiILcbAY3nc1sZTzcOE6pCMjn1OQNAlf9ZpCohQEM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWgn0LBda9PCQcRfwQs9DoJEbPwUiTK1XOaD15gWzXfvqWs17l
	28fbWYJ0VI7Asn/KuU2y/vNOz0EC258lNQh4M2eRhN8IqnDFJPV6rMcsIKA3H8BJb/nT3uERjXd
	bFsQTyA==
X-Received: from plbmp11.prod.google.com ([2002:a17:902:fd0b:b0:2f0:5e19:1ae9])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:e846:b0:2f0:2250:7abd
 with SMTP id d9443c01a7336-2f52121d701mr33277415ad.10.1797450055401; Wed, 16
 Dec 2026 11:40:55 -0800 (PST)
Date: Wed, 16 Dec 2026 11:40:54 -0800
In-Reply-To: <b3dcdaa7-abe4-45d9-a155-6e7d77c4d01e@intel.com>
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
 <ayLiXZFkDS5UXYvW@seanjc-mac.roam.internal> <b3dcdaa7-abe4-45d9-a155-6e7d77c4d01e@intel.com>
Message-ID: <ayLpRveuH2VcVJJj@seanjc-mac.roam.internal>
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
> On 12/16/26 11:11, Sean Christopherson wrote:
> >> So, how about this: As long as somebody who knows their stuff in this
> >> area, like:
> >>
> >> 	TIMEKEEPING, CLOCKSOURCE CORE, NTP, ALARMTIMER
> >> 	M:      John Stultz <jstultz@google.com>
> >> 	M:      Thomas Gleixner <tglx@kernel.org>
> >>
> >> gives a broad thumbs up on this (not a detailed review), we can start
> >> peeling off the cleanups or other independent, reviewed pieces of this.
> > I think that's going to fail miserably.  This series is bisection-friendly and so
> > can be taken in chunks, but in my experience, decomposing this into multiple
> > independent series is a fool's errand.
> 
> What I had in mind was, for example, trying to take the first 10 patches
> of this and applying them so that you have 41 to deal with instead of 51.
> 
> Are you thinking that would be a fool's errand?

No, I think I just misunderstood what you were suggesting.  I was saying that
trying to take this series and split it into 3-5 _independent_ series would be
a fool's errand.
