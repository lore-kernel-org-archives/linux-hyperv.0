Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796777059;
	b=VKlDErfYXZfslHHW0LTlz2QO5ukk+MlFU24nGK6cnvqDrclYWAWi12FdRwK15XVsbxk4
	 B/70F1jh07oEcebYRszd/Bh3cqy9TeUO41ncAfYa7gr8xuYbdfylWMWqJjRNBEZbS2kpN
	 tr8t1nkaMMioOGnJCtrzAYHeSJ1mmEPjBk2mdxiYexZWygPBNEY5roFGXJIQIC8khuEPj
	 Qh2L4xqS7hWjaIUVq+1QA5Bglq9T++/QoknYesuuf1hzIUsMnjxkrmb2LicRVG2pgfXR2
	 AYM8ZmduouX1Gc0OvC/31kUBvJQ463aisgBOdcaGV/lLMBbwP9U4p2JkxF4HzxQIFxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777059;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=Y1qSQAuaezTzRDyX6ApxihaBFic94VUbRaQHH5NnaD8=;
	b=E5SGr7LzaE7TldB4oeElqhBXWDUhra1E5P0Ork8r67D7hy27dKuPDgBD99hYI6LrR53D
	 MOHtPJ6Ao5HgA6CXQYpFvqpuN23V6cNg9V76YuY1HUeahjPCaKxkKnm5R2ULsuwPjIR8O
	 jJP8SkeI1J7DD5h+YG4/8nUi/M+F7C5YG7yI0dQLuWVKcCkZRfL7SacxkgJ1a/FOSwlAN
	 74oFV8rpGUDP7Bn9C603AvgOOrq9/Vr28LxOYB3JvoWK4k8HhLbz+03kbX+xyDFXvchjU
	 dxXUi0UVbuKn6TTTTCENuYxAhh9aMBeW2EtZuczfPH9kF3xMd9RYjNKisDR5gKZ5hXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=IzxMvX2D;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0F44D606A31D;
	Wed,  9 Dec 2026 00:44:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F44D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=IzxMvX2D
Received: from [192.168.0.88] (192-184-212-33.fiber.dynamic.sonic.net [192.184.212.33])
	by linux.microsoft.com (Postfix) with ESMTPSA id 7AE6C20B717A;
	Tue,  8 Dec 2026 16:44:15 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 7AE6C20B717A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796777055;
	bh=Y1qSQAuaezTzRDyX6ApxihaBFic94VUbRaQHH5NnaD8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=IzxMvX2DKo+eltb4f1qrWBq91vSxRu8NCD0/YziOuRdf3W/bSERmALPGxrU/WfA+E
	 5nBYpUMFOwFo4OhvXv/CdK0y16KGLu0x1AIDzr1ingMYgiOJvLKe1gggzj4tS7j/zF
	 W5SKgg/hMUfwP9WeRV18NjMmxvKf8z8pZwXlTxss=
Message-ID: <d49e7782-148e-2333-42e5-e86f1ff68ed3@linux.microsoft.com>
Date: Tue, 8 Dec 2026 16:44:17 -0800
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
Subject: Re: [PATCH] mshv: Do not map mmio in map user memory ioctl
Content-Language: en-US
To: Michael Kelley <mhklinux@outlook.com>,
 "linux-hyperv@vger.kernel.org" <linux-hyperv@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Cc: "haiyangz@microsoft.com" <haiyangz@microsoft.com>,
 "wei.liu@kernel.org" <wei.liu@kernel.org>,
 "decui@microsoft.com" <decui@microsoft.com>
References: <20261113031343.896489-1-mrathor@linux.microsoft.com>
 <MN2PR02MB6863AD86B89C4055793E6724D4452@MN2PR02MB6863.namprd02.prod.outlook.com>
 <e66367e8-b6d0-b9f2-6e0a-691790c99d27@linux.microsoft.com>
 <MN2PR02MB68632163465175C59D280B2ED4562@MN2PR02MB6863.namprd02.prod.outlook.com>
From: Mukesh R <mrathor@linux.microsoft.com>
In-Reply-To: <MN2PR02MB68632163465175C59D280B2ED4562@MN2PR02MB6863.namprd02.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/8/26 10:29, Michael Kelley wrote:
> From: Mukesh R <mrathor@linux.microsoft.com> Sent: Monday, November 23, 2026 5:14 PM
>>
>> On 11/22/26 20:42, Michael Kelley wrote:
>>> From: Mukesh R <mrathor@linux.microsoft.com> Sent: Thursday, November 12, 2026 7:14 PM
>>>>
>>>> Currently, mshv_map_user_memory() snoops into vma to get the mmio
>>>> pfn via vm_pgoff. The mmio pfn is no longer stored there and will
>>>
>>> Did you identify a specific commit that changed how the mmio pfn
>>> is stored? Given that the issue fixed by this patch causes a system
>>> crash, it seems like this patch should have a Fixes: tag so it can
>>> be backported.
>>
>> No, because that didn't break it, it was never supposed to be that
>> way. vfio folks strongly rejected anyone outside the vfio driver
>> snooping into it, but the code to do that here un-intentionally got in
>> via initial big driver checkin. The change in vfio happened somewhere
>> after 6.6, but like i said, our lookup was illegit to begin with.
> 
> Apologies for the late follow-up. Your commit message says
> that the issue "will cause the system to crash." Does that not
> warrant a Fixes: tag for the initial big driver checkin so that
> this patch will be backported? Or are the circumstances such
> that the crash doesn't happen in practice (maybe because the
> VMM never maps MMIO using this ioctl)? Some explanation
> for dealing with (or not dealing with) the crash seems warranted.

No worries, thanks for the follow up.

No issue adding Fixes: tag for the initial big driver. I
wasn't sure if that would be ok since it was the big initial
checkin. Will send V1 with Fixes: tag.

Thanks,
-Mukesh


> Michael
> 
>>
>>> Is the mmio pfn now stored someplace else that is accessible?
>>> I'm wondering if this patch is a temporary band-aid to prevent the
>>> crash, with upfront mapping of MMIO space coming back again
>>> later via a more complex/more complete fix.
>>
>> It is stored differently, but the patch to make the lookup vfio
>> function public was rejected. Instead, i suppose we will do what
>> kvm does which is look up via user address. That will all be
>> part of upcoming "guest pci-passthru using iommufd" patches....
>>
>>>> cause the system to crash. Moreover, it is not legit to obtain
>>>> mmio pfn via that method. So, remove upfront mmio mappings, just
>>>> create region and do basic checks. The mmio entries will be populated
>>>> on demand during intercepts in future.
>>>>
>>>> Signed-off-by: Mukesh R <mrathor@linux.microsoft.com>
>>>> ---
>>>>    drivers/hv/mshv_root.h         |  1 -
>>>>    drivers/hv/mshv_root_hv_call.c | 15 ---------------
>>>>    drivers/hv/mshv_root_main.c    | 28 +++++++++++-----------------
>>>>    3 files changed, 11 insertions(+), 33 deletions(-)
>>>>

