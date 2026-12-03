Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796297068;
	b=NEfV5BC/gA499SFTgFy4irVMs/SV2tAImqBaANgXNRFgih2SmMDTZCWZQEKEyBfqcc7Z
	 0+l0X3WfcBVpK0G7ULiBWA5vzil1EekxZ23LHGbZJZXj8lWxOlQifh53Jc7F396MgMDkX
	 1IF45aI/rv1Qs8DhvhQu/Z2W9DTn0hSDcdNJTxU22eppbuYpuwUJGRCr/iJkkhQmjsavc
	 y2QJx9ZVO2BffEnSSCoCawO6fQ2hxveaMjD6HjY5jCnNP371ZWiMX1tL1LTbpcttpcOrc
	 KZARNBIaVb89klwMiSDOFPccG17wGJNi3VTLP6vlqK3uLWtNNUBfGcJJVDRobNyEDKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297068;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=U03P9SwD3bTXbhiJ7Ar9ALCzyZfqo/afPhKWQcG6XvI=;
	b=4iiWqZjPS2Ez3MCpy6EcM0+OX1pn7iQS6libIqC0tarFQ8/8M7Ku5UDeMp8IDHSEyL38
	 6tOYfnnnzNLd5QALUT5SrAqlbA7eOO4vYDLYFZrTPR2qnWYw1waDWQnb6KjZu6Hsb4mXT
	 H/t1fOemAKYh7jicmgMOwwlvDLS4kdDoL0GUjhxwmDiOeej0rmIIU5o1JFNMI1gJ1Cyt5
	 2JekTsk0BcIZX7RW8koOk+l0XsiNY/eaOgZJr+3fFpaRanqyEdO3MOqFHU6fwHF3JoWTq
	 Z7oLEP/vIWYRGoDMu0u5UDfF5W1YkBk6Bn9CBF9aVJJdn2EWSNbF9b5Qkh6hVUb8B3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=rnjYg94o;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5BC4B606A32C
	for <linux-hyperv@vger.kernel.org>; Thu,  3 Dec 2026 11:24:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BC4B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=rnjYg94o
Received: from [192.168.1.70] (unknown [52.172.102.187])
	by linux.microsoft.com (Postfix) with ESMTPSA id D1A5F20B7166;
	Thu,  3 Dec 2026 03:24:19 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com D1A5F20B7166
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796297060;
	bh=U03P9SwD3bTXbhiJ7Ar9ALCzyZfqo/afPhKWQcG6XvI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=rnjYg94oQdvBkzi4G1zpfe5PNb9kYZP47ixco4v5qZTnsQwLUhc+bJjyGBENlbwyQ
	 XJZo6f/Vn9bUAbgUmaksK6q2FJgD6c34wrLFs6zeym9sX3Q1bs0RzxTEB4cYYp9/vK
	 JWbgarrffGnyxICKP7QUIjZ5bMYdflnotsSscidg=
Message-ID: <0a87db79-ea96-4942-a86c-3d7e43e01793@linux.microsoft.com>
Date: Thu, 3 Dec 2026 16:54:18 +0530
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
Subject: Re: [PATCH v2] mshv_vtl: Add a per-CPU transition statistics ioctl
To: sashiko-reviews@lists.linux.dev
Cc: linux-hyperv@vger.kernel.org
References: <20261203054302.3544702-1-namjain@linux.microsoft.com>
 <sashiko-outbox-247221@kernel.org>
Content-Language: en-US
From: Naman Jain <namjain@linux.microsoft.com>
In-Reply-To: <sashiko-outbox-247221@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/3/2026 11:38 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] mshv_vtl: raw_spinlock_t on VTL switch path causes VP stalls
>    and EAGAIN UAPI
> - [Medium] mshv_vtl: unaligned per-CPU mshv_vtl_cpu_stats causes
>    cacheline false sharing
> --

I am going to resolve these two review comments, and add a couple more
changes and send it as v3.

Regards,
Naman

