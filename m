Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797888219;
	b=ma5Z77mkazrfdNiM2ueY9MIVC/iqjlYAwHD5jP/qW9P/xxk2Ms1kQTRl7/aJfOB5mOzQ
	 EKEXmU3C6HB1/yVk+2kzpRmgh5+x8jTafaCOSurwAuHIuCUcPn6XREeXk6rB5HrhC7mFp
	 RpmNzdrZHz1+jG7JYxnEYo3hFGucaFJx/bg2CmBuEaHuJqFlZGlgAHRc05qWirVF6/OFc
	 mQu/qoom6kMX0E3dmUwLy4p6mO3SJr7i+uX1QvS2O2jKeQzsSQ6mlRJeBGabSXlrwFJcn
	 XRsd2UiqQBrBsDjmmgur/9UXLdvewN2LaqlVueWlM0EUVxN64z21MrTgGrrhjAp+iqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797888219;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Cc:Subject:To:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Spam-Status:X-Spam-Checker-Version;
	bh=knrT4VZER+4aOt5YWI/FKC7+QP/4AH/KtFrSDOOT/ds=;
	b=v80NG+33QuLoemGTsiMV2l51nWi5AwujZjjeqET/ZkJjWkgD/DJOBBwVeZIXckQ300B8
	 I2NYn2LQVEb4CKLmwZ8tRV+Fs8+6bBYA3B1xBrYW9XtmfwD0JV0qcwegQD6r+JrCJao0w
	 FMK7EyecYct3h5H6EFe3Q6vjiBiiX1dQnjvYK2zvfdrxAPUuS1Mpgqp0RX7q55y26Tq0I
	 n+ca5629VA7GWOfgfFhUFma1BPsgzV/g3xsl3MOgfgNx9OaUF+DKo6Q7TyejgXvnkAfYt
	 O7vazGqQqU0Xv7ZVlk+fDrKaEpFaB0iqDm+TgarlPrD6HrZO2BugByG6xZMx05GNS/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=FMeKgZVT;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 58B8D606A31A;
	Mon, 21 Dec 2026 21:23:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58B8D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=FMeKgZVT
Received: from [192.168.166.159] (unknown [4.194.122.170])
	by linux.microsoft.com (Postfix) with ESMTPSA id BF01020B7166;
	Mon, 21 Dec 2026 13:23:26 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com BF01020B7166
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797888210;
	bh=knrT4VZER+4aOt5YWI/FKC7+QP/4AH/KtFrSDOOT/ds=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To:From;
	b=FMeKgZVToVdQdhMV9/Hax9/pr/ZIHy0nmLMNEJmfOkp/3bMPzr+P6UphF7E742Kfo
	 fDVNf35FeAfstv1LZh9JSIqJG02quKgQl4sW2JWWR5lkTlJ5VwsXlKg5Wn4Ld8rPgE
	 kbryHjdZ0SyXj/9hnIWapx/mFwd/1fPLf6AbjkAg=
Message-ID: <d3422512-cd8d-4897-8b35-b1be07a74404@linux.microsoft.com>
Date: Mon, 21 Dec 2026 13:23:26 -0800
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
Cc: Kameron Carr <kameroncarr@linux.microsoft.com>,
 easwar.hariharan@linux.microsoft.com,
 "linux-hyperv@vger.kernel.org" <linux-hyperv@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 Mukesh R <mrathor@linux.microsoft.com>,
 "haiyangz@microsoft.com" <haiyangz@microsoft.com>,
 "wei.liu@kernel.org" <wei.liu@kernel.org>,
 "decui@microsoft.com" <decui@microsoft.com>
Subject: Re: [PATCH] Drivers: hv: Remove loop from hv_do_rep_hypercall_ex()
To: Michael Kelley <mhklinux@outlook.com>
References: <20261216224047.1992027-1-mrathor@linux.microsoft.com>
 <4c01de33-5088-47bb-967d-5bbf66254a9c@linux.microsoft.com>
 <a700976e-22db-4b98-a4d6-0cd62cd50d61@linux.microsoft.com>
 <MN2PR02MB6863F52D2EA4CACA4B5951C9D45B2@MN2PR02MB6863.namprd02.prod.outlook.com>
From: Easwar Hariharan <easwar.hariharan@linux.microsoft.com>
Content-Language: en-US
In-Reply-To: <MN2PR02MB6863F52D2EA4CACA4B5951C9D45B2@MN2PR02MB6863.namprd02.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/19/2026 10:01, Michael Kelley wrote:
> From: Kameron Carr <kameroncarr@linux.microsoft.com> Sent: Wednesday, December 16, 2026 3:28 PM
>>
>> On 12/16/2026 2:53 PM, Easwar Hariharan wrote:
>>> On 12/16/2026 14:40, Mukesh R wrote:
>>>> While a rep hypercall on HW confidential VMs (aka CVMs) returns back when
>>>> timeouts occur, on regular VMs it returns only on success or failure. Upon
>>>> success, the rep comp is guaranteed to be same as the rep count.
>>>> So remove the unnecessary loop. Since, historically a loop has always
>>>> existed for the repeat hypercalls, add a WARN() to catch any issues.
>>>>
>>>> Also, nmi intervals are rather large, in seconds. Any hypercall that
>>>> is stuck for that long is unacceptable. Remove touch_nmi_watchdog()
>>>> to catch such bugs.
>>>
>>> What bugs are we trying to catch here? That exist in the hypervisor? If so,
>>> I'm not sure we should upstream that change and worsen the guest experience
>>> with WARNs to help improve the hypervisor. That part of the change, at least,
>>> should remain in a testing patch out-of-tree in some sort of CI branch to catch
>>> hypervisor perf regressions, IMHO.
>>>
>>
>> I believe this patch is a result of conversations with Michael
>> Kelley[1].
>>
>> The primary motivation is to remove the duplicated loop logic from the
>> handling of hypercall timeouts on CVMs[2], not to catch bugs.
>>
>> We are essentially moving the loop logic, so this code is already being
>> touched. I think Mukesh provides a good reason why
>> `touch_nmi_watchdog()` is not worth keeping.
>>
>> As for the WARN(), your question of what bugs we are trying to catch is
>> worth considering.
>>
> 
> I'd advocate for having the WARN(). The reason is that the retry loop
> being removed by this patch has been present since very early on. The
> Hypercall Continuation mechanism (described in the TLFS) should ensure
> that the hypercall doesn't return success unless reps completed is equal
> to the originally requested rep count. But for some reason, the looping
> was implemented when rep hypercalls were first supported, and we
> haven't been able to determine why. Was there a bug in Hyper-V
> that the looping transparently covered? The WARN provides
> an alert in such a case so that the situation can be cleanly diagnosed.
> Callers aren't prepared to have the rep hypercall return success when
> all reps have not been completed, so an explicit warning is appropriate.
> 
> Michael

Wouldn't the usual approach here be to then fix the callers to handle when
all requested reps have not been completed? I'll lay out my concern plainly,
panic_on_warn sysctl combined with customer VMs on Azure that watch journals
for changes will make this added WARN, without having fixed the callers,
result in unnecessary crashes and livesite cases. Yes, I understand I'm
advocating for essentially the same kind of papering over the hypothetical
Hyper-V bug that the loop did, except 1 level up, but I don't see how we can
avoid the avalanche of livesite cases if we just add the WARN as-is in this patch.

Thanks,
Easwar (he/him)
