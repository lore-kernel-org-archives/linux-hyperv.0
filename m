Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798607974;
	b=ppA5d2Wmd30ElvdkAMbiN0v/5yya6roxTnAW0i3lH0CoeltJlUomxT4can7Oc/IIY4wL
	 lBXsXqIAIdGYx1K1zh6nM27+4MRpluCD2BwH+BqvM+dom3r7/3eAjGbx+Wnc//yltOq0a
	 yOSv3YwDE0SYopYWr9lfp3KILzvmUtw71IhVAqHOg22IEmTQqa/msRDEBlPpj4OlxLoE0
	 wpAhP7nrHpusxO7rq3IhBgdEhr0pVy+oKLDkIuTiCFCBM1R7inaUNuyDPLE76WXQnh5L7
	 iOgEqahuAdx7uwzjuJJxgmHOipTKzDst4qb4N0lqi74y6KoqUBWcQ1Y1F8n+wty7XQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798607974;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=u646YxC55qlcvfsiiC+mzuL4XZmj1GnDtkRvaFXsT1U=;
	b=Js5YOE223jA3Tv0pwAKM/68xLKE6uahvQ1tm8FKdjHkwh3LND0CcsSzutGQjDNwLpdR5
	 YT++w/an6eA1ZidWdGLVvrBFfVlLfnGuvJCK39qd13Dlhh3WamnlpALLQI6IGaZo6qYvm
	 3ZhOFk9PgVi0eotGgqJu54c5uCMOM/CZSGeZfOSHdgLueNqfhrCFNKpai+oVc3lHHxMd4
	 M6W3yb6MwJQrlXp6aq5xY0oNXY6fS6hroJHZIDbP8BfM9MSWH44+3R5jTiiKX4Fuafg/Z
	 g5aAX/JO3IoQzvbQDSPTHd5sgb3+XccHB5h+RlWVqZUFYMmrr1zx6W9HB41M6uTY95g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=Qy1DXMHz;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 732A7606A31F;
	Wed, 30 Dec 2026 05:19:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 732A7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=Qy1DXMHz
Received: from [10.7.70.20] (unknown [52.172.102.253])
	by linux.microsoft.com (Postfix) with ESMTPSA id 8594E20B7167;
	Tue, 29 Dec 2026 21:19:23 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 8594E20B7167
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1798607968;
	bh=u646YxC55qlcvfsiiC+mzuL4XZmj1GnDtkRvaFXsT1U=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Qy1DXMHzrTsku6k84mcKImIA7u8zk4koL5rglideChEakIcsEIdwx2NhUAIJHGBil
	 b89noofFy8e4R0J7TMUlWN96Nez1bo/H+bBekARSkSdGjAGHO2jItm48WPebG096kv
	 gnIVD3jrL8O45In+IW0Xm9arvM7DL1fzZmPDNxBk=
Message-ID: <0fd7ecf3-c8e9-4147-b9ff-7abd5d59bb56@linux.microsoft.com>
Date: Wed, 30 Dec 2026 10:49:23 +0530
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
Subject: Re: [PATCH v3 0/5] x86/hyperv: Account for lazy mm_cpumask
 maintenance
To: Michael Kelley <mhklinux@outlook.com>,
 "haiyangz@microsoft.com" <haiyangz@microsoft.com>,
 "wei.liu@kernel.org" <wei.liu@kernel.org>,
 "decui@microsoft.com" <decui@microsoft.com>,
 "tglx@kernel.org" <tglx@kernel.org>, "mingo@redhat.com" <mingo@redhat.com>,
 "bp@alien8.de" <bp@alien8.de>,
 "dave.hansen@linux.intel.com" <dave.hansen@linux.intel.com>,
 "x86@kernel.org" <x86@kernel.org>, "luto@kernel.org" <luto@kernel.org>,
 "peterz@infradead.org" <peterz@infradead.org>
Cc: "dave.hansen@intel.com" <dave.hansen@intel.com>,
 "hpa@zytor.com" <hpa@zytor.com>, "riel@surriel.com" <riel@surriel.com>,
 "schandna@linux.microsoft.com" <schandna@linux.microsoft.com>,
 "qq570070308@gmail.com" <qq570070308@gmail.com>,
 "houwenlong.hwl@antgroup.com" <houwenlong.hwl@antgroup.com>,
 "zhouchuyi@bytedance.com" <zhouchuyi@bytedance.com>,
 "jgross@suse.com" <jgross@suse.com>,
 "linux-hyperv@vger.kernel.org" <linux-hyperv@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 zheyushen@microsoft.com
References: <20261201043642.1054258-1-namjain@linux.microsoft.com>
 <MN2PR02MB68635EF5967949A3D3F4D425D4482@MN2PR02MB6863.namprd02.prod.outlook.com>
 <b16092e9-126f-46cf-aa00-0fad988b3318@linux.microsoft.com>
 <MN2PR02MB6863DBF888E44A6BBD2638CCD4572@MN2PR02MB6863.namprd02.prod.outlook.com>
