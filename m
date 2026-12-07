Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796683211;
	b=x2hhXNbshmyFQn/Q7czcZUdlUwXgNzdFZfko2gVj5mI0NZWhsJfLHtHCI24MyTwJthf8
	 k3RYzFeoQFd/nBRXoJ6BJ1e8mOtYT9oucRKqv8wXm17Q0QugE/Z1eVmrWZ5+bJo+rIMSB
	 Faqj2JOq1h0zdLFXmc1tjWQYoDvXm21Cd3yDFU5TVoRZqVnZZzVuKc7ull++NFYnu1s9B
	 bVNPLxwZhNGrB6P7w5zi4x6sRk9SQ62lY8gMaABj/EMCkscE7SqKvAwXPhpLccVOJmSug
	 DxCfnU3RfC0VtMn42Q8mGuoP92jshQL013XgxDC+z5vubsgsRE0IZ9TFdF8+avGzL1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796683211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=YGUsYnI6lbqCnN81y4GEmgME+9IRoXneYIHSkMJj0XY=;
	b=YsYZY78tNpYW+8FeaSvALklxDAqGmV1zK9QJXFQPDcFjWeVq7VCNwCaRCdJPbWq4NQfd
	 rnJCNm4ForamCYDtO81RwCdDnaVDTi5mvfVqTUmZdbHDVv+bVKsgXveSMFauPi0HKdWw1
	 2wUg8kXHAQBXqGuctlEKuCWwFG0V/ouhHN/2QHDUEwWhObyrwzEL1ysDSzM4mxna5ZUqE
	 fIGzjiBTrzA1JqE4b9JXg37vygzARs04LWKzMVZzIoNIZknOVKpnzDt1Q8qW1FyfWx7uL
	 2Rdosf9CUT9/uJpQ4aLhIgMOnop1FpNFIvRJCLrkTIJ59+NUjOZizV1UFcUDeXmbEwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="E/YEec3s";
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 169EB606A31D
	for <linux-hyperv@vger.kernel.org>; Mon,  7 Dec 2026 22:40:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 169EB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=E/YEec3s
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b3fd219d07so3847283a91.3
        for <linux-hyperv@vger.kernel.org>; Mon, 07 Dec 2026 14:40:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796683210; x=1797288010; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YGUsYnI6lbqCnN81y4GEmgME+9IRoXneYIHSkMJj0XY=;
        b=E/YEec3szkpjUiNaCrVoxBh7J1eFqi2wHyaXgB8KQIvS+58knbaadortLJ40UAP8w5
         yIV5TqlkfjlkdjG9X4NPI4OjPUv6aU8hverywQkkgpXeaTTfYudPYh93TxFz13Dk5j5N
         HDHZmJhrdJ5BTg2khBNmLAHkpmZf0vIj9ZOoIcwoPKNRtf3HQcKzTlfCK5hyxgu9z4nt
         tKs2/W5ggaJ1GeLb3bipERiBRYll6Y7cGTKiBrTJcUzZ5xt/5X935y18K6GY/2UFWCvB
         +z+5Z84HdLZj+rnyY5/sYndDBJAwk//ROWJM19eKcCqg3pexkSKc0gI5M19erC3TGk8D
         R5+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796683210; x=1797288010;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YGUsYnI6lbqCnN81y4GEmgME+9IRoXneYIHSkMJj0XY=;
        b=0Tku4pDqeUZHfez7/843jmXZ8dKwieLwl2ovvSRTwjyakYWgQb2gNpHRNDocXjywOB
         4vKfwCT4x/snTpmy5hCDCJyo3jGpC+mw+lxyNUEthnD25nJp5n4mTIupxCk71lkNLa9I
         yKsohgPgqQHVgS395QQBIzt2zeOHhJwOddN9l2VyyfyOt1xOZ0n94W7uLeVkn4eoEGcJ
         NfTJeArF6XFq5SKnzGyJLnG2uQ1owIEY9OsluYf+edF0f75B1/pxxtjcoYz5d0jLVSSJ
         hzzLNQ6hScNB/T+HwqN/S09udhHuJ9adBbTi+w6G881QWAWVFuSRVBtHjAJI9cAOyOcw
         LpvA==
X-Forwarded-Encrypted: i=1; AL+hErFGW2nQTRxsgtHrjpFu+dbG6bwj/agK9ENQTXfT3iwT/W5fzpaHHl79ln5EOb73Ea32+Vw4KwQbWpywdvo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcTD+1m5Ycac0ElsfI4FkqINPhvXR7bhnnedBrJ1PSlbvbPGE3
	zXjoO03DvtY5q/CF5pAaZbU2MV8rMWlVe+nTjZb9KKjN68jIoRUUBw5lHoelRb3JxkNHeZ+c2si
	abJyNaA==
X-Received: from pllq24.prod.google.com ([2002:a17:902:7898:b0:2ee:2d4e:e83b])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:f688:b0:2ef:e5a3:e5c2
 with SMTP id d9443c01a7336-2f1b9d1b135mr116257135ad.0.1796683210367; Mon, 07
 Dec 2026 14:40:10 -0800 (PST)
Date: Mon, 7 Dec 2026 14:40:09 -0800
In-Reply-To: <20261113181053.81779-1-dwmw2@infradead.org>
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <sashiko-outbox-209724@kernel.org> <20261113181053.81779-1-dwmw2@infradead.org>
Message-ID: <axc1ydWTcYwCSDKn@seanjc-mac.roam.internal>
Subject: Re: [PATCH] KVM: selftests: Make the x86 SSE register helpers volatile
From: Sean Christopherson <seanjc@google.com>
To: David Woodhouse <dwmw2@infradead.org>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-hyperv@vger.kernel.org, 
	Paolo Bonzini <pbonzini@redhat.com>, Vitaly Kuznetsov <vkuznets@redhat.com>, 
	Sashiko <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="us-ascii"

On Fri, Nov 13, 2026, David Woodhouse wrote:
> From: David Woodhouse <dwmw@amazon.co.uk>
> 
> read_sse_reg() and write_sse_reg() were borrowed from KVM's
> _kvm_read_sse_reg() and _kvm_write_sse_reg(). The kernel is built
> without SSE, so the compiler never uses the XMM registers itself and a
> plain asm() is enough there. Selftest guest code is built with SSE, and
> there the asm statements have to tell the compiler what they do.
> 
> read_sse_reg() has an output and is not volatile, so the compiler may
> treat it as a pure computation and move it, for example ahead of the
> hypercall whose XMM output it is meant to read. write_sse_reg() has no
> outputs and is therefore implicitly volatile, but it doesn't declare the
> register it overwrites, so a value the compiler was keeping there does
> not survive.
> 
> Mark both volatile, and declare the register each write_sse_reg() case
> writes as clobbered. A read_sse_reg() after __hyperv_hypercall() now
> stays after it.
> 
> That still leaves the compiler free to use an XMM register for its own
> code between a write_sse_reg() and the asm which consumes it.
> hyperv_write_xmm_input() in the hyperv_ipi and hyperv_tlb_flush tests
> relies on that not happening; GCC 11.5 at -O2 emits nothing there.
> Closing that window entirely would mean passing the XMM values as
> operands of the hypercall asm itself.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/all/sashiko-outbox-209724@kernel.org/
> Signed-off-by: David Woodhouse <dwmw@amazon.co.uk>
> ---

Applied to kvm-x86 selftests.  In the future, please don't post "new"
patches/series In-Reply-To, it confuses the heck out of b4.

[1/1] KVM: selftests: Make the x86 SSE register helpers volatile
      https://github.com/kvm-x86/linux/commit/245825009940
