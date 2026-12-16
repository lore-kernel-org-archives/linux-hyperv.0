Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383159;
	b=IcsHHQ8IY774TjAyAXofUKZBhCgxb+ZBwcLGO4G5Bxj/HEcmKbEg01r6O+ImsRuEv78p
	 Ow6LZ10X5E8b3LPPxii0S77AkUtM8YCphxPbndiN8vpDxz1o4y7iJlIyPpf/oWSlwG41x
	 xP7ZKXN4XZPWHzLFVkvCVI34Kgp8YqIROXF5Zo0Pc20/O3HPi2qXuBImNmVaZIbdTNJcR
	 MBiIHkZA1nWuNriTGOsO40q7SyLzSZMzSEkj10G0dUJL+CP4YAA6h45whek8faz/sYTlG
	 bsH2Ziisy677B6Xl1lLgzlFdbb/J1keWxHu37/Wmv5UzlW8HL2LXLwLuy889BYU5N9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383159;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=EDkxY0WS7FqMwhj0IqSKQ7tSblW72a5sNdFSNGi1KTU=;
	b=fqOMh27K5wzqeqEm7zqi+WUqJSytcaBWf0v7QXQBEzwIcDCkce9FP3BPb+A0CmL+4tvF
	 JVWLowDEfWsiWxMRtk4fVZ8SVpBQbgH6YvMQmLyNflQD8mULF/ku3b2iigkwkmRmHFYEv
	 RElFp7l8BMLzwPS0kReeb/796Z8TgsEWeXrdH+4+6/sHbp/OosjspyGFlw3HO2OnEYKLt
	 lTaifbNWm6t5OcGheBwkmJoE4/7KFDCd5Cn3DXbwht9D0GHlVr/d9DdZVijxjdOyQE7OT
	 0f3ygaSfdvc2jKoQldES952yIaaUEieUYjtN1IdEtsEMZyUa7QOUOLuMilGdk9c7/QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=IoNWQyEz;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DCC82606A31D;
	Wed, 16 Dec 2026 01:05:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCC82606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=IoNWQyEz
Received: from [192.168.0.88] (192-184-212-33.fiber.dynamic.sonic.net [192.184.212.33])
	by linux.microsoft.com (Postfix) with ESMTPSA id B7F2F20B716D;
	Tue, 15 Dec 2026 17:05:57 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com B7F2F20B716D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797383158;
	bh=EDkxY0WS7FqMwhj0IqSKQ7tSblW72a5sNdFSNGi1KTU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=IoNWQyEz+2kMaaIRCVGITddF8Wj+zOvT0Mm2UkD8LYBYMq4mFvFQYbWGggFkMJItL
	 mhWvu1n7/1vve5BhZrBuUqDEFurs38eqgSbcPrIOSI/yI4/9AE2mvA8rgVqrJ8X60W
	 7Zl61/vxTzR5lw3sIdE5Jhb8yeoq9jDVoKwobvkM=
Message-ID: <b654daea-aa99-80a0-6ea4-5cb2d5d7a736@linux.microsoft.com>
Date: Tue, 15 Dec 2026 17:05:57 -0800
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
Subject: Re: [PATCH v2 1/2] arm64: hyperv: Use a single helper for all
 hypercalls in CCA Realms
Content-Language: en-US
To: Kameron Carr <kameroncarr@linux.microsoft.com>,
 Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>,
 Dexuan Cui <decui@microsoft.com>, Catalin Marinas <catalin.marinas@arm.com>,
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Michael Kelley <mhklinux@outlook.com>
Cc: linux-hyperv@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261214-hv-rsi-hypercall-timeout-v2-0-872d382a3fe4@linux.microsoft.com>
 <20261214-hv-rsi-hypercall-timeout-v2-1-872d382a3fe4@linux.microsoft.com>
From: Mukesh R <mrathor@linux.microsoft.com>
In-Reply-To: <20261214-hv-rsi-hypercall-timeout-v2-1-872d382a3fe4@linux.microsoft.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/14/26 15:25, Kameron Carr wrote:
> Consolidate all Hyper-V RSI hypercalls through a single helper function.
> This will allow the next patch to add timeout handling logic in a single
> place.
> 
> No functional change intended.
> 
> Suggested-by: Mukesh R <mrathor@linux.microsoft.com>
> Signed-off-by: Kameron Carr <kameroncarr@linux.microsoft.com>

