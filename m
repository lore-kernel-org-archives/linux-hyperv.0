Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633555;
	b=aBDAWCqmouq9PUFJ6Q5f4FSbo+Bz0GU3TvIwbM/D2I0YZoYZ01xz+83Qz7x7YLC2/Glm
	 ksvAf1NaSgjDngab2nm8ug7zmq2hgDyWsRBbHY6I4JPxfZ+5ymYfNkaue2N3QxgJmPJ9g
	 lXf22cuepwbDtOK3nPvW+oPRCNFII/UVbaAod9hzhwmvQZlPFW4nKn3KTjDaUm3WpuzOf
	 i98YctZsj4qCsfCuSm0mRvnl2Q0+ArEwyD7irGmaOOFFoeHyBQYNoNEM+a5Ym6Z8OGR6w
	 7YakekG66wYcrkZN0+SDVc0zjE0ZB8Rw602lbArFtkml2JJXXZJicQgQZ+1UupKuSxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633555;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=hDw7gi3qTevH9CrqQY6OlL1IjyQm0H4cTxJ5vNZdNv8=;
	b=l9brGW3nPSl10kRoKPZBH4ao1lV6a8AON74yp4OgbGDbbZlg86ttuKjzXFgrb6ePXU5S
	 z7ErUeAVSm+zZX/UVKS0VadtGSj7rKoBw9ZPyzSdmfuwFW+Hq+wIGAYwtz9PRflKGbYk8
	 g4adttIi9Iu+LXi47UYMmyi6roHmwgFbsk+ZlE8vviSFLbjk6E7J8w3l7PL3BHaqSgmjc
	 2sWQBPFx5nL6xgpSOEibfVLSw/lX84w17OXZD0V+/84I9XVd/o6tqQqwEC8iQM3QdyX1D
	 cSuVT9dTdZe9qsBRGFxjRLg/avynXvHMXljGDOuEI3V0ZCgS1L94xzYt4AFeQzpbkAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=bCVOXWFk;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ED9A9606A31D;
	Mon,  7 Dec 2026 08:52:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED9A9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=bCVOXWFk
Received: from [10.95.64.55] (unknown [52.172.102.253])
	by linux.microsoft.com (Postfix) with ESMTPSA id 8D5DD20B7178;
	Mon,  7 Dec 2026 00:52:29 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 8D5DD20B7178
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796633552;
	bh=hDw7gi3qTevH9CrqQY6OlL1IjyQm0H4cTxJ5vNZdNv8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=bCVOXWFkB07Hv7DVpUz2MqBlfn35XmUM18kQ1RUs5ncKlgq/h5IMnArGQ799XNhfj
	 T1Rh506YR/WhLCofB9MiOnL9x/IKMaIaDNoYZEXozHomfg2EVMwix0h9EZmA7zamDo
	 8xF+2Wen0jCulIR3y7PvoUGEPVeGWkd5RVFlsHOQ=
Message-ID: <f47ff465-f923-4a20-b207-437bcf6740df@linux.microsoft.com>
Date: Mon, 7 Dec 2026 14:22:28 +0530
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
Subject: Re: [PATCH] Drivers: hv: vmbus: free a channel once when its sysfs
 setup fails
To: Julius Bairaktaris <julius@bairaktaris.de>, linux-hyperv@vger.kernel.org
Cc: haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com,
 kys@microsoft.com, stephen@networkplumber.org, gregkh@linuxfoundation.org,
 juvazq@linux.microsoft.com, linmq006@gmail.com, linux-kernel@vger.kernel.org
