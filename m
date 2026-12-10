Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933663;
	b=oYxXc+zx3BB+0JhSj5z2qkfeaRBGUqLPtHFWT4COJ97U/Nf6ONQg0MKVbQ0v3cIc+Ma3
	 WiKz5ldfotQyfk3YFFvqbyVyG7f6WK2X+QBaZtpryD2Q9hFktJcHMCK6knYCJ520tnX5n
	 xUh1jIJ/Ke4QAVGAM4N1H8XGfg1rKqMltKbO3NCj+6Sjsj9rtRfDehxt9ECBXZaqmLi0a
	 d/U76TR6kp03j3XjLuRz3uDpxJv3Fw4rB9rpDpfTtO4W4pIkO17NU/+fPMHcg7TJsOqSr
	 tPI4ma8yQXm9Xw4wOx621wHliaF7QAdLTQqrdfzbWIT/U0wPa4HIeHp6auAt1SKwZAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933663;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=V/YAl8IRnY7lcZWQ9j8tDAaeNcodyrtb3eWK50YAMgc=;
	b=5gCPaHzz2QbjHiqGXbqgf4gWM5aAgPk64SCiVbhsVLFO5QJ86sKb8xw6ft+6bKYKP/xQ
	 uCOYatege4DjFIHKEUXdrHehjRduwmndn6GWzbzHyGzwjnd78UTU0wxzKQLwXUikF29WX
	 RsPAvAlhPpGE+t7b1r3YxZvn3Kip7fx3bBk/JmmUUR5TCU7xDXuBLeAAEXe9EvbSiDfLP
	 zcGaTZdZ1eMbbMUFh/yyKjQ7ZLtp6CdKAewl2hDh14Y9oNaUKSWMRXuTV/I0zs6sRIHoC
	 p0/MIJxWl3EJcy50WsCgyE6D1brpCE0Zq90GIqm9NgHW7+b+4khYKQH4//lkCM0diDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=goDtTzXb;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1A650606A325;
	Thu, 10 Dec 2026 20:14:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A650606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=goDtTzXb
Received: from [192.168.0.88] (192-184-212-33.fiber.dynamic.sonic.net [192.184.212.33])
	by linux.microsoft.com (Postfix) with ESMTPSA id 63B5D20B7167;
	Thu, 10 Dec 2026 12:14:18 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 63B5D20B7167
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796933658;
	bh=V/YAl8IRnY7lcZWQ9j8tDAaeNcodyrtb3eWK50YAMgc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=goDtTzXb4K0LBDc2ovnAVMIiXLnXdVHOLRaqnNhhfNIzUQmye3KicW4W9T/ypo1ec
	 Y4tWpheOcAfc7a5o8z0+9rctyLG8bxaCaqkwyjy+RibyNfLZarNC6PJLzBCfxxDjJc
	 dWW3r51FeMfXYXj1LtkVdRW169AXHHGryU7wBfIw=
Message-ID: <e2b7d46e-68c1-9c3d-d1f9-0f0f540e2783@linux.microsoft.com>
Date: Thu, 10 Dec 2026 12:14:21 -0800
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
To: Michael Kelley <mhklinux@outlook.com>,
 "linux-hyperv@vger.kernel.org" <linux-hyperv@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Cc: "haiyangz@microsoft.com" <haiyangz@microsoft.com>,
 "wei.liu@kernel.org" <wei.liu@kernel.org>,
 "decui@microsoft.com" <decui@microsoft.com>,
 "kameroncarr@linux.microsoft.com" <kameroncarr@linux.microsoft.com>
References: <20261204025836.3855312-1-mrathor@linux.microsoft.com>
 <20261204025836.3855312-4-mrathor@linux.microsoft.com>
 <MN2PR02MB6863FF662BD4BD71FFE9A25BD4542@MN2PR02MB6863.namprd02.prod.outlook.com>
From: Mukesh R <mrathor@linux.microsoft.com>
In-Reply-To: <MN2PR02MB6863FF662BD4BD71FFE9A25BD4542@MN2PR02MB6863.namprd02.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/9/26 17:59, Michael Kelley wrote:
> From: Mukesh R <mrathor@linux.microsoft.com> Sent: Thursday, December 3, 2026 6:59 PM
>>
>> On Hyperv when running on hw enabled confidential computing like TDX/SNP,
>> any hypercall can return with a timeout. In that case the hypercall must
>> be re-issued. If it is a repeat hypercall, then the caller is expected
>> to adjust the repeat start index in the input control parameter. Note,
>> this does not apply when running with paravisors. A paravisor will never
>> return with timeouts.
>>
>> Easiest is to modify the bottom most leaf function to handle the
>> timeouts with special handling for repeat hypercalls.
> 
> The code in this patch looks good to me. I made one optional suggestion
> down in the code.

My comments below.
  
> Our earlier discussion about handling timeouts included a discussion
> of removing the looping behavior in hv_do_rep_hypercall(). If that
> loop stays, the added looping below means there's looping at two levels.
> I had sort of expected that this patch set would include an additional
> patch to do what we concluded about hv_do_rep_hypercall(). What
> are your plans in that regard?

Oh I thought the suggestion was to do that as a separate patch, so
I'd that almost ready.  Well, ok, I will send a V1 of this series with
that as the last patch.

> Separately, it seems like this is actually a bug fix, as heretofore
> hypercall timeouts on SNP and TDX with no paravisor have been
> incorrectly treated as errors. What do you think about a Fixes:
> tag for backporting? I don't know if that ever actually happens
> in the real world.

Well, looks like at least one caller, hv_snp_boot_ap() handled the
timeout... but I can add Fixes: tag in V1.
  
> Lastly, linux-next has the function hv_do_rsi_hypercall() for
> ARM64 CCA. hv_do_rsi_hypercall() presumably needs the same
> looping behavior that you've added below for SNP and TDX.

Turned out, on arm the hypercall for cca hcall code was replicated in
multiple places, so I let the arm counterparts know. They will send arm
only patch as they can test it properly.

> Michael
> 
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
> 
> You *could* always update the rep start mask, even
> for non-rep hypercalls. For non-rep hypercalls, the reps
> completed value will always be zero, and putting a zero
> in the rep start mask is fine. Timeouts on non-rep hypercalls
> should be very rare, so updating the rep start mask when it
> isn't strictly necessary won't add any noticeable overhead
> and makes the code marginally simpler.

Yeah, imo, not much juice there. It maybe confusing to someone why
rep start is updated for non-rep calls... so lets just leave as is,
not worth it.

Thanks,
-Mukesh



> Michael
> 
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
>>

