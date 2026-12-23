Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798053705;
	b=aTKTujw2FOFTe/ZaOYSIa308hy4tDbTGmwqNkmyEt310JHGD7vKt4BiCMQXe+SjCcAeq
	 cdfNDZU9ku1/kbEJsf8y9ZjKltD7BZ3AEyrho9pZ0kqVUt+HrLA0jgJEyy5URB5JZjblh
	 8k7v+D2iQeGzNRRbk3/OySh1TZqboHWU12FGPK/AOnjFrwsmatMTfHLBJa0bs/tDcXrHU
	 jCROyKRssGWCR+I7eaYdi/yap/dJAZ3x9UV1hBfq2DDNt+v6TJQCjNvL5v/vRvEbwfxvO
	 0PfEx3OAzh2kCK+zVMSZ1mHD/Wb58R42BLN8f1phfsvLC+5Qvbbg0rc+Tyrq5N+ooyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798053705;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=VKqFFpxcXjgVgQotvlFEYTgNQhegoqnWIWSVuG9e9Mw=;
	b=KG69x/DII4IW20FJHgbpViW0LwEoDZQ3Atb+xwz8p1KFdj4kzgpIs9orNMDw2AJwm9Oa
	 WtdQooD8DUpMBrBglxDDBfBahFbi8HIi0Xw7UAKNmHbR6wHrPMTFkcBEjrQ7SRRPaDVyp
	 Db3/4q9+iq77D4VHvhcwVbCA6rbw6RvodVwKlwoRzqNsdFbsayl1EkJ1JlD7iMDhl6QLf
	 notzj+QRgWWpkhtTeO/XaI0cdNfHT+l2FTreA8vy0kloR3G2tdKk6X23on+23+BYlbVa6
	 24jVu3UyjQBJDawhJexW7ew4QQGhuGmmrrdP7srbTQagSxmg350VWLqXH+EhnLrXnpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FZTitJbi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38170606A31A;
	Wed, 23 Dec 2026 19:21:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FZTitJbi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 898F31F000D9;
	Wed, 23 Dec 2026 19:21:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798053704;
	bh=VKqFFpxcXjgVgQotvlFEYTgNQhegoqnWIWSVuG9e9Mw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FZTitJbiR2LganW/7fZO24hpVECs0T98LpXWKhsNNC9EnZNwbYY7cgBLIiztGiHOT
	 KOsx9S713PyTyNQCR06l0uJvP8GZdNseGIZJHc4WXTKA2DH/cUbVZpaoj3I1QTdTmW
	 MkrOsD7Be0QZO9RB5yKhwm+wItBiOHs1Gv3Q2tOw1caLWly8AM5HlSEHEjXqUhUzFP
	 +3IqkrEgbT2BRL/8uo3goOOHESPNT2paN2hKyRxYRGpiSqe9qECxKtebxn3ws7Vbzk
	 3QcJLyVcdcbCjjDhUqNWde5N9fR5IdWO/YGCIACcl7Mi8dBqLz7/DRBvcqNfj4WpIF
	 3W8dGTHuBXwGg==
Date: Wed, 23 Dec 2026 14:21:42 -0500
From: Hamza Mahfooz <hamza@kernel.org>
To: Erni Sri Satya Vennela <ernis@linux.microsoft.com>
Cc: linux-hyperv@vger.kernel.org, netdev@vger.kernel.org,
	haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com,
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
	kuba@kernel.org, pabeni@redhat.com, juvazq@linux.microsoft.com,
	linmq006@gmail.com, gregkh@linuxfoundation.org, kys@microsoft.com,
	stephen@networkplumber.org, mikelley@microsoft.com,
	shradhagupta@linux.microsoft.com, parri.andrea@gmail.com,
	julius@bairaktaris.de
Subject: Re: [PATCH v2 8/9] net: hv_netvsc: abort primary channel NVSP waits
 on rescind
Message-ID: <21e11de1-850e-4fde-aa8c-75d24f51e029-hamza@kernel.org>
References: <20261222125904.95118-1-ernis@linux.microsoft.com>
 <20261222125904.95118-9-ernis@linux.microsoft.com>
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
In-Reply-To: <20261222125904.95118-9-ernis@linux.microsoft.com>

On Tue, Dec 22, 2026 at 04:58:59AM -0800, Erni Sri Satya Vennela wrote:
> NVSP negotiation, buffer setup and datapath switching can wait forever
> if the primary channel is rescinded before the host responds. A waiter
> holding RTNL can block device removal.
> 

