Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611191;
	b=KZ0PjLiBAFJd2/uO9s7/w7Z0l6L7hZad6vS1T+nFeeBVmtqsQXBfD/edYEBwMCTU6OKc
	 k2sWkFjsCrdS3hZ12u4GqjLKO8xxkxHSXjmHuQFi3UloLMo9BFmwlhS/mJPv1PdVjUPWL
	 ccJEHm/SceVA86HEAPzY4NvyVWODz9xwl/xqfl2EVAg14WOTBWwlJz8NrZdbMw2+b5Jkl
	 ir+/99cxaO89FipHoqQi6yPNvZoLnHA/ZM9vXIfBavMdj6epabl9/om1Pr3NeJV65X1ti
	 EqvwpiLyatO1Il2yepvAZ8tg/LeSGO1t/kebLTZQytce9IO4HUeG5nZfACAsII28sUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611191;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=B49xyXpvVevqsZLdFQaENZ7oYXackv9G5tB3J8MLFkE=;
	b=VQagwh5XdZfmaVATJbyG8y6I9Cyn654pmksJdP5i6jVIGQ/rOLlAaS1tfqZEUtTuE0kn
	 t0COs3IV4XJ+BxF4Efq0VurNE8dDrSwyOMcxi2O6jpaR9Dqe9XToktlfrOzaG85+0Hdnd
	 199XNPWHczPF7h0aQtfzWTd0+leIixkdfpmjvOaXgaCBZf+U5TZjBbdQ8m/3h4OOBnKMQ
	 bE8IiEGcW2Kpd6fIQK0eZwN54rNmx/PH8CzcuSddbHyMvC+rKsWCVsGhP1cEHKBVYmM9q
	 Ixuh7j7hoMdMeTzRZ+BX5jzYhnNyuqh70panqVJ7gMWvzFsOFGmFWxvSUyrDNFT3vnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=Lg6E1c6r;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 84AD1606A33B;
	Fri, 18 Dec 2026 16:26:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84AD1606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=Lg6E1c6r
Received: from [192.168.1.200] (unknown [182.70.187.165])
	by linux.microsoft.com (Postfix) with ESMTPSA id 67CF320B716D;
	Fri, 18 Dec 2026 08:26:20 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 67CF320B716D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797611184;
	bh=B49xyXpvVevqsZLdFQaENZ7oYXackv9G5tB3J8MLFkE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Lg6E1c6rIHjKr8j3qeeMWtfF/4Vq/JRrB+JjaCCFjnJMASSbSYK6M1I3o9J3x6rlJ
	 X9uIjdxWOcPKO7vGWSXFydEo8WSoOK513Z9ofUnfR1HlCnumOlaVRfKOGyc3bv2a4b
	 jDVjGIyuqZi3COm8qba7lXDv/fyME1xbRkal1tT0=
Message-ID: <93b9f942-2d5b-414b-82ed-973cbebce681@linux.microsoft.com>
Date: Fri, 18 Dec 2026 21:56:17 +0530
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
Subject: Re: [PATCH net v2 1/2] hv_netvsc: delete the NAPIs of the channels a
 lower count drops
To: Julius Bairaktaris <julius@bairaktaris.de>, netdev@vger.kernel.org,
 linux-hyperv@vger.kernel.org
Cc: haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 ernis@linux.microsoft.com, stephen@networkplumber.org,
 linux-kernel@vger.kernel.org
References: <20261218155018.993217-1-julius@bairaktaris.de>
 <20261218155018.993217-2-julius@bairaktaris.de>
