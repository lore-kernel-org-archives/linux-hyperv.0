Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797931450;
	b=zC/tpkavSnAm7c5fjIYDQ60oWxyGptR1u3BTFj7af8VLO7KZtoDUIgBT3kG7n/RVoVEa
	 wXijy8hPYUL93wJ36RuB9brnxi/D5t/05CB4byfiQqKtYCtL3s29Un6xFZNv0p/Vpy39H
	 gR6DggDbkmk0Iz6sH1ihYoCkUaQxYXUYZOzheloyHEipN32pxrnlLSRZx3bmlcZJl8Qbc
	 pqvBgeEePkqR6CA9g+7HIQ/cVSDvcKC1ylWu6gKx0oQZHEdJ9QsmNZ3hlryxFZ7AKdE00
	 xksGlWycK6cvgqpL0QGfTLt3nZcAQqiEK84ur7kCG7E9HbXayuAx+bHf/Kj6jtuvywA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797931450;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=bjvbFQSVhDEqR5K64BoXyZFfbKsScNl/GuEGQVAQnkM=;
	b=03rDXOAScpKPhG6BV1Bfcki1q/LXJrF4c/1djJHnVE6hMpoPguT15QaofimOlM7AWDOZ
	 bgjUvLTKjDeTQUnsHMpoHtDih9XOM4spiI3oxm8yoJFuZrMEtp26ZCjIyyt5Jt8j1AB5r
	 b2pCEKKBl6QSLO/scFVbmoe5NgGIVRt27/PU7hi7tuQk7j2PBafBAChRh2FbugILHepHS
	 KmZy73Zvmtt2qeJcdmxXtfarGIxeErSDqcHCoQObxYXb6tjr1GYdp+XVX80PDtb3XIxmp
	 7DQkQhc/JdRi3L4WN97fWKnA0gfMHrHjv7sBefpDPhV3FhKjTbDIeZvTBd0AkKdFtKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=ovpP+xWX;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 56BF7606A686;
	Tue, 22 Dec 2026 09:24:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56BF7606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=ovpP+xWX
Received: from [10.26.7.43] (unknown [4.213.232.21])
	by linux.microsoft.com (Postfix) with ESMTPSA id BB7E820B7167;
	Tue, 22 Dec 2026 01:24:07 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com BB7E820B7167
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797931449;
	bh=bjvbFQSVhDEqR5K64BoXyZFfbKsScNl/GuEGQVAQnkM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=ovpP+xWXzdqo265/s8OGkPOhXI98v8ICSdGw/y8NUc2r9RdqnUW7n9RgVYRjdwegf
	 Ah1Q7j24iQtLfQ3I7PKP16hfCaNY1U/yaoNKEOeG8+GZTx86J220JfoDn5V3RM0c4q
	 7uRS/EWBwhTRnt+KfGVvS8apystqDTch04Ee9TGo=
Message-ID: <81d8a320-7238-4b10-8ba8-99139d783b3c@linux.microsoft.com>
Date: Tue, 22 Dec 2026 14:54:05 +0530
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
Subject: Re: [PATCH] hv_balloon: Disable the channel callback while removing
 the device
To: Yuho Choi <oss.patchbox@gmail.com>, Haiyang Zhang
 <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>,
 Dexuan Cui <decui@microsoft.com>
Cc: Michael Kelley <mhklinux@outlook.com>, linux-hyperv@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261222021952.1156521-2-oss.patchbox@gmail.com>
Content-Language: en-US
From: Sahil Chandna <sahilchandna@linux.microsoft.com>
In-Reply-To: <20261222021952.1156521-2-oss.patchbox@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 22-12-2026 07:45, Yuho Choi wrote:
> balloon_remove() cancels the balloon and hot-add work before it closes
> the channel, so a host message that arrives in between queues the work
> again. The work then runs while remove frees the hot-add regions, and
> it sends its reply on the closed channel.
> 
> Disable the channel tasklet around the cancel and the close, as
> balloon_suspend() already does.
> 
> Fixes: c51af826cf06 ("Drivers: hv: balloon: Execute hot-add code in a separate context")
> Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
> ---
> Compile-tested only: make W=1 drivers/hv/hv_balloon.o on hyperv-fixes
> 93204efc930b (x86_64), no new warnings.
> 
>  drivers/hv/hv_balloon.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/hv/hv_balloon.c b/drivers/hv/hv_balloon.c
> index 39c1b793a893..1f4ba43767f9 100644
> --- a/drivers/hv/hv_balloon.c
> +++ b/drivers/hv/hv_balloon.c
> @@ -2017,6 +2017,8 @@ static void balloon_remove(struct hv_device *dev)
>  
>  	hv_balloon_debugfs_exit(dm);
>  
> +	tasklet_disable(&dev->channel->callback_event);
> +
>  	cancel_work_sync(&dm->balloon_wrk.wrk);
>  	cancel_work_sync(&dm->ha_wrk.wrk);
>  
> @@ -2036,6 +2038,8 @@ static void balloon_remove(struct hv_device *dev)
>  #endif
>  	}
>  
> +	tasklet_enable(&dev->channel->callback_event);
> +
>  	guard(spinlock_irqsave)(&dm_device.ha_lock);
>  	list_for_each_entry_safe(has, tmp, &dm->ha_region_list, list) {
>  		list_for_each_entry_safe(gap, tmp_gap, &has->gap_list, list) {
> 
Thanks for the patch. The Sashiko's review comment seems valid, a
simpler approach could be using disable_work_sync here instead to avoid
queuing more work ?

diff --git a/drivers/hv/hv_balloon.c b/drivers/hv/hv_balloon.c
index 39c1b793a893..17d8106b796b 100644
--- a/drivers/hv/hv_balloon.c
+++ b/drivers/hv/hv_balloon.c
@@ -2017,8 +2017,8 @@ static void balloon_remove(struct hv_device *dev)

        hv_balloon_debugfs_exit(dm);

-       cancel_work_sync(&dm->balloon_wrk.wrk);
-       cancel_work_sync(&dm->ha_wrk.wrk);
+       disable_work_sync(&dm->balloon_wrk.wrk);
+       disable_work_sync(&dm->ha_wrk.wrk);

Regards,
Sahil

> base-commit: 93204efc930bd7e1d6c4ac323e77b7d1bd856023

