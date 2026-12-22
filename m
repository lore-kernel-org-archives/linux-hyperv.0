Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974902;
	b=0wqzFGj46bGdQdDIlMRUbwQgVuaMRtbaYpMVbx0pMKCiAbPcuSqNnK5PGGP+o+W14Ea/
	 /Erw1VpMuRlscJOYHQIORTUDX7bZCX7txdwOc12CD13CpdqdF8KXSrkPIQ76PXXfFOWfC
	 Ikyp5OrhOHUcAySOdDe2qOlbNDXRRhbwjO1Vso5bbN5+kBqSs+AqvTWbTQ8d0rlVRST6W
	 n5o8eZLI2VNkt43mDq10XFYPqDVYnnFPmnCha7UvDOVOC9T9p2wn7Lkqni+RwpaPLQPDQ
	 BYSGfB19H9twRxZ+IaM1TObGK9PwL3idzKoz3Xgwqgncy4CD2yknkOlKNFXi/0OJRNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974902;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=bdfBNtDoH7mxFpU/Nr3zi+zkHYdbCt9afaIvxmuQ544=;
	b=DgCGpdqd9+1rQ9D1auMzcOaAjn0wUP/ry4oWoQiqctcexSKks+moqvWsFq/A8E2+X1ry
	 KNz3eb7lplUIJ+l8EJrs3D7H5q7EtohDWkNZorU9YedB9MUGNV6Pd9rWy2yMoNLfqaZN1
	 5K0mK2LBQNNM7wO7sOmDt5bmyO7YSJjzcFJSTvUFINWQVnVd1JJrT5kVS2Pn2qXluUkMF
	 WVFlo01yWIAJXlm2eQxz6BpNmtwgvWS1ZO5FLwIFl2IMMGPVphk0wzQZsxlnWKOfh8HPP
	 JWFH5pcS2bYqxGMOsXaEa6vNYnPVzEunQUEW/VdiuUlh3fWXyIsHuF/KeCkZT4AHLDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=lHujMlO+;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 49084606A31A;
	Tue, 22 Dec 2026 21:28:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49084606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=lHujMlO+
Received: from [10.0.0.239] (unknown [4.194.122.144])
	by linux.microsoft.com (Postfix) with ESMTPSA id F220D20B7167;
	Tue, 22 Dec 2026 13:28:11 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com F220D20B7167
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797974895;
	bh=bdfBNtDoH7mxFpU/Nr3zi+zkHYdbCt9afaIvxmuQ544=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=lHujMlO+kwdDddQ7hlg6UOKvkbiDl/e8sPDs3h+XwGmIluTNXDPXFTI8yg26zgedb
	 cS07avL0+6xlbhdUTu5dBQaH7TKa8gxx0426dtDrVXK0cZa7M0Ho9Gw7ZVuXq30DUm
	 kxJskJ3lYfpMgPLUMYnSyid5G+h93YBRx0QwY7Ts=
Message-ID: <217e7c38-d941-4a5c-98d6-08deefd02c18@linux.microsoft.com>
Date: Tue, 22 Dec 2026 13:28:09 -0800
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
Subject: Re: [PATCH] mshv_vtl: Manage per-CPU register page with its own
 hotplug state
To: Michael Kelley <mhklinux@outlook.com>,
 Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>,
 Dexuan Cui <decui@microsoft.com>
Cc: Naman Jain <namjain@linux.microsoft.com>,
 Saurabh Sengar <ssengar@linux.microsoft.com>,
 "linux-hyperv@vger.kernel.org" <linux-hyperv@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <20261214213358.547122-1-hargar@linux.microsoft.com>
 <MN2PR02MB6863DC84E6E93D69EBE25E3AD45D2@MN2PR02MB6863.namprd02.prod.outlook.com>
Content-Language: en-US
From: Hardik Garg <hargar@linux.microsoft.com>
In-Reply-To: <MN2PR02MB6863DC84E6E93D69EBE25E3AD45D2@MN2PR02MB6863.namprd02.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


