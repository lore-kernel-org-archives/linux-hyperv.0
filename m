Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383518;
	b=HonjtoVAHZyPlmb8nPYAhAkhaAwSgvn3mXxnkps8KI2PYM8uFTwbYTVub/uUehLgdOG/
	 /z8Ef8sYpiKfR/GmqwAj8eRSWtKnXSf4/j/nwPjYrDAV1ZVPS++rjCz4M5zohBUcFjyFR
	 YJvtbg4U0IkHe7GjgVAZjCb/l/Gb8CEmpeNk7KRCqRAErcQ125yNRgEQcFj9te5MoraD5
	 sXeDgWAKzoyvjGthAJjSbB1hPb4dzoIrXWkRv4XpL7FbQsyUXa14tJyEEGCbmVSBelDBW
	 VRoOwFXkYMtwVKZObjxErscQ/jo+C2GiyE9cKuP1XZMB21pHzTPM68L8ObpA6ajPyGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383518;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=whnLDRS3MwQaXuWq2FsvD+trM7OPsVc0LEw9OyXr0JE=;
	b=AmO+H2PTTuHzf1PX08Buon527WnUFMRpgsC7AqFxdOsW4+oMFP5BP7c7SMsacog33Vej
	 n5mg4tN687lEWRjyeXFQErGgOkG6GIZIxSeVTkDmDbAYLM1hjOsoSjTWMc1XDqtXfPQws
	 wMZjMKxZ1+c5yPMSBf1InWTqYAQUSuAQaKUXxvWCLYeQeo/a0kcX8rVV8qBSgyfNKWU2Y
	 AGlaFrBG4eWCLUPY9XWBNTa1n8iF+i0MpH0JtAumeKjetvtdUndR0VCRA8h2f0EuT6fLL
	 f5UMFQh8JhRvGTExYmMkTnnIo7JNPXYposYVHW1QRMJULfItfCYNJ6IABVIR1gSq/Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b="God/h2Z6";
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 448D3606A31D;
	Wed, 16 Dec 2026 01:11:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 448D3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=God/h2Z6
Received: from [192.168.0.88] (192-184-212-33.fiber.dynamic.sonic.net [192.184.212.33])
	by linux.microsoft.com (Postfix) with ESMTPSA id D11BF20B716D;
	Tue, 15 Dec 2026 17:11:56 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com D11BF20B716D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797383517;
	bh=whnLDRS3MwQaXuWq2FsvD+trM7OPsVc0LEw9OyXr0JE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=God/h2Z6nPKO1IJej/H2cDyQTVSNup2zPiUBhwAhSRshOcpFpAQoGlzgdmHTECYpR
	 VUa4sFuFtHZyuj37Xq7dZQuffasqLOhBUiwcZ2nqr6pX9k41nCRsa1aqvF548hm53Z
	 zuUB3Ku3p9JP300PcSHa8Uhzb2WHSVHg3RTtujjE=
Message-ID: <a4b9d0fe-7966-dc9b-6cdd-684c74fb3130@linux.microsoft.com>
Date: Tue, 15 Dec 2026 17:11:56 -0800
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
Subject: Re: [PATCH v2 2/2] arm64: hyperv: Handle hypercall timeouts in CCA
 Realms
Content-Language: en-US
To: Kameron Carr <kameroncarr@linux.microsoft.com>,
 Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>,
 Dexuan Cui <decui@microsoft.com>, Catalin Marinas <catalin.marinas@arm.com>,
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Michael Kelley <mhklinux@outlook.com>
Cc: linux-hyperv@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261214-hv-rsi-hypercall-timeout-v2-0-872d382a3fe4@linux.microsoft.com>
 <20261214-hv-rsi-hypercall-timeout-v2-2-872d382a3fe4@linux.microsoft.com>
From: Mukesh R <mrathor@linux.microsoft.com>
In-Reply-To: <20261214-hv-rsi-hypercall-timeout-v2-2-872d382a3fe4@linux.microsoft.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/14/26 15:25, Kameron Carr wrote:
> Typically when a hypercall runs for too long, Hyper-V returns to the
> guest without advancing the guest's program counter. The guest
> re-executes the hypercall after handling any pending interrupts, and the
> hypercall continues where it left off.
> 
> This is not possible in CoCo VMs, where Hyper-V cannot control the
> guest's program counter. Hyper-V instead returns HV_STATUS_TIMEOUT, and
> the guest must reissue the hypercall. Currently, hv_rsi_host_call()
> returns the timeout to its caller as an error which could result in a
> BUG_ON(), etc.
> 
> Make hv_rsi_host_call() implement the same timeout handling logic as TDX
> and SEV-SNP hypercalls. Interrupts must be disabled, because the caller
> is using the CPU's rsi_host_call structure.
> 
> Suggested-by: Michael Kelley <mhklinux@outlook.com>
> Suggested-by: Mukesh R <mrathor@linux.microsoft.com>
> Signed-off-by: Kameron Carr <kameroncarr@linux.microsoft.com>

Reviewed-by: Mukesh R <mrathor@linux.microsoft.com>

> ---
>   arch/arm64/hyperv/hv_core.c | 25 ++++++++++++++++++++++---
>   1 file changed, 22 insertions(+), 3 deletions(-)
> 
> diff --git a/arch/arm64/hyperv/hv_core.c b/arch/arm64/hyperv/hv_core.c
> index b8eff75..f041a2f 100644
> --- a/arch/arm64/hyperv/hv_core.c
> +++ b/arch/arm64/hyperv/hv_core.c
> @@ -29,16 +29,35 @@
>    * Must be called with interrupts disabled, so that @hostcall cannot be
>    * reused by an interrupt handler on this CPU.
>    *
> + * Hyper-V may return HV_STATUS_TIMEOUT, then the hypercall must be
> + * reissued.
> + *
>    * Return: the hypercall status
>    */
>   static u64 hv_rsi_host_call(struct rsi_host_call *hostcall)
>   {
> +	u64 control = hostcall->gprs[1];
> +	u64 status;
> +
>   	lockdep_assert_irqs_disabled();
>   
> -	if (rsi_host_call(virt_to_phys(hostcall)) != RSI_SUCCESS)
> -		return HV_STATUS_INVALID_HYPERCALL_INPUT;
> +	for (;;) {
> +		if (rsi_host_call(virt_to_phys(hostcall)) != RSI_SUCCESS)
> +			return HV_STATUS_INVALID_HYPERCALL_INPUT;
>   
> -	return hostcall->gprs[0];
> +		status = hostcall->gprs[0];
> +		if (!hv_result_timeout(status))
> +			return status;
> +
> +		if (hv_repcount(control)) {
> +			control &= ~HV_HYPERCALL_REP_START_MASK;
> +			control |= (u64)hv_repcomp(status) <<
> +				   HV_HYPERCALL_REP_START_OFFSET;
> +		}
> +
> +		hostcall->gprs[0] = HV_FUNC_ID;
> +		hostcall->gprs[1] = control;
> +	}
>   }
>   
>   /*
> 