Content-Language: en-US
From: Aditya Garg <gargaditya@linux.microsoft.com>
In-Reply-To: <20261218155018.993217-2-julius@bairaktaris.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 18-12-2026 21:20, Julius Bairaktaris wrote:
> rndis_filter_device_add() adds a NAPI for every channel it asks the host
> for and fills the RSS indirection table for that count. The count is
> lowered afterwards in three places, and none of them deletes the NAPIs
> above the new count:
> 
> - rndis_set_subchannel() takes the number of sub channels the host
>    granted, which can be lower than the number requested;
> - netvsc_detach() sets it to 1 when it cancels a pending subchan_work;
> - the fallback in netvsc_attach() sets it to 1.
> 
> netvsc_device_remove() deletes only num_chn NAPIs, so the others stay on
> the napi_list of the net_device after the netvsc_device that holds them
> is freed. The next netif_napi_add() for the device walks that list.
> 
> When the host grants fewer sub channels, the indirection table also keeps
> entries for queues that do not exist, and rndis_set_subchannel() sends it
> to the host.
> 
> Add netvsc_drop_channels(), which lowers num_chn and deletes the NAPIs
> above the new count, and use it wherever num_chn is lowered, so that
> num_chn is the number of NAPIs added on every path. Fill the indirection
> table in rndis_set_subchannel() once the count is final; until then it
> is all zeros, which points every entry at the primary channel.
> 
> Fixes: 8195b1396ec8 ("hv_netvsc: fix deadlock on hotplug")
> Fixes: 3ffe64f1a641 ("hv_netvsc: split sub-channel setup into async and sync")
> Fixes: 7b2ee50c0cd5 ("hv_netvsc: common detach logic")
> Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
> ---
> v2: new (Sashiko on v1: NAPIs above the granted count never deleted).
> 
>   drivers/net/hyperv/hyperv_net.h   |  1 +
>   drivers/net/hyperv/netvsc.c       | 26 +++++++++++++++++++++-----
>   drivers/net/hyperv/netvsc_drv.c   |  4 ++--
>   drivers/net/hyperv/rndis_filter.c | 19 ++++++++++---------
>   4 files changed, 34 insertions(+), 16 deletions(-)
> 
> diff --git a/drivers/net/hyperv/hyperv_net.h b/drivers/net/hyperv/hyperv_net.h
> index 4841367fdab2f..c6033c4a8fb64 100644
> --- a/drivers/net/hyperv/hyperv_net.h
> +++ b/drivers/net/hyperv/hyperv_net.h
> @@ -226,6 +226,7 @@ struct netvsc_device *netvsc_device_add(struct hv_device *device,
>   					const struct netvsc_device_info *info);
>   int netvsc_alloc_recv_comp_ring(struct netvsc_device *net_device, u32 q_idx);
>   void netvsc_device_remove(struct hv_device *device);
> +void netvsc_drop_channels(struct netvsc_device *nvdev, u32 num_chn);
>   int netvsc_send(struct net_device *net,
>   		struct hv_netvsc_packet *packet,
>   		struct rndis_message *rndis_msg,
> diff --git a/drivers/net/hyperv/netvsc.c b/drivers/net/hyperv/netvsc.c
> index fc6548b16c91e..a9d7afce4a753 100644
> --- a/drivers/net/hyperv/netvsc.c
> +++ b/drivers/net/hyperv/netvsc.c
> @@ -93,6 +93,25 @@ int netvsc_switch_datapath(struct net_device *ndev, bool vf)
>   	return 0;
>   }
>   
> +/**
> + * netvsc_drop_channels - lower the channel count of a netvsc device
> + * @nvdev: the netvsc device
> + * @num_chn: the new channel count, at most @nvdev->num_chn
> + *
> + * rndis_filter_device_add() added a NAPI for every channel it asked the host
> + * for, and netvsc_device_remove() deletes only num_chn of them, so delete the
> + * NAPIs of the channels dropped here. They must not be enabled.
> + */
> +void netvsc_drop_channels(struct netvsc_device *nvdev, u32 num_chn)
> +{
> +	u32 i;
> +
> +	for (i = num_chn; i < nvdev->num_chn; i++)
> +		netif_napi_del(&nvdev->chan_table[i].napi);
> +
> +	nvdev->num_chn = num_chn;
> +}
> +
>   /* Worker to setup sub channels on initial setup
>    * Initial hotplug event occurs in softirq context
>    * and can't wait for channels.
> @@ -102,7 +121,7 @@ static void netvsc_subchan_work(struct work_struct *w)
>   	struct netvsc_device *nvdev =
>   		container_of(w, struct netvsc_device, subchan_work);
>   	struct rndis_device *rdev;
> -	int i, ret;
> +	int ret;
>   
>   	/* Avoid deadlock with device removal already under RTNL */
>   	if (!rtnl_trylock()) {
> @@ -117,11 +136,8 @@ static void netvsc_subchan_work(struct work_struct *w)
>   			netif_device_attach(rdev->ndev);
>   		} else {
>   			/* fallback to only primary channel */
> -			for (i = 1; i < nvdev->num_chn; i++)
> -				netif_napi_del(&nvdev->chan_table[i].napi);
> -
> +			netvsc_drop_channels(nvdev, 1);
>   			nvdev->max_chn = 1;
> -			nvdev->num_chn = 1;
>   		}
>   	}
>   
> diff --git a/drivers/net/hyperv/netvsc_drv.c b/drivers/net/hyperv/netvsc_drv.c
> index 1d43c73fd73f1..beaa67c0c9194 100644
> --- a/drivers/net/hyperv/netvsc_drv.c
> +++ b/drivers/net/hyperv/netvsc_drv.c
> @@ -985,7 +985,7 @@ static int netvsc_detach(struct net_device *ndev,
>   
>   	/* Don't try continuing to try and setup sub channels */
>   	if (cancel_work_sync(&nvdev->subchan_work))
> -		nvdev->num_chn = 1;
> +		netvsc_drop_channels(nvdev, 1);
>   
>   	netvsc_xdp_set(ndev, NULL, NULL, nvdev);
>   

Hi Julius, Thank you for the fix.
I have two comments on this netvsc_detach() hunk.

1) cancel_work_sync() can return false here. If netvsc_subchan_work()
    is already running, it fails rtnl_trylock() because the caller of
    netvsc_detach() holds RTNL, and if the cancel comes before its
    schedule_work() requeue, that requeue is dropped and nothing was
    pending. num_chn then stays at N with the sub channel NAPIs never
    enabled. Since netvsc_device_add() points every chan_table[i].channel
    at the primary channel, if the device is up,netvsc_wait_until_empty()
    calls napi_synchronize() on their NAPIs and waits forever with RTNL
    held.

