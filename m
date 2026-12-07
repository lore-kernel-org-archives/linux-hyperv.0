Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638975;
	b=HrKbJMNQuQJYixfkvUVl9o6OCGv8O7U/0g0BMj50lZvF4vMJX7En6e7WmVelpVIF3r0r
	 AfXzl96KYDgjN6P6PLYkSZsqiZihewkX7AA++GXiCIK/v34EdZrg/Oa7PT2lADaJ4wcP5
	 wJieF5QOphKtlqcUSFRRgGRHx8fWHrUYHusWxXvnUaRJWB4INKVL4rTkYXON6zY1Xt/T/
	 Bfmg4TgGPwYglrUhJXyxsiximKkjb4gt8fUBo3k23wn8QPW7RsIu96rcZuivKF2tjj4Fc
	 Irk5NjEWMYG4RL+9rHUfrsBIUpgvBYbYOB/YWeZveJ8pQAalQ1vVFCiAx1cTARLgGLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638975;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=M4Rxd1meYU+aXeJ+bYkhW7f3zuMnotsHLbSW3Yz5bWU=;
	b=afWSAJQ9uLeEidqAEoo/Pj9sto5c//L7KsQTEzXp8ECLI9v9TiplO+o/qwoGt0Dwg6wA
	 b253GYMc3K2G1oj5JewEBu+Drk6tZ3UtMM4YdNhMyDkgh4C0JP195t9kZZu7fh4iPUWbY
	 TMh3S/CxpG9BOunGV/5dl9wwmEUWx70THY+/TxVGp2LtoT9uqaaLadqCIq1bkXH2wSLtk
	 aRXwGqWNhWKkoHtmW9XfRNZaSfoStnAfjZubIitoNhSN6m+XOpOCYBZgmMizcGcqLtMWi
	 gV65t0kV3modunPOhdS33OAKi6Zdq1p7APITnPl9/DjKfhas6Vd129wKRaCXrp/HBMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=apR3yPTu;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E0912606A333;
	Mon,  7 Dec 2026 10:22:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0912606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=apR3yPTu
Received: from [10.95.64.55] (unknown [52.172.102.219])
	by linux.microsoft.com (Postfix) with ESMTPSA id A0A1320B7178;
	Mon,  7 Dec 2026 02:22:46 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com A0A1320B7178
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796638971;
	bh=M4Rxd1meYU+aXeJ+bYkhW7f3zuMnotsHLbSW3Yz5bWU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=apR3yPTuVGoDtT0sC+29xHdDtjBHdoepXXw6L1yBMSBsQ22xx97q9jYcHvtr+dWSj
	 NlL+OEmfA4OLHhpCC/6SeO4lwyGlBuxCRvCME2YMxCXogYrqf97cezdXwq56C60HB1
	 celhReo9oVWS7j0w+wj65o6wD+15NvdT+Xmfnteo=
Message-ID: <b16092e9-126f-46cf-aa00-0fad988b3318@linux.microsoft.com>
Date: Mon, 7 Dec 2026 15:52:45 +0530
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
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <20261201043642.1054258-1-namjain@linux.microsoft.com>
 <MN2PR02MB68635EF5967949A3D3F4D425D4482@MN2PR02MB6863.namprd02.prod.outlook.com>
