Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489661;
	b=xr/By+jBpfMDh0YzXyoe+9VMXeIoxscyhEyQLp+xS/CdjnIyRv8sN49azYyKsqm26+7h
	 nVk5JgKDNcUVQ21hbe1Zd6MI2/l/loMZf6MEdizZSW8nheI7xFaCOd3CFFwAsFJhw/u92
	 0a2yt8r1YOhJZnsXBpAHJ7CwiXBEzuZ7lTfU8UPS7WRShNLwa1A2glkFZhfRBRM7nKZmJ
	 sQXIeLjQDTJ8k47G6sX3vO7jQx5fn8Lxp54miGXowyGqxFz8osfz3jTjLOlEc3Bvk/LhC
	 LL558rpAXAMvGYLDDcJvXEGq2V9/jZ9955Hj5sQ7YQcXPc+7+K+7j6r85cpsGVLKe2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489661;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=mw7VmiOZY1dx06P11G25nqmNeVZgTSFs+EmnekNF8CA=;
	b=yBss0j7vcKaY2EI+p5s5vOzwOBg29OdD7BL7JF266zP9Az3GyPCeeBOyxNsm1COdLPXE
	 sB8AIIstVlN5BeOCZRO0s/XVk8nJuHMZZEJb5+Q4rilc958Bkf0Xo3CCfuoFEvSelbEih
	 A8IG/cHoCXNZzadnL1lgkL/nEaE42NC38SSd5Gs2+P+spYjXbMbOWSrmEyskwwoa9KhQ/
	 iA9dkj5fDgg05zor3g8SWzyfbsafj6U/wBtLVzU7pSMu541Ub6lFYnKsgE76fFlbFid3I
	 Hec2HG/moMa6SlTeg9IAO13fSFDN7h/XmYHcfxiec5hA8+3OTj36PqqqS5VwCUQ12rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=dXuYdwt0;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 59FB7606A31D;
	Thu, 17 Dec 2026 06:41:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59FB7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=dXuYdwt0
Received: from [100.79.224.137] (unknown [4.194.122.136])
	by linux.microsoft.com (Postfix) with ESMTPSA id B399320B7169;
	Wed, 16 Dec 2026 22:40:55 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com B399320B7169
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797489659;
	bh=mw7VmiOZY1dx06P11G25nqmNeVZgTSFs+EmnekNF8CA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=dXuYdwt0nhdWeAUNd6QTrgfBmHEW6NqbBqTw8IZBPN9hnwAppwH5PvuxhEPQXKtYB
	 XGfSecUxycs05njAaqOi8QJK+RlsFnTQfguIWUpxGlHoMNUgeGwN16RnEvS6nAnhax
	 96MHDB6M1c4Y2KJ1wj33NDKrNPGMmCkumWtJ45Q0=
Message-ID: <e0235a75-af30-411b-940a-bfda1aab1096@linux.microsoft.com>
Date: Thu, 17 Dec 2026 12:10:53 +0530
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
To: Simon Horman <horms@kernel.org>
Cc: haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, shradhagupta@linux.microsoft.com,
 linux-hyperv@vger.kernel.org, netdev@vger.kernel.org,
 gargaditya@microsoft.com, ssengar@linux.microsoft.com,
 Amir Boussejra <amir@boussejra.com>
References: <20261208111811.795852-1-gargaditya@linux.microsoft.com>
 <20261216135559.GD192805@horms.kernel.org>