On 12/17/2026 10:14 AM, Michael Kelley wrote:
> From: Hardik Garg <hargar@linux.microsoft.com> Sent: Monday, December 14, 2026 1:34 PM
>> When the hypervisor provides an intercept page, mshv_vtl_alloc_context()
>> sets up a register page on each CPU as it comes online. If allocating or
>> enabling the page fails, it only warns, and the CPU comes online without
>> a register page. The global mshv_has_reg_page is set as soon as setup
>> succeeds on any CPU, and MSHV_CAP_REGISTER_PAGE returns it to user
>> space. One flag cannot describe an operation that can succeed on some
>> CPUs and fail on others. User space checks the capability once and then
>> maps the register page of every CPU, so it gets SIGBUS on a CPU without
>> one. Commit 874194a8de75 ("mshv_vtl: Check per-CPU register page before
>> mmap") turned the NULL pointer dereference on that path into SIGBUS, but
>> the capability still reports a register page that a CPU does not have.
>>
>> Move register-page setup to its own CPUHP_AP_ONLINE_DYN hotplug state
>> with startup and teardown callbacks, and track each CPU's overlay state
>> (disabled, enabled, or pinned):
>>
>> - While the driver loads, a hypervisor that provides the intercept page
>>   may still reject HV_X64_REGISTER_REG_PAGE, and user space can fall
>>   back to hypercalls. If setup fails on any online CPU, the hotplug core
>>   rolls back earlier CPUs via teardown, which disables their overlays.
>>   Pages whose overlays were disabled are freed while any page whose
>>   disable hypercall failed stays pinned, the state is removed, and
>>   mshv_has_reg_page stays false. Drop the WARN() calls on setup failure
>>   so unsupported hypervisors do not trigger panic_on_warn, and log a
>>   single message on fallback.
>> - Only when every online CPU succeeds is mshv_has_reg_page published.
>>   After that, the state stays installed, so a CPU brought online later
>>   fails to come online if its register page cannot be set up. Reuse
>>   per_cpu->run in mshv_vtl_alloc_context() so retrying a failed online
>>   does not leak the previously allocated run page.
>> - On CPU offline after enablement, teardown marks the page no longer
>>   ready for new faults before disabling the overlay, and retains
>>   per_cpu->reg_page so existing user mappings keep their backing page
>>   and a CPU coming back online can reuse the same page. When the driver
>>   is removed or fails later in init (hv_vtl_remove_synic()), wait for
>>   in-flight faults via synchronize_rcu() before freeing disabled pages
>>   across all possible CPUs.
>>
>> In mshv_vtl_fault(), check both mshv_has_reg_page and the per-CPU
>> enabled state (using acquire/release ordering) under an RCU read lock
>> before taking the page reference, and keep the NULL check for the
>> hotplug window.

Hi Michael, thank you for the review. I agree that v1 got too complex. I'm 
working on a v2 along the lines you suggest, with one exception explained below.

> This ended up being rather complex, so my comments are mostly some
> thoughts about possible ways to simplify. I'm not super familiar with the
> unspoken assumptions about the VTL2 environment and how they may
> differ from VTL0, so my comments might be off-base.
>
> My first question is about one of those assumptions.  mshv_vtl_fault()
> currently has a comment about hotplug not being supported. This
> patch removes the comment. Does removing the comment reflect a
> change in this core assumption?  Such a change seems non-trivial, and
> there are probably other places in the VTL code that would be affected.
> If the intent is to change that assumption, that should be called out
> clearly and the broader impact considered.  Or maybe that assumption
> isn't changing now, but you expect it to change in the near future, so
> you are writing this code to work in such an environment. If so, call that
> out.

No, and I shouldn't have removed the comment. OpenHCL never takes a CPU
offline in VTL2, so v2 keeps the comment and has no offline path.
What OpenHCL does do is bring CPUs online late: with the sidecar, it
onlines a CPU in Linux only when it first needs to run work there. That
is long after user space has checked MSHV_CAP_REGISTER_PAGE, so that is
the case this fix needs to handle.

>
> Second, if wonder if the reg page memory allocation could be simplified.
> Instead of each vCPU allocating a page of memory in
> mshv_vtl_reg_page_online(), what about allocating the memory for all
> vCPUs up-front in hv_vtl_setup_synic()? 

Yes, v2 does this. Each CPU gets a PAGE_SIZE slot rather than
HV_HYP_PAGE_SIZE, since each page is mapped into user space on its own.

> [assuming intercept_page_available
> is true]  Do a vmalloc() as the pages don't need to be contiguous. Treat
> the vmalloc'ed memory as an array that each vCPU can index into to find
> its reg page. vmalloc_to_page() can get the PFN needed to pass to the 
> hypercall.  The vmalloc() size would be nr_cpu_ids * HV_HYPERV_PAGE_SIZE.
> With an upfront allocation, you don't have to deal with memory allocation
> failures on a per-CPU basis, or the complexities in the cleanup paths.
>
> [One might wonder why other per-CPU pages needed by Hyper-V guests
> are not similarly allocated up front.  The reason is that historically, Hyper-V
> reported many more possible CPUs than could actually appear in the guest,
> resulting in nr_cpu_ids being overly large. This problem was fixed
> in newer version of Hyper-V, and certainly any versions where VTL2
> support is desired. As an unrelated work item, it would be interesting
> to go back and simplify the allocation of other such per-CPU pages.]
>
> Third, I'm unclear why mshv_vtl_fault() needs to synchronize on
> whether mshv_has_reg_page is true. I'm guessing it is because your
> approach delays publishing mshv_has_reg_page until all boot-time
> online CPUs have completed reg page setup. But taking a more aggressive

Yes, that's why.

> approach to errors could really simplify things. If the memory allocation
> happens up front, then the only setup failure could be the
> set_vp_registers hypercall. What about just taking
> intercept_page_available as the absolute truth? If the
> set_vp_registers hypercall fails, prevent that CPU from coming
> up, just like you describe for CPUs that are brought online later. You
> mention that a hypervisor "may still reject HV_X64_REGISTER_REG_PAGE"
> but is that just a theoretical possibility, or something that actually
> happens?  If it's just theoretical, I'd take the more aggressive
> approach and simplify the code.

It does happen with OpenVMM's WHP backend, which runs OpenHCL on Windows
for development and testing. It reports intercept_page_available [1]
but fails HV_X64_REGISTER_REG_PAGE with HV_STATUS_INVALID_PARAMETER [2],
and OpenHCL then uses hypercalls instead. Treating
intercept_page_available as the absolute truth would stop the driver
from loading there.

Support depends on the hypervisor rather than the CPU, though, so v2
checks it once. Before setting up the hotplug state, it tries to enable
the page on the current CPU. If that fails, the driver runs without the
register page and MSHV_CAP_REGISTER_PAGE reports 0. If it succeeds, v2
takes your approach: a CPU whose page can't be enabled fails to come
online. That decision doesn't change after init, so mshv_vtl_fault() no
longer needs to synchronize.

I'll send v2 once I've finished testing it.

[1] https://github.com/microsoft/openvmm/blob/main/vmm_core/virt_whp/src/hypercalls.rs#L1518

[2] https://github.com/microsoft/openvmm/blob/main/vmm_core/virt_whp/src/hypercalls.rs#L1689-L1697


Thanks,
Hardik