References: <20261206230514.631151-1-julius@bairaktaris.de>
Content-Language: en-US
From: Naman Jain <namjain@linux.microsoft.com>
In-Reply-To: <20261206230514.631151-1-julius@bairaktaris.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/7/2026 4:35 AM, Julius Bairaktaris wrote:
> The channel is freed by the release callback of its kobject, which
> vmbus_add_channel_kobj() initializes. When kobject_init_and_add() or
> sysfs_create_group() fails there, it calls kobject_put(), which frees
> the channel (kfree_rcu()). Its callers then use the channel and free it
> again: vmbus_add_channel_work() unlinks and unmaps it under
> channel_mutex and calls free_channel(), which puts the kobject a second
> time, and vmbus_device_register() unregisters a device whose driver may
> still close the channel.
> 
> On the other error paths of vmbus_add_channel_work(), where the kobject
> was never initialized, free_channel() puts an uninitialized kobject:
> the kobject core warns and the channel is never freed.
> 
> When vmbus_device_register() fails, putting the device runs
> vmbus_device_release(), which passes the channel to
> hv_process_channel_removal(). For a channel the host has not rescinded
> that hits BUG_ON(!channel->rescind); for one it has, the channel is
> unlinked and freed there and then again by vmbus_add_channel_work().
> 
> Initialize the kobject when the channel is allocated, so that it holds
> the reference that free_channel() drops on every path, and leave that
> reference to the caller when adding it fails. Remove the attribute group
> only from a channel that is in sysfs. Detach the channel from the
> device before vmbus_device_register() puts it on failure, so that
> vmbus_add_channel_work() alone frees the channel.
> 
> Fixes: c2e5df616e1a ("vmbus: add per-channel sysfs info")
> Fixes: 8bc69f86328e ("Drivers: hv: vmbus: Fix memory leak in vmbus_add_channel_kobj")
> Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>

Sashiko's comments looks genuine to me. You may need to fix these in the
next version. Meanwhile, please look at this ongoing series as well,
which has some things common to what you are proposing.

https://lore.kernel.org/all/20261207060510.511998-1-ernis@linux.microsoft.com/

Thanks.

Regards,
Naman


