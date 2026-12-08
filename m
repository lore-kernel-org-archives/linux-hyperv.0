Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796690282;
	b=hLkd4ku9y1/H4yhEdOUJ1if+b8+h9wpZIcWR6E3OpL2usxoF6qT7ZanfIiGk3f44somB
	 SD2N7aH6MO5/toBBG8zTbb1jLj5sm1LlFxIk9JSEFdeYvSxC8ogl7pI2ak9RF3vJkAWwH
	 KXkSe7hkjpZwXsNmEoiVLXy3OamwtDegzoW1O7LWreRRkKE8uUMMAuxLGEmb8pTXVQnFY
	 MSz0UE7B5Naeq2ULcZn1DQeoOhllzNfMLOxHyJtLCz1YZM8/xRDno+WgP2xrLl4dg2BAG
	 m7HqMJtcVVOv9Z5AydYqti6JNBvatbg9XJEU/Wzn/drWhwqD1qsgv/6a90LvJpE79XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690282;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=NkwqfFOH3xh75w5SuJpUlLU48HWDYzV47cccpumsYzI=;
	b=JBdpdwlk+RlPpfPKJZGog5AspYwtlhMDlhR4QLAGGCaVhOGbVIBEYNtUIy1xggrFtQpp
	 3TlpUanweRGLhMGN3h/0laWm2EWTfBBPXBROeE2nhzeLCitXzf0aCKYQMsqvBGkYZTNEV
	 38FSOuWIXI5sToL7fgSM65Fr6/xV7pNs5ADsG2JqGxkRDCV8/pGWkqNVfti/wjOZO8VTr
	 BP/1vYhu13I4X9K9Iz+AJfkF6GzYMMQsm2wqMQZxnzRyv6feMRDzREm34si4FaO57Jhxc
	 0+Eu1m1N7KKkt7qgbzF1ThGzH3sLV2p6IFzRK2x3d+IEjSFs+R/FzcFLaKjZLg5Dq/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=ETHTsve2;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 47B9E606A31D;
	Tue,  8 Dec 2026 00:38:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47B9E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=ETHTsve2
Received: from [192.168.0.88] (192-184-212-33.fiber.dynamic.sonic.net [192.184.212.33])
	by linux.microsoft.com (Postfix) with ESMTPSA id 010BB20B717A;
	Mon,  7 Dec 2026 16:37:58 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 010BB20B717A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796690279;
	bh=NkwqfFOH3xh75w5SuJpUlLU48HWDYzV47cccpumsYzI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=ETHTsve2zKbX2YY/bvdoPCIO81B0yLe2GSTeWpPqvU339NyB7bQ/X5/TEU6y8bwmT
	 XyFi151v/t+gWH2gyquFRThelXKomm+ptVdYl1b44sPlFkvdZxW9oqlg3WNmQfFxQa
	 TaX1lSe/uPoQ1H5XQpvUPctduE39yrLXgf7ftesk=
Message-ID: <931bdf9e-376b-9faa-c2d1-fb2b8b7d42be@linux.microsoft.com>
Date: Mon, 7 Dec 2026 16:38:00 -0800
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.13.1
Subject: Re: [PATCH 3/3] x86/hyperv: Handle hypercall timeouts on hw
 confidential VMs
Content-Language: en-US
To: vdso@mailbox.org, linux-hyperv@vger.kernel.org,
 linux-kernel@vger.kernel.org
Cc: haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com,
 mhkelley58@gmail.com, kameroncarr@linux.microsoft.com
References: <20261204025836.3855312-1-mrathor@linux.microsoft.com>
 <20261204025836.3855312-4-mrathor@linux.microsoft.com>
 <632435437.63501.1796458861988@app.mailbox.org>
From: Mukesh R <mrathor@linux.microsoft.com>
In-Reply-To: <632435437.63501.1796458861988@app.mailbox.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/5/26 00:21, vdso@mailbox.org wrote:
> 
>> On 12/03/2026 6:58 PM PST Mukesh R <mrathor@linux.microsoft.com> wrote:
>>
>>   
>> On Hyperv when running on hw enabled confidential computing like TDX/SNP,
>> any hypercall can return with a timeout. In that case the hypercall must
>> be re-issued. If it is a repeat hypercall, then the caller is expected
>> to adjust the repeat start index in the input control parameter. Note,
>> this does not apply when running with paravisors. A paravisor will never
>> return with timeouts.
> 
> Hi Mukesh,
> 
> I thought a technical reason for the hypercall timeouts and how that works
> might be a fun read for the audience here so taking the liberty to add that
> to the thread.
> 
> When a _non-confidential guest_ issues a hypercall that takes a hypervisor
> too long to process, the hypervisor runs the guest again but _does not
> advance the instruction pointer_. If the guest enabled interrupts before
> issuing the hypercall (Windows), when again entered, it can process interrupts
> to stay more responsive. Once all interrupts are processed, the guest
> runs the hypercall instruction again (or jumps into the hypercall page) because
> _the hypervisor did not advance the instruction pointer_.
> 
> In a _confidential guest_ the hypervisor may not control the instruction
> pointer. So when the confidential guest issues a hypercall that takes the
> hypervisor too long to process, the hypervisor returns to the guest but
> the hardware advances the instruction pointer unconditionally so the
> guest cannot re-issue the hypercall automatically and the guest has to process
> the timeout explicitly.
> 
> LGTM.
> 
> For the series,
> Signed-off-by: Roman Kisel <vdso@mailbox.org>


Thank you Roman! Hope all is well :)..