Reviewed-by: Mukesh R <mrathor@linux.microsoft.com>

> ---
>   arch/arm64/hyperv/hv_core.c | 42 +++++++++++++++++++++++++++---------------
>   1 file changed, 27 insertions(+), 15 deletions(-)
> 
> diff --git a/arch/arm64/hyperv/hv_core.c b/arch/arm64/hyperv/hv_core.c
> index 2f6fc14..b8eff75 100644
> --- a/arch/arm64/hyperv/hv_core.c
> +++ b/arch/arm64/hyperv/hv_core.c
> @@ -19,6 +19,28 @@
>   #include <hyperv/hvhdk.h>
>   #include <asm/mshyperv.h>
>   
> +/*
> + * hv_rsi_host_call - Invoke a hypercall from a Realm using
> + * RSI_HOST_CALL
> + *
> + * @hostcall: This CPU's entry in hv_hostcall_array, holding the
> + * hypercall registers. Updated with the registers returned by Hyper-V.
> + *
> + * Must be called with interrupts disabled, so that @hostcall cannot be
> + * reused by an interrupt handler on this CPU.
> + *
> + * Return: the hypercall status
> + */
> +static u64 hv_rsi_host_call(struct rsi_host_call *hostcall)
> +{
> +	lockdep_assert_irqs_disabled();
> +
> +	if (rsi_host_call(virt_to_phys(hostcall)) != RSI_SUCCESS)
> +		return HV_STATUS_INVALID_HYPERCALL_INPUT;
> +
> +	return hostcall->gprs[0];
> +}
> +
>   /*
>    * hv_do_rsi_hypercall - Helper function to invoke a hypercall from a
>    * Realm world using the RSI interface.
> @@ -40,10 +62,7 @@ static u64 hv_do_rsi_hypercall(u64 control, u64 input1, u64 input2)
>   	hostcall->gprs[2] = input1;
>   	hostcall->gprs[3] = input2;
>   
> -	if (rsi_host_call(virt_to_phys(hostcall)) == RSI_SUCCESS)
> -		ret = hostcall->gprs[0];
> -	else
> -		ret = HV_STATUS_INVALID_HYPERCALL_INPUT;
> +	ret = hv_rsi_host_call(hostcall);
>   
>   	local_irq_restore(flags);
>   	return ret;
> @@ -134,10 +153,7 @@ void hv_set_vpreg(u32 msr, u64 value)
>   		hostcall->gprs[4] = msr;
>   		hostcall->gprs[6] = value;
>   
> -		if (rsi_host_call(virt_to_phys(hostcall)) == RSI_SUCCESS)
> -			status = hostcall->gprs[0];
> -		else
> -			status = HV_STATUS_INVALID_HYPERCALL_INPUT;
> +		status = hv_rsi_host_call(hostcall);
>   		local_irq_restore(flags);
>   	} else {
>   		arm_smccc_1_1_hvc(HV_FUNC_ID,
> @@ -186,13 +202,9 @@ void hv_get_vpreg_128(u32 msr, struct hv_get_vp_registers_output *result)
>   		hostcall->gprs[3] = HV_VP_INDEX_SELF;
>   		hostcall->gprs[4] = msr;
>   
> -		if (rsi_host_call(virt_to_phys(hostcall)) == RSI_SUCCESS) {
> -			status = hostcall->gprs[0];
> -			result->as64.low = hostcall->gprs[6];
> -			result->as64.high = hostcall->gprs[7];
> -		} else {
> -			status = HV_STATUS_INVALID_HYPERCALL_INPUT;
> -		}
> +		status = hv_rsi_host_call(hostcall);
> +		result->as64.low = hostcall->gprs[6];
> +		result->as64.high = hostcall->gprs[7];
>   		local_irq_restore(flags);
>   	} else {
>   		args.a0 = HV_FUNC_ID;
> 