> ---
> Found while reading the sub channel offer path for a netvsc fix; every
> path it changes needs an allocation failure (kobject_add(),
> sysfs_create_group(), kset_create_and_add() or device_register()) to be
> reached. Built with W=1 (x86_64), clean.
> 
> I used Claude (Anthropic) to help write these patches.
> 
>   drivers/hv/channel_mgmt.c |  8 +++----
>   drivers/hv/hyperv_vmbus.h |  2 ++
>   drivers/hv/vmbus_drv.c    | 49 +++++++++++++++++++++++++--------------
>   3 files changed, 36 insertions(+), 23 deletions(-)
> 
> diff --git a/drivers/hv/channel_mgmt.c b/drivers/hv/channel_mgmt.c
> index c42def04ac417..25814dbeb17d3 100644
> --- a/drivers/hv/channel_mgmt.c
> +++ b/drivers/hv/channel_mgmt.c
> @@ -368,6 +368,8 @@ static struct vmbus_channel *alloc_channel(void)
>   
>   	hv_ringbuffer_pre_init(channel);
>   
> +	vmbus_init_channel_kobj(channel);
> +
>   	return channel;
>   }
>   
> @@ -662,11 +664,7 @@ static void vmbus_process_offer(struct vmbus_channel *newchannel)
>   		if (newchannel->offermsg.offer.sub_channel_index == 0) {
>   			mutex_unlock(&vmbus_connection.channel_mutex);
>   			cpus_read_unlock();
> -			/*
> -			 * Don't call free_channel(), because newchannel->kobj
> -			 * is not initialized yet.
> -			 */
> -			kfree(newchannel);
> +			free_channel(newchannel);
>   			WARN_ON_ONCE(1);
>   			return;
>   		}
> diff --git a/drivers/hv/hyperv_vmbus.h b/drivers/hv/hyperv_vmbus.h
> index 33923621a5a3f..9ae5138065df6 100644
> --- a/drivers/hv/hyperv_vmbus.h
> +++ b/drivers/hv/hyperv_vmbus.h
> @@ -413,6 +413,8 @@ int vmbus_add_channel_kobj(struct hv_device *device_obj,
>   
>   void vmbus_remove_channel_attr_group(struct vmbus_channel *channel);
>   
> +void vmbus_init_channel_kobj(struct vmbus_channel *channel);
> +
>   void vmbus_channel_map_relid(struct vmbus_channel *channel);
>   void vmbus_channel_unmap_relid(struct vmbus_channel *channel);
>   
> diff --git a/drivers/hv/vmbus_drv.c b/drivers/hv/vmbus_drv.c
> index c8330fffb138c..bfdd942caa88d 100644
> --- a/drivers/hv/vmbus_drv.c
> +++ b/drivers/hv/vmbus_drv.c
> @@ -980,9 +980,12 @@ static void vmbus_device_release(struct device *device)
>   
>   	hv_debug_rm_dev_dir(hv_dev);
>   
> -	mutex_lock(&vmbus_connection.channel_mutex);
> -	hv_process_channel_removal(channel);
> -	mutex_unlock(&vmbus_connection.channel_mutex);
> +	/* No channel when vmbus_device_register() failed: its caller frees it */
> +	if (channel) {
> +		mutex_lock(&vmbus_connection.channel_mutex);
> +		hv_process_channel_removal(channel);
> +		mutex_unlock(&vmbus_connection.channel_mutex);
> +	}
>   	kfree(hv_dev);
>   }
>   
> @@ -2095,22 +2098,19 @@ int vmbus_add_channel_kobj(struct hv_device *dev, struct vmbus_channel *channel)
>   	u32 relid = channel->offermsg.child_relid;
>   	int ret;
>   
> +	/*
> +	 * The kobject holds the reference that keeps the channel alive, taken
> +	 * in vmbus_init_channel_kobj(). On failure it stays with the caller,
> +	 * which frees the channel with free_channel().
> +	 */
>   	kobj->kset = dev->channels_kset;
> -	ret = kobject_init_and_add(kobj, &vmbus_chan_ktype, NULL,
> -				   "%u", relid);
> -	if (ret) {
> -		kobject_put(kobj);
> +	ret = kobject_add(kobj, NULL, "%u", relid);
> +	if (ret)
>   		return ret;
> -	}
>   
>   	ret = sysfs_create_group(kobj, &vmbus_chan_group);
> -
>   	if (ret) {
> -		/*
> -		 * The calling functions' error handling paths will cleanup the
> -		 * empty channel directory.
> -		 */
> -		kobject_put(kobj);
> +		kobject_del(kobj);
>   		dev_err(device, "Unable to set up channel sysfs files\n");
>   		return ret;
>   	}
> @@ -2125,7 +2125,16 @@ int vmbus_add_channel_kobj(struct hv_device *dev, struct vmbus_channel *channel)
>    */
>   void vmbus_remove_channel_attr_group(struct vmbus_channel *channel)
>   {
> -	sysfs_remove_group(&channel->kobj, &vmbus_chan_group);
> +	if (channel->kobj.state_in_sysfs)
> +		sysfs_remove_group(&channel->kobj, &vmbus_chan_group);
> +}
> +
> +/*
> + * vmbus_init_channel_kobj - initialize the kobject that owns the channel
> + */
> +void vmbus_init_channel_kobj(struct vmbus_channel *channel)
> +{
> +	kobject_init(&channel->kobj, &vmbus_chan_ktype);
>   }
>   
>   /*
> @@ -2179,8 +2188,7 @@ int vmbus_device_register(struct hv_device *child_device_obj)
>   	ret = device_register(&child_device_obj->device);
>   	if (ret) {
>   		pr_err("Unable to register child device\n");
> -		put_device(&child_device_obj->device);
> -		return ret;
> +		goto err_put_device;
>   	}
>   
>   	/*
> @@ -2218,7 +2226,12 @@ int vmbus_device_register(struct hv_device *child_device_obj)
>   	kset_unregister(child_device_obj->channels_kset);
>   
>   err_dev_unregister:
> -	device_unregister(&child_device_obj->device);
> +	device_del(&child_device_obj->device);
> +
> +err_put_device:
> +	/* The caller frees the channel, vmbus_device_release() must not */
> +	child_device_obj->channel = NULL;
> +	put_device(&child_device_obj->device);
>   	return ret;
>   }
>   
> 
> base-commit: d5b89d55a322b632e2b465b392a4c1d9d338db9c

