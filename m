Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798345880;
	b=tlp2ZfuRv+eRBGMaDlyyu8BBu0tRnw1ydVyhNlnpahau+5bxHn04OdxlHMKwxsW+4uYD
	 gkjHtBrzT2mzykfg6CnRzCKKlWo169NNXZ95hJgomeRjJsAi2P1+v6aXpJjL00/eJSFVN
	 D6Zfe1Vfaf5c5eNgs+t/T8NVrMi6gvaYYhkCJye3DLiXGJ2AhTuTVLxzu/TxjpBgJikh0
	 0waHO9L6djlTbXxPmetoNLLG79Wv5ASSxRJMI4Bzh8ZPTli1+z9r+G5GKssp7Ak6HBUti
	 PhDQHewKx/9rLYYUThTU9fVtpRLlwmXiOa2daPYFjVgV+vipVHl12L7l/SmirEBZoew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798345880;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Cc:Subject:To:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Spam-Status:X-Spam-Checker-Version;
	bh=0/CpeTsT522+lAa5cnTa6UpPpcAKqGyyxkooLkzYjPI=;
	b=zgSnHMoGDowW6VU5kdNK+hqSi4QxXlKyZcQR6hMosJCLAudg5An8yFQdLoDblntCAGYH
	 cuGH/NUi3WTow0axSJMotOMTSl8qRyHTW6gGY/wna0TNWVxgfeEzWDIIFX1NeGnCKE1ZC
	 WJaAfbnIF1Xhx2zLAXVk4Pej1zda4YtnVYi7DhCnyDkysjODdk3Lnrfh+P4UW8dT5PPbI
	 p1YHT5fNB82nicAUVvJ2ORc9EoeLs5oCUufhGn17KrRThdVml8fui434ioGixZ0H332pt
	 XBzOvIfGzf4yuxIOrNYR/pbuBtUsSACCDw2fsNPCTLd5Ufw2mjSNUvLj6WuPA7NuFxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=qT8Tiy6r;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A9C49606A31A;
	Sun, 27 Dec 2026 04:31:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9C49606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=qT8Tiy6r
Received: from [192.168.1.72] (unknown [52.172.102.219])
	by linux.microsoft.com (Postfix) with ESMTPSA id 98C8920B7169;
	Sat, 26 Dec 2026 20:31:06 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 98C8920B7169
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1798345869;
	bh=0/CpeTsT522+lAa5cnTa6UpPpcAKqGyyxkooLkzYjPI=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To:From;
	b=qT8Tiy6rvE0Q7L66DxSIiPdUwZYZ/RuopEdFmmhLDw20lWaxeZ6nUMlxkYJGtmT7v
	 yfuT+rICdnutHtAfoaDDmV445feJ0chXZT7R0drdyWe26PytmxCS8b5mxttPpSWT+O
	 pvCIsxEGXegiu5o0z5bY5S7OQXRqK/NMK8X15MtA=
Message-ID: <9230966e-63d5-4edc-9632-3d20c79c9b22@linux.microsoft.com>
Date: Sat, 26 Dec 2026 20:31:10 -0800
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
Cc: easwar.hariharan@linux.microsoft.com,
 Kameron Carr <kameroncarr@linux.microsoft.com>,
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
 <d3422512-cd8d-4897-8b35-b1be07a74404@linux.microsoft.com>
 <MN2PR02MB6863BC0C6D4A19B6062145CED458A@MN2PR02MB6863.namprd02.prod.outlook.com>
From: Easwar Hariharan <easwar.hariharan@linux.microsoft.com>
Content-Language: en-US
In-Reply-To: <MN2PR02MB6863BC0C6D4A19B6062145CED458A@MN2PR02MB6863.namprd02.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/22/2026 08:59, Michael Kelley wrote:
> From: Easwar Hariharan <easwar.hariharan@linux.microsoft.com> Sent: Monday, December 21, 2026 1:23 PM
>>
>> On 12/19/2026 10:01, Michael Kelley wrote:
>>> From: Kameron Carr <kameroncarr@linux.microsoft.com> Sent: Wednesday, December 16, 2026 3:28 PM
>>>>
>>>> On 12/16/2026 2:53 PM, Easwar Hariharan wrote:
>>>>> On 12/16/2026 14:40, Mukesh R wrote:

<snip>

> 
> The assumption is that this new WARN will never trigger because the
> hypothetical Hyper-V bug has long since gone away. The rep hypercall code
> with the loop was originally added when the current Hyper-V version was
> 2012 (or 2012 R2). Maybe the bug was in the original Hyper-V 2008 release.
> Since Linux support on Hyper-V now requires Hyper-V 2016 or later, whatever
> bug might have existed in those older versions is presumably gone.
> 
> A more conservative approach that allows for the bug to still be around
> is to retain the loop in hv_do_rep_hypercall_ex() and just add a rate limited
> pr_warn() when the loop iterates. That's just a message, and would not
> trigger a panic due to the panic_on_warn sysctl. That kind of message would
> likely be noticed by Microsoft folks and trigger an investigation into what
> Hyper-V is doing that produces an invalid result. Then if 2 or 3 years go by
> without seeing such a message, remove the loop and use the more
> hardcore WARN. I think this kind of approach is better than requiring
> each rep hypercall call site deal with the potential for the Hyper-V bug.
> 
> It's a worthwhile discussion -- thanks for bringing it up.

The conservative approach makes more sense to me, since we aren't sure that the 
bug in older versions is actually gone. Having the pr_warn still may result in
livesite cases from customers that watch for changes in the logs if seen in the
wild, but at least those can be addressed by quick changes in the hypervisor and
a rollout, rather than having to go through an upstream patch and backport into
distros process.

Thanks,
Easwar (he/him)
