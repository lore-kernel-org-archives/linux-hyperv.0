Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577968;
	b=VW7xIilu8sFTnOQPw/U13R5VpD5HzR6eozQNFmfKQtjepFR7rlv+ezChdEqM26iyfMlZ
	 pPFiJb/HTuvGiwFpA/P3ObuA3BpuuKZtjTYUMssYZ/oGlU8Nt3IqUVvgl2touhq6Jq6CB
	 etIKxrj/35bWW3F8xyDU/Jkv98MELDinVrbQ5llX8JSRQ414FSi/nsaP6ZDO8TMLUK2p+
	 Swwt8aE7p6xkQp4T0f34xSH3rJxtRYKT5NCeoyy3cDH+KlGd+nP6Kh35J//RMPWprsxpn
	 WbUUVSNfySRUZ8h4YQO/mXgAnbmhob4pWQda3WKdldiPi7TVWGiw0RFk+wXaYo1EQIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577968;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=NULt/50PboPfUJaGCHcrNngzygHIL+9YjwDbOYaUd64=;
	b=ZRVc2oLt16Q1MP+b5vt3CF6oSaJ/pyo9C/FWDVkhhPJps8fWdQCAWN7SDcAQSPO9wDip
	 epARmh0qbZLSXgkyXjaF3xQ5R2mFQxtDwtNMLTsdGhapopklW/0SLqlQWIA7hSFb3DHVU
	 SEg4UOm1gFqXtW7+fQzYvBMQOP8IZcp5Pbw4vm6P/NBdrj5tR5qORkHmRseKnbXf7MbX5
	 bRjhUSrdvFSFoX0+LkWVgM90TQopuiXHbSTR2vK1kSbI+GXfekudeHBZ2ZMBAYCapC/nR
	 K4xWftFS7cJFs33bWSZFbIQiSzplDl4sBMNyxOJ3ESpo+bgSy/xBmIyapMIPbWK3FiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=UVg8Azt7;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 39D16606A32D;
	Fri, 18 Dec 2026 07:12:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39D16606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=UVg8Azt7
Received: from [192.168.1.70] (unknown [52.172.102.253])
	by linux.microsoft.com (Postfix) with ESMTPSA id 6795F20B716E;
	Thu, 17 Dec 2026 23:12:45 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 6795F20B716E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797577967;
	bh=NULt/50PboPfUJaGCHcrNngzygHIL+9YjwDbOYaUd64=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=UVg8Azt7T/47TMTureEgS4FGtnlI1mmuJqxR1DOuPcsYZHf4lvwYowPQF4ukIQ88s
	 I8ln+ysb5m8xlKHOO9QWZCGNd37DoG9uA8IiHi8z+j5GZpqoF2J4jy8Qxag5Ov+scQ
	 QUWfcykpRgW8KOVfeuKzZ5aneLbudci13bRLEe9I=
Message-ID: <d0c7005b-e6f5-4810-9a14-e9aff70847bf@linux.microsoft.com>
Date: Fri, 18 Dec 2026 12:42:40 +0530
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
Subject: Re: [PATCH] MAINTAINERS: Add more Hyper-V maintainers
To: wei.liu@kernel.org, Linux on Hyper-V List <linux-hyperv@vger.kernel.org>
Cc: Allen Pais <apais@linux.microsoft.com>, Hamza Mahfooz <hamza@kernel.org>,
 Saurabh Sengar <ssengar@linux.microsoft.com>,
 open list <linux-kernel@vger.kernel.org>
References: <20261217010404.12683-1-wei.liu@kernel.org>
Content-Language: en-US
From: Naman Jain <namjain@linux.microsoft.com>
In-Reply-To: <20261217010404.12683-1-wei.liu@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/17/2026 6:34 AM, wei.liu@kernel.org wrote:
> From: Wei Liu <wei.liu@kernel.org>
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
>   MAINTAINERS | 8 ++++++--
>   1 file changed, 6 insertions(+), 2 deletions(-)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 38fdab4554c6..d0b3680c676c 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -12440,9 +12440,13 @@ S:	Maintained
>   F:	drivers/media/i2c/hi847.c
>   
>   Hyper-V/Azure CORE AND DRIVERS
> -M:	Haiyang Zhang <haiyangz@microsoft.com>
> -M:	Wei Liu <wei.liu@kernel.org>
> +M:	Allen Pais <apais@linux.microsoft.com>
>   M:	Dexuan Cui <decui@microsoft.com>
> +M:	Haiyang Zhang <haiyangz@microsoft.com>
> +M:	Hamza Mahfooz <hamza@kernel.org>
> +M:	Naman Jain <namjain@linux.microsoft.com>
> +M:	Saurabh Sengar <ssengar@linux.microsoft.com>
> +M:	Wei Liu <wei.liu@kernel.org>
>   L:	linux-hyperv@vger.kernel.org
>   S:	Supported
>   T:	git git://git.kernel.org/pub/scm/linux/kernel/git/hyperv/linux.git

Acked-by: Naman Jain <namjain@linux.microsoft.com>

Thanks,
Naman
