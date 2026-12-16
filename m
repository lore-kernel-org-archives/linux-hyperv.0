Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461618;
	b=hfHABa7Q4OgIgUPttb1z5eL5cZ6qZe23ypjT79ZgT1wQN1dq3YfrF4BTyxDTZJXOq+XH
	 VCSShxH4oI+LVmMQRxh853gPTXMaI/x8kuxmZwL1mPRObmhlsc0rbyc8vlV0QXxQVbadB
	 m9YV7FyNONRmlNdGVgjYs2nGkySC+PJHfIq0I1t+2iskZyU/fO8ks9nzVeQwy6b9VySIB
	 Bf+d27vXboEpGWvdVumvniMEXbL8oSTtnNkoHtqMyRKA7+ACuXhdEHT8OYlZ6BgFxgKq7
	 pJgqw27kIhKBfPkW2HuZ++AnrJo3qVBu9X4YExQZKG3e7MJegFWrFz2SbAoRoZcyOSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461618;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Cc:Subject:To:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Spam-Status:X-Spam-Checker-Version;
	bh=49jGte+3T6A+lqd2p5SuRwch5nQj8J25F3sv9XfU0k8=;
	b=fEv4ID1+DAE55ZFoD4Zk3Jblh60nAHjSP8cT1zkutPUvNdT8FsLl6z58CkdRASfqyhR/
	 2h3E8hr6zBSi66nTZlooGxPld+iaHT9Q8Zy+6Pdwl9Sv+eH9tyQpj4C3ByS7z6IuRGAC6
	 /A/zLVfxukjdkHmBkHHnYqnbp59M6rBH8XPFeyu/uToD4TSapaGlC126nHbB0NfI2sFmQ
	 9xixbvFIGA6xyyWDbAy6OstYxDYWfajfxpDfxMdejXFkrR6YF00pChOTZz2gV9CmmUtzR
	 LNg5XzFzTODnVkRCwYaKex2V8cZBygTcbtifZz/6HTpdvcYSYQCEp/UjDcDd7RmZJ6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=PaozDaES;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 832DB606A31D;
	Wed, 16 Dec 2026 22:53:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 832DB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=PaozDaES
Received: from [100.64.129.44] (unknown [40.65.108.177])
	by linux.microsoft.com (Postfix) with ESMTPSA id 1C4B720B7169;
	Wed, 16 Dec 2026 14:53:37 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 1C4B720B7169
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797461617;
	bh=49jGte+3T6A+lqd2p5SuRwch5nQj8J25F3sv9XfU0k8=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To:From;
	b=PaozDaESfrxl4BsXKOxZcd68I5tFBNmHqGTk2RvLqZpX4FAK9VhVU6l+OJG5QFoK3
	 B7jAitepnloTLz7PV92PZVzQavAXFpM2+3bpzimySGgqVkUi5ZZhnh+b46VFR94Ct5
	 EuuDHE4tT47HrvWS6VpcmqL80nU0bxFICorpKGo8=
Message-ID: <4c01de33-5088-47bb-967d-5bbf66254a9c@linux.microsoft.com>
Date: Wed, 16 Dec 2026 14:53:37 -0800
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
Cc: linux-hyperv@vger.kernel.org, linux-kernel@vger.kernel.org,
 easwar.hariharan@linux.microsoft.com, haiyangz@microsoft.com,
 wei.liu@kernel.org, decui@microsoft.com, mhkelley58@gmail.com,
 kameroncarr@linux.microsoft.com
Subject: Re: [PATCH] Drivers: hv: Remove loop from hv_do_rep_hypercall_ex()
To: Mukesh R <mrathor@linux.microsoft.com>
References: <20261216224047.1992027-1-mrathor@linux.microsoft.com>
From: Easwar Hariharan <easwar.hariharan@linux.microsoft.com>
Content-Language: en-US
In-Reply-To: <20261216224047.1992027-1-mrathor@linux.microsoft.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/2026 14:40, Mukesh R wrote:
> While a rep hypercall on HW confidential VMs (aka CVMs) returns back when
> timeouts occur, on regular VMs it returns only on success or failure. Upon
> success, the rep comp is guaranteed to be same as the rep count.
> So remove the unnecessary loop. Since, historically a loop has always
> existed for the repeat hypercalls, add a WARN() to catch any issues.
> 
> Also, nmi intervals are rather large, in seconds. Any hypercall that
> is stuck for that long is unacceptable. Remove touch_nmi_watchdog()
> to catch such bugs.

What bugs are we trying to catch here? That exist in the hypervisor? If so,
I'm not sure we should upstream that change and worsen the guest experience
with WARNs to help improve the hypervisor. That part of the change, at least,
should remain in a testing patch out-of-tree in some sort of CI branch to catch
hypervisor perf regressions, IMHO. 

My 2c, I'll let Michael et al with more experience comment on it.

<snip>

Thanks,
Easwar (he/him)

