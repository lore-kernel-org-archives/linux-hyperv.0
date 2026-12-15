Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797367089;
	b=BaMJ1b9sX5ayE51oRjJkJ90pKRAchLkSe3XbdruNskkyc4koXx8QHFNJiDOZMyy1eGev
	 2I+if2hd41ogdl8AqnF1NZnafoTo4jAYqj08YfblOwLWKsDB8fYyEjLoW6T4EnPHAERId
	 T78ZI4Bm+XIz5FMt2YdROHIOCbglP3PitMLBIU1y5sEoDs3HbI37Zg3QpIAM75t8gFnV/
	 0YY09+TiZopKOqQ5FpONM1R+n7/wOITEvq1hWv09iyydEe0LEpJV0mAh0QyqjY0mRNgJv
	 IxKhg93x/oVwbdqI/RJ1dUnXnRtA/THUSVoIGk9OEGJeeL4CM8LF+CVircK1fQEl3Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797367089;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=uxB4CvdDDOBrK1+fOb27nl+WzyVgGINwjUISM5uQwOQ=;
	b=uuxYKMdV5XylZRRET/Rco4YjjVHvMSm80h8S4uf7O9DbaVbh9d+tqIjOvnGGdi+5EHea
	 iV7srfm8cTfUyz37PTKnxjNtHm+6zmCP2usLvElUS+zhTYC2bpLsAU4PR7a3pyccpAJ+E
	 5xi8sQ3jmx7imjB0iGLI5BZ89zL8x1pJHJvdnzljZiyym4Q6yyJLMMtZOHBj+KOt9Xg7L
	 EQLz+MdA8tjypvbIFBCHj/L+x5P9yCIvxLymJYV5zJUfOoefZalOABRiL8doCBcsu4JG7
	 tba0xQsoyPSgv4Bfo53yPTCEuSYp9miv1/4fN6uOcj6EjgPYJSp4bM1m090SIo65SlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=VXYJZ26z;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 31B49606A31D;
	Tue, 15 Dec 2026 20:38:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31B49606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=VXYJZ26z
Received: from [10.0.0.239] (unknown [4.194.122.162])
	by linux.microsoft.com (Postfix) with ESMTPSA id D73CA20B716C;
	Tue, 15 Dec 2026 12:37:58 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com D73CA20B716C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797367082;
	bh=uxB4CvdDDOBrK1+fOb27nl+WzyVgGINwjUISM5uQwOQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=VXYJZ26z6JRX0us8pytNaedOZOw0LL/VQD/ZJvDDRU3hrm+vZOIl4Q+9D9vnm32EM
	 Juc2s+Os9RWk5F6nVR7wwv1Pp0mCGK6Pfil9Bn+R1uVsGUrw9ZR5VgiYY/TIVRkn4x
	 JUBhX7MR/GS3UPO5i9lt0V09UFfVhIzclZMq2arw=
Message-ID: <53437c19-a789-4759-b664-ee4f93bfd5b5@linux.microsoft.com>
Date: Tue, 15 Dec 2026 12:38:00 -0800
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
To: Naman Jain <namjain@linux.microsoft.com>,
 Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>,
 Dexuan Cui <decui@microsoft.com>, Michael Kelley <mhklinux@outlook.com>
Cc: Saurabh Sengar <ssengar@linux.microsoft.com>,
 linux-hyperv@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261214213358.547122-1-hargar@linux.microsoft.com>
 <85537d84-94c9-4619-b5a6-105654c0a324@linux.microsoft.com>
Content-Language: en-US
From: Hardik Garg <hargar@linux.microsoft.com>
In-Reply-To: <85537d84-94c9-4619-b5a6-105654c0a324@linux.microsoft.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


On 12/15/2026 2:14 AM, Naman Jain wrote:
> On 12/15/2026 3:03 AM, Hardik Garg wrote:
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
>>    may still reject HV_X64_REGISTER_REG_PAGE, and user space can fall
>>    back to hypercalls. If setup fails on any online CPU, the hotplug core
>>    rolls back earlier CPUs via teardown, which disables their overlays.
>>    Pages whose overlays were disabled are freed while any page whose
>>    disable hypercall failed stays pinned, the state is removed, and
>>    mshv_has_reg_page stays false. Drop the WARN() calls on setup failure
>>    so unsupported hypervisors do not trigger panic_on_warn, and log a
>>    single message on fallback.
>> - Only when every online CPU succeeds is mshv_has_reg_page published.
>>    After that, the state stays installed, so a CPU brought online later
>>    fails to come online if its register page cannot be set up. Reuse
>>    per_cpu->run in mshv_vtl_alloc_context() so retrying a failed online
>>    does not leak the previously allocated run page.
>> - On CPU offline after enablement, teardown marks the page no longer
>>    ready for new faults before disabling the overlay, and retains
>>    per_cpu->reg_page so existing user mappings keep their backing page
>>    and a CPU coming back online can reuse the same page. When the driver
>>    is removed or fails later in init (hv_vtl_remove_synic()), wait for
>>    in-flight faults via synchronize_rcu() before freeing disabled pages
>>    across all possible CPUs.
>>
>> In mshv_vtl_fault(), check both mshv_has_reg_page and the per-CPU
>> enabled state (using acquire/release ordering) under an RCU read lock
>> before taking the page reference, and keep the NULL check for the
>> hotplug window.
>>
>> Fixes: 7bfe3b8ea6e3 ("Drivers: hv: Introduce mshv_vtl driver")
>> Reported-by: Michael Kelley <mhklinux@outlook.com>
>> Closes: https://lore.kernel.org/all/SN6PR02MB4157E82658A24F00691EEC8BD4832@SN6PR02MB4157.namprd02.prod.outlook.com/
>> Link: https://lore.kernel.org/linux-hyperv/SN6PR02MB4157CF364DA2C0CC657A6DCBD450A@SN6PR02MB4157.namprd02.prod.outlook.com/
>> Signed-off-by: Hardik Garg <hargar@linux.microsoft.com>
>> ---
> The change broadly looks good to me. This has a lot of bits and pieces
> which I assume were added to address AI reviews on the original code.
> After this change, register page handling is now fatal in cases of
> failure, especially for downstream sidecar features. This is all OK. I
> would want to wait for Michael's review before we pick this up in
> Hyper-V tree.

Thanks Naman for reviewing and for the Ack!
Just to clarify one detail on the failure behavior: during driver init,
a register page failure still degrades cleanly to hypercalls (the
hotplug state is rolled back and removed, so CPUs brought online later
won't attempt register page setup either). It is only fatal for
post-init CPU onlining once MSHV_CAP_REGISTER_PAGE has already been
advertised as available, where coming online without a register page
would otherwise lead to a SIGBUS in user space.

Thanks,
Hardik

