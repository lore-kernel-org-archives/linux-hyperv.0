Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329678;
	b=Rld8RDTDJ4cOiVZ4GcWqSKFfS+Rw0wYzsAUXVHqPEi6ovc9XCMFjbOIQASegp5rJKFaY
	 FtHamq9tYJuaBOJ5E6luTsWxwt8nvckI4zzPefUlGGCsuTLAqBlZOZXrEc568jasx0uQS
	 XCDHk0guEVYix8QjmD1MZwnVsLlEszW2MkTPcH7yuGQOHZVGPTXKFnE4KQJgvJg1NylBa
	 S7opwgmgPJ8d2Tlgva3DEzsjamHhxkDAfjtujjmN5adZXKiygCCxc2dG7/Oc5yp6Gb5Y5
	 tN11aoRwE8oIP4iIrcv/Gd9HobrZINdDtrJG5S2KZk39sV0rRx0x6NsqWrA8/jBVz6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329678;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=B6PGnq60R6LnWxetFBGUDRhuDC51+gxF99P2wYj3+Iw=;
	b=okmZNWo3kc8S13483a7IA11HT3e8gp6wLJLYAO4u+BoYu1toIuv+R1LaiST3YmENtT/z
	 aUhCZO6twqjYpiNh/pg9QbpZ/QwHJyVk/w5LPZlKJi70EIr8YPhvYGxWLbAeBVC/Kh/VD
	 RSpBeP27DuLYVM0TOqajMXHVal6a5t15haJdTZFuLUbqlSwEd2BLWuHI7BIM6ZGp62yJR
	 esx9/1bBZW55XFgRWD3/JVXPGZsKWTohsg88fZPIwsFAooAIPy8Ph1bA3J7O5EGkw21ai
	 JvNmFc4m1CII9Q1bvDTdrMssCjQeT/wudCM8XQbLeox75FBeyX6wYceHEAXVg29gTog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=mF0srOL1;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5B4FE606A336;
	Tue, 15 Dec 2026 10:14:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B4FE606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=mF0srOL1
Received: from [192.168.1.70] (unknown [52.172.102.253])
	by linux.microsoft.com (Postfix) with ESMTPSA id 20F0020B716D;
	Tue, 15 Dec 2026 02:14:28 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 20F0020B716D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797329671;
	bh=B6PGnq60R6LnWxetFBGUDRhuDC51+gxF99P2wYj3+Iw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=mF0srOL1xgoPu5uWCCuOKgL3qCvk/l47idGvZ6ro4wlSknkO3/VUAk73bX7qbD+de
	 Vi7qlSX1wsIMzyTi9Cg6azskCT19fGDlIjrV2rOirRRFXazyZPDN4xvirCsd8VNq9L
	 W60TqrpxMFaZUfC6D2bkRxvTsO9Xn0CWfVRzc0v0=
Message-ID: <85537d84-94c9-4619-b5a6-105654c0a324@linux.microsoft.com>
Date: Tue, 15 Dec 2026 15:44:29 +0530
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
To: Hardik Garg <hargar@linux.microsoft.com>,
 Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>,
 Dexuan Cui <decui@microsoft.com>, Michael Kelley <mhklinux@outlook.com>
Cc: Saurabh Sengar <ssengar@linux.microsoft.com>,
 linux-hyperv@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261214213358.547122-1-hargar@linux.microsoft.com>
Content-Language: en-US
From: Naman Jain <namjain@linux.microsoft.com>
In-Reply-To: <20261214213358.547122-1-hargar@linux.microsoft.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/15/2026 3:03 AM, Hardik Garg wrote:
> When the hypervisor provides an intercept page, mshv_vtl_alloc_context()
> sets up a register page on each CPU as it comes online. If allocating or
> enabling the page fails, it only warns, and the CPU comes online without
> a register page. The global mshv_has_reg_page is set as soon as setup
> succeeds on any CPU, and MSHV_CAP_REGISTER_PAGE returns it to user
> space. One flag cannot describe an operation that can succeed on some
> CPUs and fail on others. User space checks the capability once and then
> maps the register page of every CPU, so it gets SIGBUS on a CPU without
> one. Commit 874194a8de75 ("mshv_vtl: Check per-CPU register page before
> mmap") turned the NULL pointer dereference on that path into SIGBUS, but
> the capability still reports a register page that a CPU does not have.
> 
> Move register-page setup to its own CPUHP_AP_ONLINE_DYN hotplug state
> with startup and teardown callbacks, and track each CPU's overlay state
> (disabled, enabled, or pinned):
> 
> - While the driver loads, a hypervisor that provides the intercept page
>    may still reject HV_X64_REGISTER_REG_PAGE, and user space can fall
>    back to hypercalls. If setup fails on any online CPU, the hotplug core
>    rolls back earlier CPUs via teardown, which disables their overlays.
>    Pages whose overlays were disabled are freed while any page whose
>    disable hypercall failed stays pinned, the state is removed, and
>    mshv_has_reg_page stays false. Drop the WARN() calls on setup failure
>    so unsupported hypervisors do not trigger panic_on_warn, and log a
>    single message on fallback.
> - Only when every online CPU succeeds is mshv_has_reg_page published.
>    After that, the state stays installed, so a CPU brought online later
>    fails to come online if its register page cannot be set up. Reuse
>    per_cpu->run in mshv_vtl_alloc_context() so retrying a failed online
>    does not leak the previously allocated run page.
> - On CPU offline after enablement, teardown marks the page no longer
>    ready for new faults before disabling the overlay, and retains
>    per_cpu->reg_page so existing user mappings keep their backing page
>    and a CPU coming back online can reuse the same page. When the driver
>    is removed or fails later in init (hv_vtl_remove_synic()), wait for
>    in-flight faults via synchronize_rcu() before freeing disabled pages
>    across all possible CPUs.
> 
> In mshv_vtl_fault(), check both mshv_has_reg_page and the per-CPU
> enabled state (using acquire/release ordering) under an RCU read lock
> before taking the page reference, and keep the NULL check for the
> hotplug window.
> 
> Fixes: 7bfe3b8ea6e3 ("Drivers: hv: Introduce mshv_vtl driver")
> Reported-by: Michael Kelley <mhklinux@outlook.com>
> Closes: https://lore.kernel.org/all/SN6PR02MB4157E82658A24F00691EEC8BD4832@SN6PR02MB4157.namprd02.prod.outlook.com/
> Link: https://lore.kernel.org/linux-hyperv/SN6PR02MB4157CF364DA2C0CC657A6DCBD450A@SN6PR02MB4157.namprd02.prod.outlook.com/
> Signed-off-by: Hardik Garg <hargar@linux.microsoft.com>
> ---

The change broadly looks good to me. This has a lot of bits and pieces
which I assume were added to address AI reviews on the original code.
After this change, register page handling is now fatal in cases of
failure, especially for downstream sidecar features. This is all OK. I
would want to wait for Michael's review before we pick this up in
Hyper-V tree.

Acked-by: Naman Jain <namjain@linux.microsoft.com>

Regards,
Naman
