Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268077;
	b=lT8chLCxPqTNV+xS4Yl5QXM4qdxb3oDs7MITZFVika8IzU/aNeyXqkDIIMdDT/ga+anu
	 vi8OST195jVhUy7bGdhXpwe+OQuqj12FtJE8tBMJG1dbLXQamO0kOZqPyt2f5yrqV8s4R
	 rQR/GFxNzDCCp7k4BkuoqNqRvYUJHgOhAs58PpZnR/PXrWUlkenRGG2YtZfC5tYKfZ15e
	 J3UllMFPFHQIlWnrw5o0ARi4ILTfBiuCoWBmffmoSvNMAypMYOhf5j44t0YW4MLBA+tPB
	 Wlcb6gN30QqU9UmQFOs4CcAHbWcMoB/XDzNK+fdomYmFnxhbb45CU8zlzlGChZBKpCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268077;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=KFMXd07HR/fJkYsmTHMK5ntKHwJOjUCDUYOCrBhk3rU=;
	b=wIiXlbRHYgB32GIfOP5Z0qel3lJjvEz97FErSeDpJ/icGITEy2t4RVXmZlU29VKtHVnu
	 zUctpciiDDININ5N69rgaMaTj+vDv2cX27vLRwfYuXnm3ZtkJUi3N28oBu1p6MUQdjjFu
	 xN7WFfY6o7EfDStf+YondTfE3OhI0b7XuVYapkcBmxrQy+ailEK4vyEj9uaQkdacdzLWW
	 LFSJZMKPvskKe5R8Sgcflh3+mzMbfoeZM2Nghuljib7PWLUrdaWq3Ayzb0iffMR2eqi/c
	 1OQ84okwTwTjzw5s6PERtMHAn/WmplarROZjUjjpPwzFZGdj0tncyByTeks1253qcvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=NQI6aJz2;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DD627606A327;
	Mon, 14 Dec 2026 17:07:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD627606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=NQI6aJz2
Received: from [10.0.0.239] (unknown [4.194.122.170])
	by linux.microsoft.com (Postfix) with ESMTPSA id BE3DC20B716A;
	Mon, 14 Dec 2026 09:07:46 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com BE3DC20B716A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797268070;
	bh=KFMXd07HR/fJkYsmTHMK5ntKHwJOjUCDUYOCrBhk3rU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=NQI6aJz2uu3xSzOTNrio1Z0qEpiHhTibV8qKbfO6jBF5Yd9QkYteiXD4bKuFb0jef
	 Dekh2CYCSiamlxn7cl7ao/GuSJg1kARS6k9Quhb1haOwb1bFop5bsuiLPS33TKX1Gv
	 zd2G2uDcq8TtrszjbMmiMiKr54Hikj5bqHRzVrOQ=
Message-ID: <2ece3d51-15b7-467b-8e56-2a997a209da7@linux.microsoft.com>
Date: Mon, 14 Dec 2026 09:07:48 -0800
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
Subject: Re: [PATCH] mshv_vtl: Recheck pending work with interrupts disabled
To: Naman Jain <namjain@linux.microsoft.com>,
 Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>,
 Dexuan Cui <decui@microsoft.com>
Cc: Saurabh Sengar <ssengar@linux.microsoft.com>,
 Michael Kelley <mhklinux@outlook.com>, linux-hyperv@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261210083725.430000-1-namjain@linux.microsoft.com>
Content-Language: en-US
From: Hardik Garg <hargar@linux.microsoft.com>
In-Reply-To: <20261210083725.430000-1-namjain@linux.microsoft.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/10/2026 12:37 AM, Naman Jain wrote:
> mshv_vtl_ioctl_return_to_lower_vtl() checks for pending work with
> __xfer_to_guest_mode_work_pending() before disabling interrupts, and
> does not check again afterwards. A signal or reschedule IPI that
> arrives between that check and local_irq_save() is missed, and the CPU
> switches to VTL0 with the work still pending. The work is not handled
> until the next return to VTL2, which can delay signal delivery and
> rescheduling.
> 
> The generic guest entry code expects a final check with
> xfer_to_guest_mode_work_pending() after interrupts are disabled, just
> before entering the guest.
> 
> Fix this by checking xfer_to_guest_mode_work_pending() after
> local_irq_save(). If work is pending, restore interrupts and go around
> the loop again, so the work is handled with interrupts and preemption
> enabled. Keep the earlier check so that interrupts are not disabled
> needlessly when work is already known to be pending.
> 
> Fixes: 7bfe3b8ea6e3 ("Drivers: hv: Introduce mshv_vtl driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Naman Jain <namjain@linux.microsoft.com>
> ---
>  drivers/hv/mshv_vtl_main.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/hv/mshv_vtl_main.c b/drivers/hv/mshv_vtl_main.c
> index 4cbb17a2a6402..8b7c1e3ecd3d0 100644
> --- a/drivers/hv/mshv_vtl_main.c
> +++ b/drivers/hv/mshv_vtl_main.c
> @@ -761,6 +761,10 @@ static int mshv_vtl_ioctl_return_to_lower_vtl(void)
>  		}
>  
>  		local_irq_save(irq_flags);
> +		if (xfer_to_guest_mode_work_pending()) {
> +			local_irq_restore(irq_flags);
> +			continue;
> +		}
>  		if (READ_ONCE(mshv_vtl_this_run()->cancel)) {
>  			local_irq_restore(irq_flags);
>  			preempt_enable();

Reviewed-by: Hardik Garg <hargar@linux.microsoft.com>


Thanks,
Hardik
