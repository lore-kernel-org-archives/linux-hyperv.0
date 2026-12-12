Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.250.60.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071167;
	b=ys7mLWcaHoXdlTiQMxGaFrsLKnFLnFJpGJen+or8biHJD3ynly+krYp3WnW1/7wTspeM
	 3wkGeqfCJiWW7skr42i5MYp5PP4q11MXd1tP/048cOL7C7xmNLCNNFvZHU+1lUbc0c/if
	 ZOuAsmN8nUnMTz68WU6AKPNYNa2MWXGUyRJfI+5I0K2MQhUseXf9ihvX4yidDQp+gN0G6
	 cjNSdhT7BpvmmJFXCBIBovyEk+zKJ/FbPGMBLFcJM7qduUjxfTYdUniCK93O2tLJmDLqk
	 ScZinwgf8y0ms42LlN3Re5XQhdyb+pnwzduTl4G3TEfjB54j9A1gr9rB1PVSYLorByg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071167;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:Received:
	 From:To:Cc:Subject:MIME-Version:X-Mailer:Date:Message-Id:
	 Content-Transfer-Encoding:Content-Type;
	bh=Yi+d0Uta2LiiPBMX2Uict9OfLwDDHLpN2sg/tb/SI74=;
	b=gNkq5jgFh1Lpit3Ol/0UDw5jx+6ZcQYQi77dy/eWTWamF2L3TpyF3IRMVTnNh9sIRcmn
	 lr/jWwd4sDL1zI+qZUjRu/v541FuQK0oGyYhfxhVicw3ejeAyDZZY2BJgKSuMeb7lrWvN
	 5VQZeJxg6206ptXC7X0Ud60oAtse+wxkCzTJCGfyyRATzkp/1HTDUdMkm2I4j8i1H6P0I
	 5IGE9ZZAQXvQrQinX7zpMMjMBv76uD116H89m0ZZzHWUXEl+NW66aPjdTp9xGRMjAl8ED
	 NWaFB1MMvrdT5W7Ttl9k+k+pMdLmi8pae1LDBeKpf0I9i09XnJCq23yA/XVldmxFFFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex.ru;
	spf=pass smtp.mailfrom=yandex.ru;
	dkim=pass header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=b1BmFCfL;
	arc=none smtp.remote-ip=51.250.60.162