There is one more wait like this, in netvsc_vf_changed(), right before
it calls netvsc_switch_datapath():

	if (vf_is_up && !net_device_ctx->vf_alloc) {
		netdev_info(ndev, "Waiting for the VF association from host\n");
		wait_for_completion(&net_device_ctx->vf_add);
	}

A rescind check alone wouldn't be enough here, though. Since, vf_alloc
is also 0 after the host has taken the VF away, and then the wait only
ends once the host offers a VF again. So, I would suggest a timeout.

Hamza

> Check for rescind at one-second intervals while waiting for a response.
> Return -ENODEV on rescind and pass it back from version negotiation.
> Log the message type without reading the shared packet on abort, and
> check for rescind before reusing the packet.
> 
> On initialization failure, stop callbacks and disable and delete
> primary NAPI before closing a channel that opened successfully.
> Export the callback reset helper for modular builds.
> 
> Signed-off-by: Erni Sri Satya Vennela <ernis@linux.microsoft.com>
> ---
> Changes in v2:
> - Stop NVSP version negotiation on -ENODEV and pass the error back.
> - Pass the message type by value for abort logging.
> - Check for rescind before reusing the shared NVSP packet for datapath
>   switching or subchannel setup.
> ---
>  drivers/hv/channel.c              |  1 +
>  drivers/net/hyperv/netvsc.c       | 63 +++++++++++++++++++++++++------
>  drivers/net/hyperv/rndis_filter.c |  3 ++
>  3 files changed, 56 insertions(+), 11 deletions(-)
> 
> diff --git a/drivers/hv/channel.c b/drivers/hv/channel.c
> index d7c7aef03..484064014 100644
> --- a/drivers/hv/channel.c
> +++ b/drivers/hv/channel.c
> @@ -1103,6 +1103,7 @@ void vmbus_reset_channel_cb(struct vmbus_channel *channel)
>  	/* Re-enable tasklet for use on re-open */
>  	tasklet_enable(&channel->callback_event);
>  }
> +EXPORT_SYMBOL_GPL(vmbus_reset_channel_cb);
>  
>  static int vmbus_close_internal(struct vmbus_channel *channel)
>  {
> diff --git a/drivers/net/hyperv/netvsc.c b/drivers/net/hyperv/netvsc.c
> index d1534a16c..d4f645132 100644
> --- a/drivers/net/hyperv/netvsc.c
> +++ b/drivers/net/hyperv/netvsc.c
> @@ -31,6 +31,24 @@
>  
>  static struct workqueue_struct *netvsc_wq;
>  
> +static int netvsc_wait_for_nvsp_response(struct hv_device *device,
> +					 struct netvsc_device *net_device,
> +					 u32 msg_type)
> +{
> +	struct net_device *ndev = hv_get_drvdata(device);
> +
> +	while (!wait_for_completion_timeout(&net_device->channel_init_wait, HZ)) {
> +		if (READ_ONCE(device->channel->rescind)) {
> +			netdev_err(ndev,
> +				   "NVSP message 0x%x aborted, channel rescinded\n",
> +				   msg_type);
> +			return -ENODEV;
> +		}
> +	}
> +
> +	return 0;
> +}
> +
>  /*
>   * Switch the data path from the synthetic interface to the VF
>   * interface.
> @@ -47,6 +65,9 @@ int netvsc_switch_datapath(struct net_device *ndev, bool vf)
>  	if (!vf)
>  		net_device_ctx->data_path_is_vf = vf;
>  
> +	if (READ_ONCE(dev->channel->rescind))
> +		return -ENODEV;
> +
>  	memset(init_pkt, 0, sizeof(struct nvsp_message));
>  	init_pkt->hdr.msg_type = NVSP_MSG4_TYPE_SWITCH_DATA_PATH;
>  	if (vf)
> @@ -87,7 +108,11 @@ int netvsc_switch_datapath(struct net_device *ndev, bool vf)
>  		}
>  	}
>  
> -	wait_for_completion(&nv_dev->channel_init_wait);
> +	ret = netvsc_wait_for_nvsp_response(dev, nv_dev,
> +					    NVSP_MSG4_TYPE_SWITCH_DATA_PATH);
> +	if (ret)
> +		return ret;
> +
>  	net_device_ctx->data_path_is_vf = vf;
>  
>  	return 0;
> @@ -443,7 +468,10 @@ static int netvsc_init_buf(struct hv_device *device,
>  		goto cleanup;
>  	}
>  
> -	wait_for_completion(&net_device->channel_init_wait);
> +	ret = netvsc_wait_for_nvsp_response(device, net_device,
> +					    NVSP_MSG1_TYPE_SEND_RECV_BUF);
> +	if (ret)
> +		goto cleanup;
>  
>  	/* Check the response */
>  	resp = &init_packet->msg.v1_msg.send_recv_buf_complete;
> @@ -549,7 +577,10 @@ static int netvsc_init_buf(struct hv_device *device,
>  		goto cleanup;
>  	}
>  
> -	wait_for_completion(&net_device->channel_init_wait);
> +	ret = netvsc_wait_for_nvsp_response(device, net_device,
> +					    NVSP_MSG1_TYPE_SEND_SEND_BUF);
> +	if (ret)
> +		goto cleanup;
>  
>  	/* Check the response */
>  	if (init_packet->msg.v1_msg.
> @@ -623,7 +654,10 @@ static int negotiate_nvsp_ver(struct hv_device *device,
>  	if (ret != 0)
>  		return ret;
>  
> -	wait_for_completion(&net_device->channel_init_wait);
> +	ret = netvsc_wait_for_nvsp_response(device, net_device,
> +					    NVSP_MSG_TYPE_INIT);
> +	if (ret)
> +		return ret;
>  
>  	if (init_packet->msg.init_msg.init_complete.status !=
>  	    NVSP_STAT_SUCCESS)
> @@ -674,12 +708,16 @@ static int netvsc_connect_vsp(struct hv_device *device,
>  	init_packet = &net_device->channel_init_pkt;
>  
>  	/* Negotiate the latest NVSP protocol supported */
> -	for (i = ARRAY_SIZE(ver_list) - 1; i >= 0; i--)
> -		if (negotiate_nvsp_ver(device, net_device, init_packet,
> -				       ver_list[i])  == 0) {
> +	for (i = ARRAY_SIZE(ver_list) - 1; i >= 0; i--) {
> +		ret = negotiate_nvsp_ver(device, net_device, init_packet,
> +					 ver_list[i]);
> +		if (ret == -ENODEV)
> +			goto cleanup;
> +		if (!ret) {
>  			net_device->nvsp_version = ver_list[i];
>  			break;
>  		}
> +	}
>  
>  	if (i < 0) {
>  		ret = -EPROTO;
> @@ -1799,6 +1837,7 @@ struct netvsc_device *netvsc_device_add(struct hv_device *device,
>  	struct netvsc_device *net_device;
>  	struct net_device *ndev = hv_get_drvdata(device);
>  	struct net_device_context *net_device_ctx = netdev_priv(ndev);
> +	bool channel_open = false;
>  
>  	net_device = alloc_net_device();
>  	if (!net_device)
> @@ -1868,6 +1907,8 @@ struct netvsc_device *netvsc_device_add(struct hv_device *device,
>  		goto cleanup;
>  	}
>  
> +	channel_open = true;
> +
>  	/* Channel is opened */
>  	netdev_dbg(ndev, "hv_netvsc channel opened successfully\n");
>  
> @@ -1889,14 +1930,14 @@ struct netvsc_device *netvsc_device_add(struct hv_device *device,
>  close:
>  	RCU_INIT_POINTER(net_device_ctx->nvdev, NULL);
>  
> -	/* Now, we can close the channel safely */
> -	vmbus_close(device->channel);
> -
>  cleanup:
> +	vmbus_reset_channel_cb(device->channel);
> +	netvsc_napi_disable(&net_device->chan_table[0]);
>  	netif_queue_set_napi(ndev, 0, NETDEV_QUEUE_TYPE_TX, NULL);
>  	netif_queue_set_napi(ndev, 0, NETDEV_QUEUE_TYPE_RX, NULL);
> -	netvsc_napi_disable(&net_device->chan_table[0]);
>  	netif_napi_del(&net_device->chan_table[0].napi);
> +	if (channel_open)
> +		vmbus_close(device->channel);
>  
>  cleanup2:
>  	/*
> diff --git a/drivers/net/hyperv/rndis_filter.c b/drivers/net/hyperv/rndis_filter.c
> index ecd33ccc5..64123b8ec 100644
> --- a/drivers/net/hyperv/rndis_filter.c
> +++ b/drivers/net/hyperv/rndis_filter.c
> @@ -1289,6 +1289,9 @@ int rndis_set_subchannel(struct net_device *ndev,
>  
>  	ASSERT_RTNL();
>  
> +	if (READ_ONCE(hv_dev->channel->rescind))
> +		return -ENODEV;
> +
>  	memset(init_packet, 0, sizeof(struct nvsp_message));
>  	init_packet->hdr.msg_type = NVSP_MSG5_TYPE_SUBCHANNEL;
>  	init_packet->msg.v5_msg.subchn_req.op = NVSP_SUBCHANNEL_ALLOCATE;
> -- 
> 2.34.1
> 
