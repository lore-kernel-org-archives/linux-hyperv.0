Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797224933;
	b=a22CK/uO6B0JmRjqK6NQmeadr4P8bSa46jtBER8bMFQCRk3P/8bgkyp7UdtHswstRtTC
	 5RAF+1fVFs6mrwpgD6j1DXVB/y3lAx6zuxvyOERFf6y/B5/gfl08pJGvoodLg5bd1UKjX
	 xvQ54ebG5yoj2PPyV/RIBOA0hYKipfM9yM2rkJJ8GTazaYDI62Rt5Yl0VTEv1rILC+lo2
	 mPsMcXcmN7tEphH8XdtktN3thLgcYl5X/tpTAzguqhCbnZmj85g98zeKLVDClktIfdebu
	 I4yP8QW/SQiFMJ1JUTIJTQaEjti+V3lxuulCWHflXfr+gMn++Q6E1y7IIG9hfUgt0RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797224933;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=n6sSD8CIcyCAK2uJW2mGh84Y3IQiN7XdBtgFFsT93/g=;
	b=SsfRSwxWcFc4J0XWknTmjA9ef0NXbbocMps6SenyDRQdiRgvA/6nMhY2Rk0iawzG/A7W
	 vz0+aLVxOT5BJyp3paXwul176fwoTXlJFtmRtYiWcnMloezrNHaZ673FRM3xjp03RRGm7
	 np12PSJkKg4Jy/5LA1o+KY7+jUSs6AoeCdALTqZFJrI8+vSTWtex9F7u6VU/tSgKVdaeL
	 /1P4eujxZlyFtg6igpW5pDSVvMzvsfCiEcdBn2uoFnV//C1wx/mcmSPWWXVodXYXi0KeG
	 9Tsz4pXLN1pwFUmeVxmZ4Dvt24bvOeGMarebV9NwvLP7krQPgHH7dzfUIFZY8sHWqDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=YqPM0Z3S;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 91610606A31D;
	Mon, 14 Dec 2026 05:08:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91610606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=YqPM0Z3S
Received: from [10.18.164.42] (unknown [167.220.238.10])
	by linux.microsoft.com (Postfix) with ESMTPSA id 7A49920B7167;
	Sun, 13 Dec 2026 21:08:42 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 7A49920B7167
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797224926;
	bh=n6sSD8CIcyCAK2uJW2mGh84Y3IQiN7XdBtgFFsT93/g=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=YqPM0Z3SkTeP26KLV8s+x3bDfqGaQxl9OWrTbKbmXrg1sR3e4jtVhkDvFihYB7Cp9
	 qB1miuemDltP2OdC4bUBZKkopgZfyhBBIN00vxXXsN/zKrsbQqL4jIm7RhvphRcPF8
	 9w1xKuDN7BDusU5ujL/HcaK4gAnDojny4vhm2bto=
Message-ID: <26221908-4d06-4e01-8e9e-0d2d7b0e14fc@linux.microsoft.com>
Date: Mon, 14 Dec 2026 10:38:45 +0530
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
Subject: Re: [PATCH net v3] net: hv_netvsc: Preserve RSS indirection table
 across device recreation
To: netdev-bot+sashiko@kernel.org
Cc: haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, shradhagupta@linux.microsoft.com,
 horms@kernel.org, linux-hyperv@vger.kernel.org, netdev@vger.kernel.org,
 gargaditya@microsoft.com, ssengar@linux.microsoft.com, amir@boussejra.com
References: <20261208111811.795852-1-gargaditya@linux.microsoft.com>
 <179707553484.3148.12194289387799578494@kernel.org>