2) netvsc_xdp_set(ndev, NULL, ...) runs after num_chn is lowered to 1.
    If an XDP program was attached while subchan_work was still pending,
    netvsc_xdp_set() took num_chn - 1 extra references and installed it
    on all N channels, but the detach puts it only once, so N-1
    references leak.

After cancel_work_sync() the worker is not running, and
rndis_set_subchannel() and the fallbacks all leave open_chn >= num_chn,
so open_chn < num_chn means sub channel setup never ran. Something like
this covers both cases:

	/* Don't try continuing to try and setup sub channels */
	cancel_work_sync(&nvdev->subchan_work);

	netvsc_xdp_set(ndev, NULL, NULL, nvdev);

	/*
	 * cancel_work_sync() returns false if the work was running but
	 * failed rtnl_trylock(), so check whether the sub channels were
	 * opened instead. Drop them after netvsc_xdp_set(), which puts
	 * one program reference per channel.
	 */
	if (atomic_read(&nvdev->open_chn) < nvdev->num_chn) \
		netvsc_drop_channels(nvdev, 1);

Thanks,
Aditya

> @@ -1034,8 +1034,8 @@ static int netvsc_attach(struct net_device *ndev,
>   
>   		/* if unavailable, just proceed with one queue */
>   		if (ret) {
> +			netvsc_drop_channels(nvdev, 1);
>   			nvdev->max_chn = 1;
> -			nvdev->num_chn = 1;
>   		}
>   	}
>   
> diff --git a/drivers/net/hyperv/rndis_filter.c b/drivers/net/hyperv/rndis_filter.c
> index 9622513275069..b42eaf44188c8 100644
> --- a/drivers/net/hyperv/rndis_filter.c
> +++ b/drivers/net/hyperv/rndis_filter.c
> @@ -1290,6 +1290,7 @@ int rndis_set_subchannel(struct net_device *ndev,
>   	struct net_device_context *ndev_ctx = netdev_priv(ndev);
>   	struct hv_device *hv_dev = ndev_ctx->device_ctx;
>   	struct rndis_device *rdev = nvdev->extension;
> +	u32 num_subchn;
>   	int i, ret;
>   
>   	ASSERT_RTNL();
> @@ -1318,12 +1319,12 @@ int rndis_set_subchannel(struct net_device *ndev,
>   	}
>   
>   	/* Check that number of allocated sub channel is within the expected range */
> -	if (init_packet->msg.v5_msg.subchn_comp.num_subchannels > nvdev->num_chn - 1) {
> +	num_subchn = init_packet->msg.v5_msg.subchn_comp.num_subchannels;
> +	if (num_subchn > nvdev->num_chn - 1) {
>   		netdev_err(ndev, "invalid number of allocated sub channel\n");
>   		return -EINVAL;
>   	}
> -	nvdev->num_chn = 1 +
> -		init_packet->msg.v5_msg.subchn_comp.num_subchannels;
> +	netvsc_drop_channels(nvdev, 1 + num_subchn);
>   
>   	/* wait for all sub channels to open */
>   	wait_event(nvdev->subchan_open,
> @@ -1332,6 +1333,12 @@ int rndis_set_subchannel(struct net_device *ndev,
>   	for (i = 0; i < VRSS_SEND_TAB_SIZE; i++)
>   		ndev_ctx->tx_table[i] = i % nvdev->num_chn;
>   
> +	if (!netif_is_rxfh_configured(ndev)) {
> +		for (i = 0; i < ndev_ctx->rx_table_sz; i++)
> +			ndev_ctx->rx_table[i] =
> +				ethtool_rxfh_indir_default(i, nvdev->num_chn);
> +	}
> +
>   	/* ignore failures from setting rss parameters, still have channels */
>   	if (dev_info)
>   		rndis_filter_set_rss_param(rdev, dev_info->rss_key);
> @@ -1570,12 +1577,6 @@ struct netvsc_device *rndis_filter_device_add(struct hv_device *dev,
>   	/* We will use the given number of channels if available. */
>   	net_device->num_chn = min(net_device->max_chn, device_info->num_chn);
>   
> -	if (!netif_is_rxfh_configured(net)) {
> -		for (i = 0; i < ndc->rx_table_sz; i++)
> -			ndc->rx_table[i] = ethtool_rxfh_indir_default(
> -						i, net_device->num_chn);
> -	}
> -
>   	atomic_set(&net_device->open_chn, 1);
>   	vmbus_set_sc_create_callback(dev->channel, netvsc_sc_open);
>   