Content-Language: en-US
From: Naman Jain <namjain@linux.microsoft.com>
In-Reply-To: <MN2PR02MB68635EF5967949A3D3F4D425D4482@MN2PR02MB6863.namprd02.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/7/2026 4:49 AM, Michael Kelley wrote:
> From: Naman Jain <namjain@linux.microsoft.com> Sent: Monday, November 30, 2026 8:37 PM
>>
>> Lazy mm_cpumask maintenance leaves a CPU's bit set after it switches to
>> another address space. Linux removes stale bits by running
>> flush_tlb_func() on the target CPUs. A Hyper-V TLB flush hypercall
>> invalidates translations but does not run this function. Stale bits can
>> therefore remain and cause unnecessary remote invalidations.
>>
>> hyperv_flush_tlb_multi() can also select HV_FLUSH_ALL_PROCESSORS from a
>> mask containing stale bits before reaching its per-CPU lazy-TLB checks.
>>
>> The regression was found in SuperBench's eight-GPU PyTorch LSTM training
>> on Azure MI300X VMs when comparing Linux 6.8 and 7.0. Recreating
>> DataLoader workers each epoch caused host-to-GPU copy stalls and
>> timeouts. Bisection identified commit 209954cbc7d0 ("x86/mm/tlb: Update
>> mm_cpumask lazily") as the cause of the regression.
>>
>> Patches 1-3 prepare for target filtering in patch 4 while patch 5 adds
>> immediate cleanup.
>>
>> Patch 1 falls back to native flushing if VP-set conversion returns zero.
>> This can happen when the maximum VP index is at least 4096. The check is
>> defensive; the issue has not been seen in practice.
>>
>> Patch 2 lets the Hyper-V PV TLB flush functions call should_flush_tlb().
>> Its argument is const because the function only reads the request.
>> A wrapper keeps the void * argument required by on_each_cpu_cond_mask().
>>
>> Patch 3 uses native flushing when mask trimming is requested or a global
>> ASID transition is in progress. This lets flush_tlb_func() run on the
>> target CPUs to clear stale mask bits or switch to the global ASID.
> 
> In current upstream code, the Hyper-V PV "flush multi" path does not
> do any switching to a global ASID. The hypervisor could do the TLB
> flush on behalf of the guest with the local ASID still in place. But the
> handling of local->global ASID transitions in flush_tlb_func() is
> opportunistic for performance reasons, not a correctness issue,
> right? Just wanted to confirm that the current Hyper-V code not
> doing the global ASID transition is OK (i.e., it's not a bug).

Right, it's not a correctness issue. The Hyper-V hypercall still flushes
a CPU that is on its local ASID. But that CPU stays on the local ASID
until its next context switch, so every flush of the mm until then
repeats the extra flush_tlb_multi() from finish_asid_transition().
Running flush_tlb_func() switches it to the global ASID and stops
those extra flushes.

> 
>>
>> Patch 4 uses should_flush_tlb() to decide which CPUs to include in a
>> Hyper-V flush before choosing the hypercall format or the all-processors
>> flag. When freeing page tables, it keeps the full mask to include CPUs
>> in lazy TLB mode. Stale bits can still cause all-processor flushes in
>> that case.
>>
>> Patch 5 requests native cleanup if filtering leaves no remote CPU that
>> needs a flush. Removing stale mm_cpumask() bits lets later flushes take
>> the local-only path when possible. Lazy CPUs are still skipped, so some
>> bits may remain.
> 
> I don't understand what you are getting at with this last sentence.
> 
> I've had a chance to think about whether there's any better approach
> to removing stale mm_cpumask bits, and unfortunately don't have any
> better suggestions. But see below.

should_flush_tlb() returns false for a CPU in lazy TLB mode before it
checks trim_cpumask. So even when patch 5 requests trimming, those CPUs
don't run flush_tlb_func() and their stale bits stay in mm_cpumask().
Later flushes can therefore still take the multi-CPU path.

> 
>>
>> The earlier mask-weight > mm_users experiment on a 32-vCPU Hyper-V VM
>> found that lazy bits could keep the comparison true across 10,000 flush
>> requests. With three remote readers, mm_users was 4 and mask weights
>> were 26-32. Each reader received 10,000 native callbacks; the
>> corresponding run using cleanup only when no remote target remained used
>> hypercalls.
>> A doubled threshold and a rate-limited policy have not been tested.
>>
> 
> Maybe preface the next paragraph as "With this patch set, on a 32-vCPU ...."
> As written, you jump from the previous paragraph about an earlier
> experiment to the results for this patch set without any text to
> indicate the transition.
> 

I will probably remove the above paragraph altogether. This was the
experiment for the approach suggested in previous reviews. I'll also
modify the below paragraph start accordingly to avoid confusion.

>> On a 32-vCPU Hyper-V VM, after a single-threaded process visited all
>> CPUs and returned to one CPU, the reproducer's median time per iteration
>> (two mprotect() calls and a write) dropped from 17.235 us to 1.622 us
>> with the fix. On the reporter's 96-vCPU VM, the application hit the
>> 600-second timeout without the fix and completed in 424 and 436 seconds
>> with it.
> 
> What's the difference in the 424 and 436 seconds results? I'm guessing
> these are two different cases, but it's not clear what those cases are.

They're two runs of the same patched kernel with the same workload, not
two different cases. I'll say that explicitly or simply replace it with
an average value.

> 
> An alternate approach to solving the problem would be to go ahead
> and clear the CPU in mm_cpumask in switch_mm_irqs_off()
> when a PV flush_tlb_multi function is set. In other words, put
> the behavior back like it was before commit 209954cbc7d0 with
> the assumption that for the PV flush case, the contention on
> mm_cpumask is the lesser evil. Is it possible to get comparative
> results on the reporter's 96-vCPU VM for this case to see if what
> I'm suggesting is valid?
> 
> Note that Xen also has a PV flush_tlb_multi function that calls
> the Xen hypervisor and doesn't do flush_tlb_func(). So Xen
> guests would presumably have the same perf issue. My
> suggestion would solve the problem for Xen as well.
> 

I tried this. Is the diff below what you had in mind?

Hyper-V and Xen set a flag when they install their PV flush, and
switch_mm_irqs_off() then clears the CPU from the previous mm. KVM is
intentionally left out because this problem does not seem to be present
there. Bare metal also keeps the lazy behaviour.

My local Azure VM testing results looks good, but I'll try to get more
testing if this is what you are suggesting.

---
  arch/x86/hyperv/mmu.c           |  1 +
  arch/x86/include/asm/tlbflush.h |  3 +++
  arch/x86/mm/tlb.c               | 10 ++++++++++
  arch/x86/xen/mmu_pv.c           |  1 +
  4 files changed, 15 insertions(+)

diff --git a/arch/x86/hyperv/mmu.c b/arch/x86/hyperv/mmu.c
--- a/arch/x86/hyperv/mmu.c
+++ b/arch/x86/hyperv/mmu.c
@@ -243,4 +243,5 @@ void hyperv_setup_mmu_ops(void)

      pr_info("Using hypercall for remote TLB flush\n");
      pv_ops.mmu.flush_tlb_multi = hyperv_flush_tlb_multi;
+	tlb_cpumask_eager_clear = true;
  }
diff --git a/arch/x86/include/asm/tlbflush.h 
b/arch/x86/include/asm/tlbflush.h
--- a/arch/x86/include/asm/tlbflush.h
+++ b/arch/x86/include/asm/tlbflush.h
@@ -264,6 +264,9 @@ void flush_tlb_one_kernel(unsigned long addr);
  void flush_tlb_multi(const struct cpumask *cpumask,
                const struct flush_tlb_info *info);

+/* Set by paravirt flush_tlb_multi() implementations that skip 
flush_tlb_func(). */
+extern bool tlb_cpumask_eager_clear;
+
  static inline bool is_dyn_asid(u16 asid)
  {
      return asid < TLB_NR_DYN_ASIDS;
diff --git a/arch/x86/mm/tlb.c b/arch/x86/mm/tlb.c
--- a/arch/x86/mm/tlb.c
+++ b/arch/x86/mm/tlb.c
@@ -919,6 +919,14 @@ void switch_mm_irqs_off(struct mm_struct *unused, 
struct mm_struct *next,
           */
          this_cpu_write(cpu_tlbstate.loaded_mm, LOADED_MM_SWITCHING);

+		/*
+		 * Paravirt flushes that bypass flush_tlb_func() never clear
+		 * stale bits, so clear this CPU from the previous mm now.
+		 */
+		if (tlb_cpumask_eager_clear && prev != &init_mm &&
+		    !is_notrack_mm(prev))
+			cpumask_clear_cpu(cpu, mm_cpumask(prev));
+
          /*
           * Make sure this CPU is set in mm_cpumask() such that we'll
           * receive invalidation IPIs.
@@ -1329,6 +1337,8 @@ static bool should_trim_cpumask(struct mm_struct *mm)
  DEFINE_PER_CPU_SHARED_ALIGNED(struct tlb_state_shared, 
cpu_tlbstate_shared);
  EXPORT_PER_CPU_SYMBOL(cpu_tlbstate_shared);

+bool tlb_cpumask_eager_clear __ro_after_init;
+
  STATIC_NOPV void native_flush_tlb_multi(const struct cpumask *cpumask,
                       const struct flush_tlb_info *info)
  {
diff --git a/arch/x86/xen/mmu_pv.c b/arch/x86/xen/mmu_pv.c
--- a/arch/x86/xen/mmu_pv.c
+++ b/arch/x86/xen/mmu_pv.c
@@ -2191,6 +2191,7 @@ void __init xen_init_mmu_ops(void)
      pv_ops.mmu.flush_tlb_kernel = xen_flush_tlb;
      pv_ops.mmu.flush_tlb_one_user = xen_flush_tlb_one_user;
      pv_ops.mmu.flush_tlb_multi = xen_flush_tlb_multi;
+	tlb_cpumask_eager_clear = true;
      pv_ops.mmu.pgd_alloc = xen_pgd_alloc;
      pv_ops.mmu.pgd_free = xen_pgd_free;
      pv_ops.mmu.alloc_pte = xen_alloc_pte_init;

>>
>> Changes since v2:
>> https://lore.kernel.org/all/20261117091507.2088642-1-
>> namjain@linux.microsoft.com/
>> * Replace vague descriptions with function names in commit messages and
>>    comments (Dave, Michael).
>> * Describe the VP-set limit as theoretical and remove the confusing
>>    explanation about filtering an all-present mask (Michael).
>> * Use the agreed wording about successfully taking the Hyper-V hypercall
>>    path, and the accepted patch 3 commit message (Michael).
> 
> The commit and code comment wording looks a lot better. I could still
> quibble with some areas as too much about the "what" instead of the
> "why", but it's within acceptable range from my standpoint. The "why"
> emphasis is really for some future reader who wonders "What were
> they thinking in making this change?"
> 
> Michael
> 

Understood. Thanks for the feedback.

Regards,
Naman

>> * Make the cleanup comment conditional and name mm_cpumask() explicitly
>>    in its commit message (Michael).
>> * Clarify that page-table-freeing flushes can still target stale members
>>    (Sahil).
>>
>> Changes since v1:
>> https://lore.kernel.org/all/20261029064234.362385-1-
>> namjain@linux.microsoft.com/
>> * Split the change into five patches with separate explanations (Dave).
>> * Add the workload and regression context (Michael).
>> * Explain ASID handling and filtering exceptions separately (Dave).
>> * Test the mm_users heuristic and keep immediate cleanup separate for
>>    policy review (Dave).
>>
>> Naman Jain (5):
>>    x86/hyperv: Reject unrepresentable TLB flush VP sets
>>    x86/tlb: Make should_flush_tlb() available to Hyper-V
>>    x86/hyperv: Use native flushes for mask trimming and ASID transitions
>>    x86/hyperv: Filter TLB targets before building hypercalls
>>    x86/hyperv: Request mask cleanup when no remote target remains
>>
>>   arch/x86/hyperv/mmu.c           | 71 +++++++++++++++++++++++----------
>>   arch/x86/include/asm/tlbflush.h |  1 +
>>   arch/x86/mm/tlb.c               | 17 ++++++--
>>   3 files changed, 64 insertions(+), 25 deletions(-)
>>
>>
>> base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
>> --
>> 2.43.0
>>
> 