Content-Language: en-US
From: Aditya Garg <gargaditya@linux.microsoft.com>
In-Reply-To: <179707553484.3148.12194289387799578494@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12-12-2026 17:08, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 (1) · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] The patch marks 'not restored' by writing zeros into the live
>    RSS caches: ndev_ctx->rx_table and rndis_device->rss_key.
> 
> Pre-existing issues:
> - [Medium] In rndis_set_subchannel() (drivers/net/hyperv/rndis_filter.c),
>    the new rebuild of the table for the granted channel count happens…
> 
> --
> 
> net: hv_netvsc: Preserve RSS indirection table across device recreation
> 
> This patch saves the user-configured RSS indirection table before the
> RNDIS device is torn down. After subchannel negotiation it restores the
> table if the table is still valid, and uses defaults otherwise. It also
> carries the cached RSS key across recreation and clears the table and key
> caches when RSS restoration fails.
> 
> Closes: https://lore.kernel.org/all/40fb2352-4859-4334-849b-f6a4229605a1@boussejra.com/
> 
>> diff --git a/drivers/net/hyperv/netvsc_drv.c b/drivers/net/hyperv/netvsc_drv.c
>> index 1d43c73fd73f1..d2a1a38bd7441 100644
>> --- a/drivers/net/hyperv/netvsc_drv.c
>> +++ b/drivers/net/hyperv/netvsc_drv.c
> 
> [ ... ]
> 
>> @@ -1036,6 +1054,19 @@ static int netvsc_attach(struct net_device *ndev,
>>   		if (ret) {
>>   			nvdev->max_chn = 1;
>>   			nvdev->num_chn = 1;
>> +		} else {
>> +			ret = rndis_filter_set_rss_param(nvdev->extension, dev_info->rss_key);
>> +		}
>> +
>> +		if (ret) {
>> +			netdev_err(ndev,
>> +				   "unable to restore RSS parameters (ret %d); reconfigure both RSS hash key and indirection table.\n",
>> +				   ret);
>> +			/* Do not report the saved parameters as restored. */
>> +			memset(ndev_ctx->rx_table, 0,
>> +			       ndev_ctx->rx_table_sz * sizeof(*ndev_ctx->rx_table));
>> +			memset(nvdev->extension->rss_key, 0, NETVSC_HASH_KEYLEN);
>> +			rss_failed = true;
>>   		}
>>   	}
> 
> [Severity: Medium]
> Can these zeroed caches later be programmed into the host?
> 
> Suppose rndis_set_subchannel() succeeds and the next
> rndis_filter_set_rss_param() fails. That could be -ENOMEM from
> get_rndis_request(), a send failure, or a non-success host status. In
> that case num_chn stays above 1, and the real tx/rx queue counts were
> already set inside rndis_set_subchannel(). The device stays multi-queue,
> but ndev_ctx->rx_table and rndis_device->rss_key are now all zeros.
> 
> The driver reads both caches later as the live configuration. For a
> partial ethtool -X, netvsc_set_rxfh() fills in the missing part from
> them:
> 
> 	if (!key) {
> 		if (!rxfh->indir)
> 			return 0;
> 
> 		key = rndis_dev->rss_key;
> 	}
> 
> 	return rndis_filter_set_rss_param(rndis_dev, key);
> 
> A key-only set does not touch ndc->rx_table. rndis_set_rss_param_msg()
> copies that table straight into itab[], so every bucket maps to queue 0.
> 
> An indirection-only set, including ethtool -X equal N, uses the zero
> key. A zero key hashes every packet to 0, which selects itab[0].
> 
> The zero key also carries over to the next recreation (MTU, ring or
> channel change, or suspend/resume):
> 
> netvsc_devinfo_get()
>      memcpy(dev_info->rss_key, nvdev->extension->rss_key, ...)
> rndis_filter_device_add()
>      memcpy(rndis_device->rss_key, device_info->rss_key, ...)
> netvsc_attach()
>      rndis_filter_set_rss_param(nvdev->extension, dev_info->rss_key)
> 
> That last call succeeds, so rss_failed stays false and no notification
> is sent. ethtool_rxfh_indir_lost() has already cleared
> rss_indir_user_size, and it never fires for devices without a custom
> table.
> 
> Doesn't this bring back the symptom the patch is meant to fix, with all
> RX traffic on queue 0? netvsc_get_rxfh() would also report the zero key
> and the zero table as active.
> 
> The out: fallback in rndis_filter_device_add() zeroes the key in the
> same way, and netvsc_devinfo_get() carries it into later recreations:
> 
> 	memset(rndis_device->rss_key, 0, NETVSC_HASH_KEYLEN);
> 
> Before this patch, a device without a user-configured table kept the
> defaults computed in rndis_filter_device_add(), so a key-only set still
> spread traffic. The zero key carrying over after a failed set is partly
> older than this patch, because a newly allocated rndis_device never got
> a key. The patch now writes the zero value on purpose and carries it
> forward.
> 
> On failure, could the caches be reset to netvsc_hash_key and to
> ethtool_rxfh_indir_default(i, nvdev->num_chn) instead? Nonzero netlink
> retries would still go through, and an all-zero key or table would never
> be programmed.
> 

The caches are cleared deliberately: once RSS restoration fails,
retaining the saved values would misleadingly report them as restored,
and substituting defaults would be no more accurate and could suppress
matching netlink retries before they reach the driver.

The failure is logged with an instruction to reconfigure both the RSS
hash key and the indirection table.

>> diff --git a/drivers/net/hyperv/rndis_filter.c b/drivers/net/hyperv/rndis_filter.c
>> index 9622513275069..ea1e02f942fb0 100644
>> --- a/drivers/net/hyperv/rndis_filter.c
>> +++ b/drivers/net/hyperv/rndis_filter.c
> 
> [ ... ]
> 
>> @@ -1332,11 +1333,23 @@ int rndis_set_subchannel(struct net_device *ndev,
>>   	for (i = 0; i < VRSS_SEND_TAB_SIZE; i++)
>>   		ndev_ctx->tx_table[i] = i % nvdev->num_chn;
>>   
>> -	/* ignore failures from setting rss parameters, still have channels */
>> -	if (dev_info)
>> -		rndis_filter_set_rss_param(rdev, dev_info->rss_key);
>> -	else
>> +	if (dev_info) {
> 
> [ ... ]
> 
>> +	} else {
>> +		/* Set initial RSS parameters; ignore failures to keep the channels. */
>>   		rndis_filter_set_rss_param(rdev, netvsc_hash_key);
>> +	}
> 
> [Severity: Medium]
> This is a pre-existing issue and was not introduced by this patch. Should
> the probe path also rebuild the table for the granted channel count?
> 
> netvsc_subchan_work() calls rndis_set_subchannel(rdev->ndev, nvdev,
> NULL), so it takes this else branch. That branch programs the
> ndc->rx_table that rndis_filter_device_add() filled in for the requested
> channel count:
> 
> 	for (i = 0; i < ndc->rx_table_sz; i++)
> 		ndc->rx_table[i] = ethtool_rxfh_indir_default(i, net_device->num_chn);
> 
> The host can grant fewer subchannels than were requested. The code sets
> nvdev->num_chn = 1 + subchn_comp.num_subchannels and rejects only larger
> grants. Can the programmed table then point at channels that were never
> opened?
> 
> There is a second case. When rndis_set_subchannel() fails,
> netvsc_subchan_work() forces num_chn to 1, but rx_table keeps its
> multi-queue defaults. ethtool -x then reports entries beyond the number
> of live queues.
> 
> Both branches programmed this stale table before the patch too, so the
> behaviour has not changed.
> 

This is pre-existing and not changed by this patch; it can be addressed
in a separate patch.


