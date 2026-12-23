Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798043822;
	b=Fiy3jetRnk+sqj5x7+lsmqwf1m8XOgItln++4xxjkxySsw+OaQ7plHqNF4ii0kFLK7gm
	 XE90zKtQQAuU7cV74tsHkDuvStG8cRAfTYFN79gilI+833Fg8ccYEZSn4hJ+fRO+pxRgp
	 m5s5GlWVfevLMcqqLApJK75Kx3LKOoibn3Nx2h5vymNe9F5Y/O6CiN2zfFQVICA5e7U9q
	 kELr1EOg3iv3ij4/3F06szIVZLqm/KSyV4Bg1cAo4EfqjtqEsG4t9CfouGWV3NEhm3yX0
	 Zowc4pZAKshWjCXcRlxWBX8i25QXtUwTc6oNDSlhxUYcTzpTzzgYmNS5nuSORE1YWjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798043822;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=eHNYJ39rrMt+9Fi/E4aNylXMWmB1l8z9g31GXBUI/Lo=;
	b=IOW32/shFSMQ7Vp306LFPLLmtsjMbAkAXK/4VZsnYEDPZ3Rnj2zz7u0+H4VQtcSh3plm
	 R1KyE24K1ZUQuRkr5kqVdeJKCzMxqgTJRbizrSVxmknNI4tAyQi9ItL5ftr7J7TDaqQV6
	 HG2c4WP5/t01vGIjMIuXjb0Z7IafoQYDpa2v3BVnnCmbMvETJL180ZsUUQ3bPVkqTk+rE
	 8fJ3hsf5NtHQE8n7TBp1Uo7N3+dqpAPpPMCICCGbNHno2vWco9INeWHG1zqDuUmzqoHlc
	 CcfxudLrSUs9vgsl4gyPzybbxvhSstN/8utnV3kxD3TVeT3xjymCjWkJ6WrPuehht8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FwcdgKPw;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C06E4606A31F;
	Wed, 23 Dec 2026 16:36:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C06E4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FwcdgKPw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798043817; x=1829579817;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=eHNYJ39rrMt+9Fi/E4aNylXMWmB1l8z9g31GXBUI/Lo=;
  b=FwcdgKPwCWQ22RINS5AONS4TPX9Fk4heNCXUMFNZyWOpQ5TQXU6gEMv0
   vqTWUmusDU9k6iMDTv5YPv9Dw+/k0dmJejowpMW+uw7MX+gHnUB/ThAEw
   TG3gDV1mtMLoeRdM+F/2hHMipGuH236kL4dvvLXf5DvKk6Q6cF3GJ7D+n
   Xe9SLrg8Fs/fbsilzV8Efd0uHL3BWZQPiWs8vC7DIV2xED7pRsXC0LTq3
   Xm2MXhR5aq9PQf/wm1sgh8QgOZYmtdr5FAMjHXmnx4s9neyjqjRuEowlX
   R3oNlr9d5MJTjlUVV5RXcrCqGLZa9Co89fIN03OYA5hpe9gvdpSOoiHl+
   Q==;
X-CSE-ConnectionGUID: XocMR7HbS0yPJrUZMsCqjw==
X-CSE-MsgGUID: LZ405u31SIGXZu9yZoWSGw==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7301077"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7301077"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 08:36:57 -0800
X-CSE-ConnectionGUID: xgOcX43XQHGL6oK5vfW9Mg==
X-CSE-MsgGUID: ZAduDR9zTUexOz8e3n0l2Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="19062248"
Received: from xiaoyaol-hp-g830.ccr.corp.intel.com (HELO [10.124.240.8]) ([10.124.240.8])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 08:36:48 -0800
Message-ID: <4d8b5eb9-bb56-4e5d-925b-5b21b1a997c3@intel.com>
Date: Thu, 24 Dec 2026 00:36:45 +0800
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 10/51] x86/tdx: Force TSC frequency with CPUID-based
 info provided by the TDX-Module
To: Sean Christopherson <seanjc@google.com>, Kiryl Shutsemau
 <kas@kernel.org>, Rick Edgecombe <rick.p.edgecombe@intel.com>,
 Paolo Bonzini <pbonzini@redhat.com>, "K. Y. Srinivasan" <kys@microsoft.com>,
 Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>,
 Dexuan Cui <decui@microsoft.com>, Long Li <longli@microsoft.com>,
 Ajay Kaher <ajay.kaher@broadcom.com>,
 Alexey Makhalov <alexey.makhalov@broadcom.com>,
 Jan Kiszka <jan.kiszka@siemens.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, Andy Lutomirski
 <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Juergen Gross <jgross@suse.com>, Daniel Lezcano <daniel.lezcano@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, John Stultz <jstultz@google.com>
Cc: Vitaly Kuznetsov <vkuznets@redhat.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>,
 Boris Ostrovsky <boris.ostrovsky@oracle.com>, Stephen Boyd
 <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>, x86@kernel.org,
 linux-coco@lists.linux.dev, kvm@vger.kernel.org,
 linux-hyperv@vger.kernel.org, virtualization@lists.linux.dev,
 linux-kernel@vger.kernel.org, xen-devel@lists.xenproject.org,
 Michael Kelley <mhklinux@outlook.com>, Tom Lendacky
 <thomas.lendacky@amd.com>, Nikunj A Dadhania <nikunj@amd.com>,
 David Woodhouse <dwmw@amazon.co.uk>, David Woodhouse <dwmw2@infradead.org>,
 Thomas Gleixner <tglx@linutronix.de>
References: <20260806233609.212337-1-seanjc@google.com>
 <20260806233609.212337-11-seanjc@google.com>
Content-Language: en-US
From: Xiaoyao Li <xiaoyao.li@intel.com>
In-Reply-To: <20260806233609.212337-11-seanjc@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 8/7/2026 7:35 AM, Sean Christopherson wrote:
> When running as a TDX guest, explicitly set the TSC frequency to a known
> value, using CPUID-based information, instead of potentially relying on a
> hypervisor-controlled PV routine. 

I wasn't getting it until I realize that x86_platform.calibrate_tsc can be
overridden by various hypervisor's calibrate callbacks. Call this out clearly
can be helpful.

Another thinking is how about making the CPUID-based TSC information a general
higher priority. It's architecturally defined for Intel CPUs at least, which
covers TDX as well. But the WARN_ON_ONCE() is still needed for TDX.

Out of curiosity, before or after this series, KVM's get_tsc_khz() callback
takes precedence over native_calibrate_tsc() when kvmclock is configured. It
makes virtualizing CPUID.0x15 uesless in this case. Is this the reason why CPUID
0x15 is not supported by QEMU? (I don't know if any other hypervisor supports
CPUID 0x15)