Content-Language: en-US
From: Aditya Garg <gargaditya@linux.microsoft.com>
In-Reply-To: <20261216135559.GD192805@horms.kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 16-12-2026 19:25, Simon Horman wrote:
> On Tue, Dec 08, 2026 at 03:18:06AM -0800, Aditya Garg wrote:
>> Changing the MTU, channel count or ring sizes, as well as suspend/resume,
>> recreates the RNDIS device and frees the RSS indirection table. The
>> replacement is zeroed, but the user-configured flag survives and prevents
>> default initialization, directing all RX traffic to queue 0.
>>
>> Save the custom table before teardown and restore it after host queue
>> negotiation if its size and queue indices remain valid. Otherwise use
>> defaults and report the lost configuration only after attachment succeeds.
>> Preserve the cached RSS key across successful recreation.
>>
>> If subchannel setup or RSS programming fails, keep the device usable but
>> clear the active table and key caches and report the custom table lost
>> after attachment succeeds. This prevents nonzero netlink retries from
>> being skipped because they match settings that were not restored.
>>
>> Also free the saved device information if detach fails during suspend,
>> releasing the RSS snapshot and any retained BPF program reference.
>>
>> Use GFP_KERNEL for the saved device information and RSS table allocations,
>> as all callers run in sleepable context.
>>
>> The lost-table notification uses ethtool_rxfh_indir_lost(), introduced by
>> commit 0475f9e779b456 ("ethtool: Track user-provided RSS indirection table
>> size").
>> Backports to trees without that commit must adapt the user-configured
>> state handling to the older IFF_RXFH_CONFIGURED mechanism.
>>
>> Fixes: 4cab498f33f7 ("hv_netvsc: Allocate rx indirection table size dynamically")
>> Reported-by: Amir Boussejra <amir@boussejra.com>
>> Closes: https://lore.kernel.org/all/40fb2352-4859-4334-849b-f6a4229605a1@boussejra.com/
>> Signed-off-by: Aditya Garg <gargaditya@linux.microsoft.com>
>> ---
>> Changes in v3:
>> - Clear the cached RSS hash key in rndis_filter_device_add()'s single-channel
>>    fallback, matching the subchannel failure path in netvsc_attach().
>> - Log guidance to reconfigure both the RSS hash key and indirection table
>>    after RSS restoration failure or fallback with an RSS table.
>> - Update commit message.
>>
>> Changes in v2:
>> - Use GFP_KERNEL for the RSS table snapshot and the existing device-info
>>    allocation.
>> - Update the commit message to cover all recreation triggers, failed-suspend
>>    cleanup, and the lost-table notification dependency for older backports.
>>
>> v2: https://lore.kernel.org/all/20261203071129.396360-1-gargaditya@linux.microsoft.com/
>> v1: https://lore.kernel.org/all/20261125065620.1604647-1-gargaditya@linux.microsoft.com/
>>
>>   drivers/net/hyperv/hyperv_net.h   |  2 ++
>>   drivers/net/hyperv/netvsc_drv.c   | 46 ++++++++++++++++++++++++++++++-
>>   drivers/net/hyperv/rndis_filter.c | 37 +++++++++++++++++++------
>>   3 files changed, 75 insertions(+), 10 deletions(-)
>>
>> diff --git a/drivers/net/hyperv/hyperv_net.h b/drivers/net/hyperv/hyperv_net.h
>> index 4841367fdab2..aef30cb52010 100644
>> --- a/drivers/net/hyperv/hyperv_net.h
>> +++ b/drivers/net/hyperv/hyperv_net.h
>> @@ -182,6 +182,8 @@ struct netvsc_device_info {
>>   	struct bpf_prog *bprog;
>>   
>>   	u8 rss_key[NETVSC_HASH_KEYLEN];
>> +	u16 *rss_indir_table;
>> +	u32 rss_indir_size;
>>   };
>>   
>>   enum rndis_device_state {
>> diff --git a/drivers/net/hyperv/netvsc_drv.c b/drivers/net/hyperv/netvsc_drv.c
>> index 1d43c73fd73f..d2a1a38bd744 100644
>> --- a/drivers/net/hyperv/netvsc_drv.c
>> +++ b/drivers/net/hyperv/netvsc_drv.c
>> @@ -928,10 +928,11 @@ static void netvsc_get_channels(struct net_device *net,
>>   static
>>   struct netvsc_device_info *netvsc_devinfo_get(struct netvsc_device *nvdev)
>>   {
>> +	struct net_device_context *ndc;
>>   	struct netvsc_device_info *dev_info;
>>   	struct bpf_prog *prog;
> 
> Please preserve reverse xmas tree - longest line to shortest - order
> for local variable declarations.
> 
>>   
>> -	dev_info = kzalloc_obj(*dev_info, GFP_ATOMIC);
>> +	dev_info = kzalloc_obj(*dev_info);
>>   
>>   	if (!dev_info)
>>   		return NULL;
> 
> ...
> 
> 
>> @@ -1023,6 +1040,7 @@ static int netvsc_attach(struct net_device *ndev,
>>   	struct netvsc_device *nvdev;
>>   	struct rndis_device *rdev;
>>   	struct bpf_prog *prog;
>> +	bool rss_failed = false;
>>   	int ret = 0;
>>   
>>   	nvdev = rndis_filter_device_add(hdev, dev_info);
> 
> Ditto.
> 
>> @@ -1036,6 +1054,19 @@ static int netvsc_attach(struct net_device *ndev,
>>   		if (ret) {
>>   			nvdev->max_chn = 1;
>>   			nvdev->num_chn = 1;
>> +		} else {
>> +			ret = rndis_filter_set_rss_param(nvdev->extension, dev_info->rss_key);
> 
> Please prefer lines less than 80 columns wide in Networking code
> where it does not reduce readability (subjectively, that is the case here).
> 
> 			ret = rndis_filter_set_rss_param(nvdev->extension,
> 			                                 dev_info->rss_key);
> 
>> +		}
>> +
>> +		if (ret) {
>> +			netdev_err(ndev,
>> +				   "unable to restore RSS parameters (ret %d); reconfigure both RSS hash key and indirection table.\n",
> 
> But leave strings unbroken (no need to update the line above).
> 
>> +				   ret);
> 
> ...
> 
> pw-bot: changes-requested


Thanks for the review, Simon. I've addressed all of these points in v4:
https://lore.kernel.org/all/20261217062839.273246-1-gargaditya@linux.microsoft.com/

Regards,
Aditya

