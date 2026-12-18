Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564807;
	b=cX0SIdeCcfSuV2Y9HQrKafLwdcnloQyrB316UfwTJbf7CqmxZSDMlACBYgrIsF6YWCsw
	 Qk+5UoMfNTTp23Y/WKOrEy4te2IPvTyhTli3Yz55EmlxzRtLcFkjIltrSXKTCJSaRLLIC
	 PrLDDFFi73duh4H/zuthEz0aoVdfj1LiZ0LtawMNUKOaZZBV/01DQSt9GAQD6969+2UOU
	 A26eJE64vXILG9bQAWY6jAZ1o3agNLDAfGse44mivS7S56BHT2VdzdBiblksQmTK4iit7
	 bJBr8obbelrOS0PlabCdvNkORaHvqzUALc/z9VLxa8kz1OR8o8SUddtD5NaTmbYheIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564807;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Spam-Status:X-Spam-Checker-Version;
	bh=b2tVSJHAMSb169w9hu9rq2b5PgLQPzW1Kh0MB3qwqgA=;
	b=FE62tnO1Rq6jPtCrf9XKkoOE1zEOni2GDw5z7t2P3aVuwlXUqNar7CGfa2QVPh5yl4aJ
	 UTKbvrHoPpu3b1OGL2b6wnZHbFkdqSEcw2+ZPg+60A7hNV7AtvcZaY2umxhY+oQz9HjbF
	 hURNqzl3lbIWOW1/PAjX6cQzOTfU6QwpDMID81YNdlp7uorX8fH8NqzKx6gLrmFMkEERc
	 /pkO3vbN+hHwQhVge0urJReU7NVSPBo7mSVVXc4I0nGoHwrZAYItMxpqheFOAIejYON/y
	 VIqHFUZaHUhptqlEqQCPXnBkoH5GnUGvOgMfUheDkAX0Ae7uwc6BxSoggYH6xA14VHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=Jb+oCne2;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8980C606A31D;
	Fri, 18 Dec 2026 03:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8980C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=Jb+oCne2
Received: from MacBookAir.lan (unknown [4.194.122.162])
	by linux.microsoft.com (Postfix) with ESMTPSA id 720C820B716A;
	Thu, 17 Dec 2026 19:33:18 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 720C820B716A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797564801;
	bh=b2tVSJHAMSb169w9hu9rq2b5PgLQPzW1Kh0MB3qwqgA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Jb+oCne2PpMpeMkPXYjt5Kd1Bn4hdwUrj1vEBUL/8TMgxixiOFKRgwGBxab+24E+d
	 feyzlhqQ5TnPUy+rRzfgyWv45oCDcbvHXpnmhLc2492pVV1dfrOE8Qwb7MAIpWtmOv
	 GzfKXq3eI6+YMDWBy20XyCoIwKC6Cxjjvoe51QnY=
Date: Thu, 17 Dec 2026 20:33:08 -0700
From: Allen Pais <apais@linux.microsoft.com>
To: wei.liu@kernel.org
Cc: Linux on Hyper-V List <linux-hyperv@vger.kernel.org>, 
	Hamza Mahfooz <hamza@kernel.org>, Naman Jain <namjain@linux.microsoft.com>, 
	Saurabh Sengar <ssengar@linux.microsoft.com>, open list <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] MAINTAINERS: Add more Hyper-V maintainers
Message-ID: <aySpTVtSyrcZ1xhh@MacBookAir.lan>
References: <20261217010404.12683-1-wei.liu@kernel.org>
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217010404.12683-1-wei.liu@kernel.org>

> 
> Sort the list alphabetically while at it.
> 
> Signed-off-by: Wei Liu <wei.liu@kernel.org>
> ---
> Cc: Allen Pais <apais@linux.microsoft.com>
> Cc: Hamza Mahfooz <hamza@kernel.org>
> Cc: Naman Jain <namjain@linux.microsoft.com>
> Cc: Saurabh Sengar <ssengar@linux.microsoft.com>
> ---
>  MAINTAINERS | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)

Acked-by: Allen Pais <apais@linux.microsoft.com>

> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 38fdab4554c6..d0b3680c676c 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -12440,9 +12440,13 @@ S:	Maintained
>  F:	drivers/media/i2c/hi847.c
>  
>  Hyper-V/Azure CORE AND DRIVERS
> -M:	Haiyang Zhang <haiyangz@microsoft.com>
> -M:	Wei Liu <wei.liu@kernel.org>
> +M:	Allen Pais <apais@linux.microsoft.com>
>  M:	Dexuan Cui <decui@microsoft.com>
> +M:	Haiyang Zhang <haiyangz@microsoft.com>
> +M:	Hamza Mahfooz <hamza@kernel.org>
> +M:	Naman Jain <namjain@linux.microsoft.com>
> +M:	Saurabh Sengar <ssengar@linux.microsoft.com>
> +M:	Wei Liu <wei.liu@kernel.org>
>  L:	linux-hyperv@vger.kernel.org
>  S:	Supported
>  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/hyperv/linux.git
> -- 
> 2.53.0