Received: from forward102d.mail.yandex.net (forward102d.mail.yandex.net [51.250.60.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 041B2606A31A
	for <linux-hyperv@vger.kernel.org>; Sat, 12 Dec 2026 10:26:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 041B2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=b1BmFCfL
Received: from mail-nwsmtp-mxback-production-main-52 (mail-nwsmtp-mxback-production-main-52.yp-c.yandex.net)
	by forward102d.mail.yandex.net (postfix) with ESMTPS id CBB6FC0075;
	Sat, 12 Dec 2026 13:25:55 +0300 (MSK)
Received: from mail.yandex.ru
	by mail-nwsmtp-mxback-production-main-52 with HTTPS id fPSGI9CVfOs0-rkt6lo5f;
	Sat, 12 Dec 2026 13:25:55 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
	t=1797071155; bh=Yi+d0Uta2LiiPBMX2Uict9OfLwDDHLpN2sg/tb/SI74=;
	h=Message-Id:Date:Subject:To:From:Cc;
	b=b1BmFCfLEICIMsTsJHAmF6qrDZYpd1owdQHXX93LeWYdjYnChjs6UetTfgWYv6LBH
	 hMjK3uYTz3ZvWXsndZc12rGnlz4U/E7LxIaiYBJT0D1E+GbghqobL0JVaqhEpiceEB
	 w4wRS42cfJxAijMfgdp7WCqpiGTIgclepJnSXefA=
Authentication-Results: mail-nwsmtp-mxback-production-main-52; dkim=pass header.i=@yandex.ru
Received: by mail-sendbernar-production-main-71 with HTTPS id 49ab77b3944e814d795823398e17be03;
	Sat, 12 Dec 2026 13:25:54 +0300
From: =?utf-8?B?0J7Qu9C10LMg0KbQstC10YLQutC+0LI=?= <oleg-tsv@yandex.ru>
To: linux-hyperv@vger.kernel.org
Cc: haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com
Subject: Hyper-V on AMD Zen 5: AUTOIBRS and SRSO capabilities missing from CPUID
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: Yamail
Date: Sat, 12 Dec 2026 13:25:54 +0300
Message-Id: <390131797070971@mail.yandex.ru>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain

Hi,

I'm trying to understand how Hyper-V exposes AMD speculation
mitigation capabilities to Linux guests on Zen 5.

On a Ryzen 9 9900X, Linux running under Hyper-V selects retpolines
for Spectre v2 and reports missing microcode for SRSO. Several
relevant CPUID feature bits are clear in both the Linux guest
and the Windows root partition.

I initially encountered this in WSL2 and have since reproduced
it in a separate Hyper-V VM with a stock Arch Linux kernel.

My current configuration is:

    CPU:         AMD Ryzen 9 9900X (Zen 5, family 1Ah, model 44h)
    Windows:     11, build 26300.10251
    Hyper-V:     10.0.26100.10248
    WSL:         3.1.0.0
    WSL kernel:  6.18.64.2-microsoft-standard-WSL2
    Guest:       Arch Linux, x86_64

Reading CPUID leaf 0x80000021, subleaf 0, gives:

                            EAX       EBX       ECX       EDX
    Windows root partition  00000021  00000000  00000000  00000000
    WSL2 guest              00000020  00000000  00000000  00000000
    Standalone HCS VM       00000020  00000000  00000000  00000000

The maximum extended CPUID leaf is 0x80000027 in the root
partition and 0x80000021 in both guests.

In particular, the following bits of CPUID.80000021H:EAX are
clear in all three environments:

    Bit  8    AUTOIBRS
    Bit 28    IBPB_BRTYPE
    Bit 29    SRSO_NO
    Bit 30    SRSO_USER_KERNEL_NO

VERW_CLEAR (bit 5) is available in all three.

All 24 WSL2 vCPUs return identical results. The Windows values
were obtained using System.Runtime.Intrinsics.X86.X86Base.CpuId
with Hyper-V active.

To rule out WSL-specific kernel changes and userspace, I created
a separate VM directly through the Windows Host Compute Service
(HCS) API, using LinuxKernelDirect with two vCPUs, 1 GiB of RAM
and a minimal initramfs.

I tested two different kernels in this configuration:

    6.18.67-1-lts (stock Arch Linux kernel)
    6.18.64.2-microsoft-standard-WSL2

Both were booted with default speculation mitigation settings.
Both returned identical CPUID values on all vCPUs and reported
the following:

    Spectre V2 : Mitigation: Retpolines
    Speculative Return Stack Overflow: IBPB-extending microcode not applied!

The corresponding entries in /sys/devices/system/cpu/vulnerabilities/
were:

    spectre_v2:
    Mitigation: Retpolines; IBPB: conditional; IBRS_FW;
    STIBP: always-on; RSB filling; PBRSB-eIBRS: Not affected;
    BHI: Not affected

    spec_rstack_overflow:
    Vulnerable: Safe RET, no microcode

For completeness, my regular WSL2 environment currently boots
with spec_rstack_overflow=off and reports "Vulnerable: No
microcode" instead. This override was not used in either of
the standalone VM tests.

I also observed the same CPUID values with WSL 3.0.5 and Linux
6.18.58.1. The Hyper-V host build and guest kernel command line
were unchanged across the WSL upgrade.

Here is a minimal reproducer for the guest:

    #include <stdio.h>
    #include <cpuid.h>

    int main(void)
    {
        unsigned int a, b, c, d;

        __cpuid(0x80000000, a, b, c, d);
        printf("Max extended leaf: 0x%08x\n", a);

        __cpuid_count(0x80000021, 0, a, b, c, d);
        printf("EAX=%08x EBX=%08x ECX=%08x EDX=%08x\n",
               a, b, c, d);

        return 0;
    }

My concern is that the guest may be applying more expensive
mitigations than necessary because it cannot discover the
underlying processor's capabilities.

I have a few questions:

1. Is this the expected CPUID exposure on Zen 5 under Hyper-V?
   In particular, is there a reason AUTOIBRS is unavailable
   even in the Windows root partition?

2. Does Hyper-V provide an alternative mechanism for Linux
   guests to discover the applicable SRSO mitigation
   capabilities?

3. Is there a technical limitation preventing Hyper-V from
   exposing these features to guests, or is support planned
   for a future release?

4. Would a conventional VM managed through VMMS be expected
   to see the same CPUID feature set as an HCS-created VM?

Another user has reported similar behavior on a Ryzen 7 7735HS
and measured approximately 17% higher throughput in
"perf bench sched pipe" with spec_rstack_overflow=off.
Those measurements were taken on their system, not mine.

The original WSL issue, including the additional measurements
and earlier observations, is available here:

https://github.com/microsoft/WSL/issues/41827

If this is primarily a host-side issue, I would also appreciate
any guidance on how to bring it to the attention of the
appropriate Hyper-V engineering team.

I'd be happy to collect additional data or test proposed
changes on this hardware.

Thanks,
Oleg Tsvetkov
