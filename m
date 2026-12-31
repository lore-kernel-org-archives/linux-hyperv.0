Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798695241;
	b=ScN3z6t79CglULHhIKvLmPBxFPjy+5VNJwFB4qf733f+uwcPSrfF8G1ADOs+WunmEwyA
	 83x9KwnUrpKbf2Gv9d8e5K+jpbhF16tLjHW91skIJHvxDk++nAfNqaLRQpjH3AL3xoOhb
	 06/8DSxCafdmF/UMS+Iw2ams6Ii4z8ev8ndOAlkq1o05Orz8Ua8m5HMEpRKjRMd8Lhp0o
	 YUEfQQHdsQ1wGPo2tUtboda9rxUa9QdwFiWw9vjC5uIZS2s39jjh/o7YR8LhHW7TDSx2G
	 D+SXX+ioyc4P5Vt5EVLs2XcugNCYv+J5OlFVZ9bBwCg6nUGW+bHUECFWSYWLuoVW0fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798695241;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=963l3LN18R2Gtow1LLcP15nWUs8cuGiuZHSLzUmZHdQ=;
	b=kG1U9Z5YSnM0nAqKhpoQCklCgtAvF22121JaO6nQecjFH0ECwnq+MLfkVQF90yOcPq5B
	 VytWVLo/4RYc8wUTfF9A3XxsNcH86HG+aOjYTkkDGAvXlBCLea/UlDa5Y4w59vpWUnPvo
	 DdH29ZW7QrzLKxMKYCktcFADOQ/6UZz4oAtBi3MkYOvOeYDTxDrCyCzWODtJRgzyiVrOQ
	 bGSgYUcV2INnqkF9KuNZy0ok925KCFR+aHUDXIkPnLFXs9J2JpVVfWwX8Zttcysg/IGeP
	 l8AlTm2dYQHRpnEoX1pacWCTK77FUStB4pkJVejqs94q84HwJ7GPxXg5DPKrj9WmG3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=XNPwa5Jd;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6D77C606A31F;
	Thu, 31 Dec 2026 05:34:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D77C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=XNPwa5Jd
Received: from [100.79.32.129] (unknown [4.194.122.144])
	by linux.microsoft.com (Postfix) with ESMTPSA id 873DE20B7167;
	Wed, 30 Dec 2026 21:33:51 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 873DE20B7167
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1798695235;
	bh=963l3LN18R2Gtow1LLcP15nWUs8cuGiuZHSLzUmZHdQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=XNPwa5JdBJY+Ug4D0EMWkhxbfw1gJagRfzspuHZrjPnCpujMEoogi1fQUt3SiUlcT
	 tB7FJBp+lkdLJvBdDYMvKOfTS/pVS4BgoyOq05l6Jb+TtLFWMGO3dv8bIMp+DfgJPB
	 XDFsFctWXNIVC+wSq/x/KjHLhbP21/tCcJeIX7a0=
Message-ID: <ec269af8-bc39-4fcc-a2c7-7db2db3a1dfa@linux.microsoft.com>
Date: Thu, 31 Dec 2026 11:03:53 +0530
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
Subject: Re: [PATCH net v4] net: hv_netvsc: Preserve RSS indirection table
 across device recreation
To: Jakub Kicinski <kuba@kernel.org>
Cc: haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, shradhagupta@linux.microsoft.com, horms@kernel.org,
 linux-hyperv@vger.kernel.org, netdev@vger.kernel.org,
 gargaditya@microsoft.com, ssengar@linux.microsoft.com,
 Amir Boussejra <amir@boussejra.com>,
 Sahil Chandna <sahilchandna@linux.microsoft.com>
References: <20261217062839.273246-1-gargaditya@linux.microsoft.com>
 <20261226125350.154e8bf9@kernel.org>
Content-Language: en-US
From: Aditya Garg <gargaditya@linux.microsoft.com>
In-Reply-To: <20261226125350.154e8bf9@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 27-12-2026 02:23, Jakub Kicinski wrote:
> On Wed, 16 Dec 2026 22:28:29 -0800 Aditya Garg wrote:
>> +		/* Validate the saved table against the granted channels. */
>> +		restore_rss_table = netif_is_rxfh_configured(ndev) &&
>> +				    dev_info->rss_indir_size ==
>> +				    ndev_ctx->rx_table_sz;
> 
> There's seem to be a number of checks for indir table size in this
> patch. Please TAL at ethtool_rxfh_indir_can_resize() etc.

Hi Jakub,
Thanks for the review.

I've posted v5, which uses the ethtool_rxfh_indir_can_resize() and
ethtool_rxfh_indir_resize() helpers.

v5: 
https://lore.kernel.org/netdev/20261231052638.1594501-1-gargaditya@linux.microsoft.com/T/#u

Regards,
Aditya
