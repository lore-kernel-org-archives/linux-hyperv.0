Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798536727;
	b=UzQM+YP+ThKfhhjdz/UPlnLHMH97/XZHwVHAJLtN7ZohRPTj5dYlVPT4gMo314RyewPh
	 YM2LdLEKDt1XkSGpXwC4tVnN9vyEjdzmB+hZMIhSwJwLX3sV5MZrn9Z96ZOB2bHzfmsVi
	 wfSlwoFS4V82cTqSI3+qoEbSB4594C3VdAblQwzjBx7FxJCi8DbOW0P8dA5vOpGuyLjrG
	 LdSafAl3kWUMuT5ZeSmLHSn7y40iBwkqab4mbc+IjEa7rMs5toY2WNTDhiiCLz6eZ7mAR
	 OZCA0bGKKw6GSUFS7mRcsotoS2cSMmebdQpk6ALksIs6XSGO+bzkgSgdpZLjPJl5exA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798536727;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=dMFNmjMlAP6q04M15TPLNLfusdcac/SauWxkFkL8Z2A=;
	b=wBmRk3G2U6kWsyl+F8RpmDdoE5Wq/GXOv/HQ4yUNpbWlL4Np14VnEeHAvmE2spQUPyP2
	 GpGm28ecowJmHoJqBVRNLbqbGrsmS2Zkycri4B+bL06PyeGSA3PulDePAJWdgy2w5LTxz
	 n1GlCWerTRQMKIh0O8uRGoI7OLUj+4UErfQOEoNViz5Smedh/ae+csoclqfh9BEeeuqol
	 KnMOWxXlYZVKZggvmK4Dd/6N4sZNyT+pmwugZrPPA78yTJm45lrX02s+JTahwPRSW7WK9
	 rJEf6ssIO3irUEz1V9441Lu3359/3Cgk/3aDwjGelzI+L/Xtsp8dRY6ePAmzX1eOMCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=Oyierge5;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0A673606A31F;
	Tue, 29 Dec 2026 09:32:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A673606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=Oyierge5
Received: from [192.168.1.70] (unknown [52.172.102.219])
	by linux.microsoft.com (Postfix) with ESMTPSA id 30C3E20B7166;
	Tue, 29 Dec 2026 01:31:58 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 30C3E20B7166
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1798536722;
	bh=dMFNmjMlAP6q04M15TPLNLfusdcac/SauWxkFkL8Z2A=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Oyierge5c/DwdzgloKIUDu/Kw2/wkhct6gZsElfYQPsY8sbVPM5pgnDxX/FCVJV0Z
	 DP+ZnUt1JI+VQZlbcR9DhjuwP1/9tY9tsegU51kXAKt9AdH/OGsOvChhABReUlNOKt
	 NR2Qndb55MJQ/ZWdCf/88GXqC8xiq489FnXvKBhM=
Message-ID: <fc514791-b868-4747-a27b-fac9c3079981@linux.microsoft.com>
Date: Tue, 29 Dec 2026 15:01:59 +0530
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
Subject: Re: [PATCH] Drivers: hv: vmbus: Avoid channel_mutex deadlock during
 GPADL teardown
To: Ziyu Zhang <ziyuzhang201@gmail.com>,
 Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>,
 Dexuan Cui <decui@microsoft.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 "K . Y . Srinivasan" <kys@microsoft.com>, linux-hyperv@vger.kernel.org,
 linux-kernel@vger.kernel.org, baijiaju1990@gmail.com
References: <20261229051722.47042-1-ziyuzhang201@gmail.com>
Content-Language: en-US
From: Naman Jain <namjain@linux.microsoft.com>
In-Reply-To: <20261229051722.47042-1-ziyuzhang201@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/29/2026 10:47 AM, Ziyu Zhang wrote:
> vmbus_disconnect_ring() holds channel_mutex while waiting for
> CHANNELMSG_GPADL_TORNDOWN. If the host rescinds the channel instead,
> vmbus_rescind_cleanup() must wake the waiter, but the rescind handler
> first needs channel_mutex, resulting in a deadlock:
> 
>    vmbus_disconnect_ring           vmbus_onoffer_rescind
>    ---------------------           ---------------------
>    mutex_lock(&channel_mutex)
>    vmbus_close_internal()
>      vmbus_teardown_gpadl()
>        wait_for_completion(
>            &info->waitevent)
>                                    mutex_lock(&channel_mutex) /* blocks */
>                                    ...
>                                    vmbus_rescind_cleanup()    /* never */
> 
> send_modifychannel_with_ack() already drops channel_mutex across its
> wait on info->waitevent for the same reason.
> 
> Add CHANNEL_CLOSING_STATE and set channel->state to it before sending
> Drop channel_mutex around vmbus_teardown_gpadl(). Introduce
> CHANNEL_CLOSING_STATE to prevent CPU reassignment and concurrent
> sub-channel removal while the mutex is dropped. Wait for any
> in-progress sub-channel rescind before finishing close, and use
> complete_all() to allow repeated waits on rescind_event.
> 
> Fixes: 192b2d78722f ("Drivers: hv: vmbus: Fix bugs in rescind handling")
> Signed-off-by: Ziyu Zhang <ziyuzhang201@gmail.com>

Hi,
Please check [1] as this has similar fixes you are proposing here. You
can also test this and share your feedback on the thread.

[1]: 
https://lore.kernel.org/linux-hyperv/20261222125904.95118-1-ernis@linux.microsoft.com/ 


Regards,
Naman