Thanks,
-Mukesh

  
>>
>> Easiest is to modify the bottom most leaf function to handle the
>> timeouts with special handling for repeat hypercalls.
>>
>> Signed-off-by: Mukesh R <mrathor@linux.microsoft.com>
>> ---
>>   arch/x86/hyperv/ivm.c          | 52 +++++++++++++++++++++++++++-------
>>   include/asm-generic/mshyperv.h | 12 ++++++++
>>   2 files changed, 53 insertions(+), 11 deletions(-)
>>
>> diff --git a/arch/x86/hyperv/ivm.c b/arch/x86/hyperv/ivm.c
>> index 87857b2b2fdb..0cbfaf53d28c 100644
>> --- a/arch/x86/hyperv/ivm.c
>> +++ b/arch/x86/hyperv/ivm.c
>> @@ -365,7 +365,7 @@ int hv_snp_boot_ap(u32 apic_id, unsigned long start_ip, unsigned int cpu)
>>   	do {
>>   		ret = hv_do_hypercall(HVCALL_START_VP,
>>   				      start_vp_input, NULL);
>> -	} while (hv_result(ret) == HV_STATUS_TIMEOUT && retry--);
>> +	} while (hv_result_timeout(ret) && retry--);
>>   
>>   	local_irq_restore(flags);
>>   
>> @@ -389,12 +389,26 @@ int hv_snp_boot_ap(u32 apic_id, unsigned long start_ip, unsigned int cpu)
>>   u64 hv_snp_hypercall(u64 control, u64 param1, u64 param2)
>>   {
>>   	u64 hv_status;
>> +	bool rep_hcall = !!hv_repcount(control);
>>   
>> -	register u64 __r8 asm("r8") = param2;
>> -	asm volatile("vmmcall"
>> -		     : "=a" (hv_status),
>> -		       "+c" (control), "+d" (param1), "+r" (__r8)
>> -		     : : "cc", "memory", "r9", "r10", "r11");
>> +	for (;;) {
>> +		register u64 __r8 asm("r8") = param2;
>> +		asm volatile("vmmcall"
>> +			     : "=a" (hv_status),
>> +			       "+c" (control), "+d" (param1), "+r" (__r8)
>> +			     : : "cc", "memory", "r9", "r10", "r11");
>> +
>> +		if (!hv_result_timeout(hv_status))
>> +			break;
>> +
>> +		if (rep_hcall) {
>> +			u16 rep_comp = hv_repcomp(hv_status);
>> +
>> +			control &= ~HV_HYPERCALL_REP_START_MASK;
>> +			control |=
>> +				(u64)rep_comp << HV_HYPERCALL_REP_START_OFFSET;
>> +		}
>> +	}
>>   
>>   	return hv_status;
>>   }
>> @@ -438,15 +452,31 @@ static void hv_tdx_msr_read(u64 msr, u64 *val)
>>   
>>   u64 hv_tdx_hypercall(u64 control, u64 param1, u64 param2)
>>   {
>> +	u64 hv_status;
>> +	bool rep_hcall = !!hv_repcount(control);
>>   	struct tdx_module_args args = { };
>>   
>> -	args.r10 = control;
>> -	args.rdx = param1;
>> -	args.r8  = param2;
>> +	for (;;) {
>> +		args.r10 = control;
>> +		args.rdx = param1;
>> +		args.r8  = param2;
>>   
>> -	(void)__tdx_hypercall(&args);
>> +		(void)__tdx_hypercall(&args);
>> +		hv_status = args.r11;
>>   
>> -	return args.r11;
>> +		if (!hv_result_timeout(hv_status))
>> +			break;
>> +
>> +		if (rep_hcall) {
>> +			u16 rep_comp = hv_repcomp(hv_status);
>> +
>> +			control &= ~HV_HYPERCALL_REP_START_MASK;
>> +			control |=
>> +				(u64)rep_comp << HV_HYPERCALL_REP_START_OFFSET;
>> +		}
>> +	}
>> +
>> +	return hv_status;
>>   }
>>   
>>   #else
>> diff --git a/include/asm-generic/mshyperv.h b/include/asm-generic/mshyperv.h
>> index 9d4b4d1cdac3..c59d8464ea77 100644
>> --- a/include/asm-generic/mshyperv.h
>> +++ b/include/asm-generic/mshyperv.h
>> @@ -122,6 +122,11 @@ static inline bool hv_result_success(u64 status)
>>   	return hv_result(status) == HV_STATUS_SUCCESS;
>>   }
>>   
>> +static inline bool hv_result_timeout(u64 status)
>> +{
>> +	return hv_result(status) == HV_STATUS_TIMEOUT;
>> +}
>> +
>>   static inline unsigned int hv_repcomp(u64 status)
>>   {
>>   	/* Bits [43:32] of status have 'Reps completed' data. */
>> @@ -129,6 +134,13 @@ static inline unsigned int hv_repcomp(u64 status)
>>   			 HV_HYPERCALL_REP_COMP_OFFSET;
>>   }
>>   
>> +static inline unsigned int hv_repcount(u64 control)
>> +{
>> +	/* Bits [43:32] of input control have 'Reps count' data. */
>> +	return (control & HV_HYPERCALL_REP_COUNT_MASK) >>
>> +					HV_HYPERCALL_REP_COUNT_OFFSET;
>> +}
>> +
>>   /*
>>    * Rep hypercalls. Callers of this functions are supposed to ensure that
>>    * rep_count, varhead_size, and rep_start comply with Hyper-V hypercall
>> -- 
>> 2.51.2.vfs.0.1