Content-Language: en-US
From: Naman Jain <namjain@linux.microsoft.com>
In-Reply-To: <MN2PR02MB6863DBF888E44A6BBD2638CCD4572@MN2PR02MB6863.namprd02.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/7/2026 8:31 PM, Michael Kelley wrote:
> From: Naman Jain <namjain@linux.microsoft.com> Sent: Monday, December 7, 2026 2:23 AM
>>
>> On 12/7/2026 4:49 AM, Michael Kelley wrote:
>>>
>>> An alternate approach to solving the problem would be to go ahead
>>> and clear the CPU in mm_cpumask in switch_mm_irqs_off()
>>> when a PV flush_tlb_multi function is set. In other words, put
>>> the behavior back like it was before commit 209954cbc7d0 with
>>> the assumption that for the PV flush case, the contention on
>>> mm_cpumask is the lesser evil. Is it possible to get comparative
>>> results on the reporter's 96-vCPU VM for this case to see if what
>>> I'm suggesting is valid?
>>>
>>> Note that Xen also has a PV flush_tlb_multi function that calls
>>> the Xen hypervisor and doesn't do flush_tlb_func(). So Xen
>>> guests would presumably have the same perf issue. My
>>> suggestion would solve the problem for Xen as well.
>>>
>>
>> I tried this. Is the diff below what you had in mind?
>>
>> Hyper-V and Xen set a flag when they install their PV flush, and
>> switch_mm_irqs_off() then clears the CPU from the previous mm. KVM is
>> intentionally left out because this problem does not seem to be present
>> there. Bare metal also keeps the lazy behaviour.
> 
> Agreed. KVM's PV flush_tlb_multi eventually goes through
> native_flush_tlb_multi() so it should be OK as is.
> 
>>
>> My local Azure VM testing results looks good, but I'll try to get more
>> testing if this is what you are suggesting.
> 
> Yes, this is exactly what I am suggesting. What you've implemented
> below looks correct to me, but I don't have expertise in this code,
> so definitely need the mm people to weigh in on the idea and your
> proposed implementation.
> 
> Michael
> 

Thanks, Michael. We now have results for the eager clearing approach.
It fixes the TLB flush regression, but on a large VM it brings back the
context switch cost that commit 209954cbc7d0 removed. Based on that, I
plan to keep the approach from this series with a different patch 5.
Details are below.

Zheyu Shen (Cc'ed) ran the large VM tests. We compared three kernels:

   base   - linux-next, no changes
   eager  - the diff from my previous reply: clear the CPU from
            mm_cpumask() of the previous mm in switch_mm_irqs_off()
            when the PV flush does not run flush_tlb_func()
   v4     - patches 1-4 of this series, plus a new patch 5 that
            flushes only the local CPU when no remote CPU needs the
            flush, instead of forcing a mask trim (described below)

Tests used (**lower is better** unless noted):

   reproducer  - a single-threaded process runs on every CPU, returns
                 to one CPU and loops on mprotect(). Each iteration
                 needs a TLB flush, so stale mm_cpumask() bits show up
                 directly. Unit: us per iteration.
   ctx switch  - two processes ping-pong while the mm is used across
                 all CPUs. This measures the cost of updating
                 mm_cpumask() in switch_mm_irqs_off(). Unit: million
                 switches per second, higher is better.
   hackbench   - the benchmark used in commit 209954cbc7d0. Unit:
                 seconds.
   fork        - a synthetic test that recreates worker processes,
                 like PyTorch DataLoader workers in the original
                 SuperBench case. Unit: ms.

1) 32-vCPU VM (Standard_D32ds_v5)

   Test                      base      v3   eager
   ----------------------  ------  ------  -------
   reproducer (us)           20.7     1.9  2.0-2.5

hackbench with eager was within 1% of base. At this size, eager looked
like a good option.

2) 368-vCPU VM, 4 sockets (Standard_HB368rs_v5, next-20261207)

Medians of 3 runs. Percentages are relative to base.

   Test                      base          v4          eager
   ----------------------  ------  ------------  ------------
   reproducer (us)          322.6    13.7 (-96%)    2.2 (-99%)
   reproducer, after
     1 s trim (us)              -     3.7           4.3
   ctx switch (M/s)         30.67   34.07 (+11%)  12.51 (-59%)
   hackbench -P (s)         1.645   1.545  (-6%)  1.642  (0%)
   hackbench -T (s)         2.223   1.672 (-25%)  2.246  (+1%)
   fork (ms)               321.66    6.44 (-98%)   4.41 (-99%)

The eager context switch loss grows with the number of CPUs used:

   CPUs used                 23     92    184    368
   ----------------------  ----  -----  -----  -----
   eager vs. base           -9%   -33%   -55%   -59%

p99 context switch latency with eager was up to 2.1x worse. A separate
workload running at the same time on the same VM lost 57% of its
throughput with eager. The small loss at low CPU counts explains why
the 32-vCPU tests did not show any cost.

In short, eager wins the tests that mostly measure TLB flush cost (the
reproducer and fork). v4 wins the tests that include context switches,
and by a large margin as the CPU count grows.

So eager has the fastest TLB flushes, but it writes mm_cpumask() on
every context switch. With hundreds of CPUs, they all write to the
same cache line of the mask. This is the contention that commit
209954cbc7d0 removed, and on this VM it costs much more than the stale
bits do. Context switches are also far more frequent than TLB flushes,
so most of those writes are undone by the next switch. I don't think
it is the lesser evil for PV guests.


Proposal for v4:

Keep patches 1-4 as they are and change patch 5.

In v3, patch 5 forces a mask trim when no remote CPU needs the flush.
As Sashiko pointed out, lazy CPUs keep their bits, so later flushes
can hit the same case and send the trim IPIs again. On the 368-vCPU VM
this caused a large number of extra IPIs in hackbench -P.

The new patch 5, flushes only the local CPU in that case and leaves the 
stale bits to the existing once-per-second trim, as on bare metal and
KVM. It sends no extra IPIs. The cost is that, for up to a second after
a process has run on many CPUs, each flush still checks every CPU in the
stale mask. That is the 13.7 us above, still about 24x faster than base.

This leaves Xen unchanged. Eager clearing would have fixed Xen too, but
I'd rather not take the context switch cost for that. If Xen needs a
fix, it could probably use the same filtering in its PV flush.

Unless there are objections, I'll send v4 along these lines.

Thanks,
Naman
