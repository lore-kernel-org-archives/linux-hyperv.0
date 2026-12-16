Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429365;
	b=payc+z6LW/oDDIDxHHN717ATEDPqPL+G11Tle6BSxhJl5MEGAjHhnyOMhEhf9edx3w0X
	 k4APpDG+i8rkaponny2aGEtyamb5xb7VJZZ2UksQjshQaFAMGsjtk7GQe319Yo1yy5yEl
	 bnpsGL0tNrn/W36dA/mVON6qPev5sb/N2DIDrftXInbANQGBbwwQQJ9/PoNx3NMMeWj12
	 0DBWRVBvvgRbYEQDHn2e8TdUH0tkjPF6soQnmmxMlKZGebcm9jtNPx4/f2gTkdbI7jKpq
	 rkjd71iH+lr5A5nVK8lYXbQQE1XFzeN5Rrx+Gr1ay6Iqf7EmhcPlN/sHVQBvBfyW2Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429365;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FAJR9IuYLzycOj6B3QN7fyHMtIg9vXf9NBCYJSJtlys=;
	b=XpQGasIkzzFArnh98GcK5zA0a+sNT/GkqrzAkfxzerdSE0X+T9arks39ThBfjue6RLFa
	 5trM0d3GzPSvpA8lZXseJZdFoh50ezb5nwwfV8FfHDrFNS9Y24x3lwaeaMB+euKomi9wY
	 rf+xe9rs7Bs5pV5ixcLV70bpIac86XJn2/cEEziT4YUMTk092zoGDtRvyQzOhTD7Hxfih
	 9mxY9uqE2hK0cYcR/iJvDRGfSW3pSEVK/rloLj+Dskpt4guob2aRo6qt4GX04K7zeWP7A
	 TcWF7ZcIHUkoEbaXA0RnopKJZYQ5WShPUZpqxg8MMZCNEXtO383LrlQ/vTHozsFJWsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="F36YWW/m";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71509606A31D;
	Wed, 16 Dec 2026 13:56:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F36YWW/m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70E9C1F00936;
	Wed, 16 Dec 2026 13:56:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797429365;
	bh=FAJR9IuYLzycOj6B3QN7fyHMtIg9vXf9NBCYJSJtlys=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=F36YWW/mWbwn0BmrMiSd5XTUeZEQARCek8R04e2hZ8LC2FBodPGDDgFAIIPyboxpC
	 nvlVaAAueup4Dk5UTHiQ0Be02YBG1WTuD2ZQrhGNaw9XxzeHPqjwTdWUPNCrbxlaGt
	 ygZ1H0B/4dg7IW3r9bHqThh332uSH18P19g1/e1DkXhsyWJiaudkWUvmwaMGkKuFhL
	 0+Hq5UrohL/uXm0oImK5ShSSWMaPxaTyDEG60DXI5dM4qmiIp9/Acr8c8RjOhS5sNa
	 LTDZXmQG4wp/mQUbJRvXT7PILUpu+SOud0f2hBXEQRdPKk1fliJGl1Cf3GL4umkcAn
	 Ac1Bv6PbXWF6w==
Date: Wed, 16 Dec 2026 13:55:59 +0000
From: Simon Horman <horms@kernel.org>
To: Aditya Garg <gargaditya@linux.microsoft.com>
Cc: haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com,
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
	kuba@kernel.org, pabeni@redhat.com,
	shradhagupta@linux.microsoft.com, linux-hyperv@vger.kernel.org,
	netdev@vger.kernel.org, gargaditya@microsoft.com,
	ssengar@linux.microsoft.com, Amir Boussejra <amir@boussejra.com>
Subject: Re: [PATCH net v3] net: hv_netvsc: Preserve RSS indirection table
 across device recreation
Message-ID: <20261216135559.GD192805@horms.kernel.org>
References: <20261208111811.795852-1-gargaditya@linux.microsoft.com>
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
In-Reply-To: <20261208111811.795852-1-gargaditya@linux.microsoft.com>

On Tue, Dec 08, 2026 at 03:18:06AM -0800, Aditya Garg wrote:
> Changing the MTU, channel count or ring sizes, as well as suspend/resume,
> recreates the RNDIS device and frees the RSS indirection table. The
> replacement is zeroed, but the user-configured flag survives and prevents
> default initialization, directing all RX traffic to queue 0.
> 
> Save the custom table before teardown and restore it after host queue
> negotiation if its size and queue indices remain valid. Otherwise use
> defaults and report the lost configuration only after attachment succeeds.
> Preserve the cached RSS key across successful recreation.
> 
> If subchannel setup or RSS programming fails, keep the device usable but
> clear the active table and key caches and report the custom table lost
> after attachment succeeds. This prevents nonzero netlink retries from
> being skipped because they match settings that were not restored.
> 
> Also free the saved device information if detach fails during suspend,
> releasing the RSS snapshot and any retained BPF program reference.
> 
> Use GFP_KERNEL for the saved device information and RSS table allocations,
> as all callers run in sleepable context.
> 
> The lost-table notification uses ethtool_rxfh_indir_lost(), introduced by
> commit 0475f9e779b456 ("ethtool: Track user-provided RSS indirection table
> size").
> Backports to trees without that commit must adapt the user-configured
> state handling to the older IFF_RXFH_CONFIGURED mechanism.
> 
> Fixes: 4cab498f33f7 ("hv_netvsc: Allocate rx indirection table size dynamically")
> Reported-by: Amir Boussejra <amir@boussejra.com>
> Closes: https://lore.kernel.org/all/40fb2352-4859-4334-849b-f6a4229605a1@boussejra.com/
> Signed-off-by: Aditya Garg <gargaditya@linux.microsoft.com>
> ---
> Changes in v3:
> - Clear the cached RSS hash key in rndis_filter_device_add()'s single-channel
>   fallback, matching the subchannel failure path in netvsc_attach().
> - Log guidance to reconfigure both the RSS hash key and indirection table
>   after RSS restoration failure or fallback with an RSS table.
> - Update commit message.
> 
> Changes in v2:
> - Use GFP_KERNEL for the RSS table snapshot and the existing device-info
>   allocation.
> - Update the commit message to cover all recreation triggers, failed-suspend
>   cleanup, and the lost-table notification dependency for older backports.
> 
> v2: https://lore.kernel.org/all/20261203071129.396360-1-gargaditya@linux.microsoft.com/
> v1: https://lore.kernel.org/all/20261125065620.1604647-1-gargaditya@linux.microsoft.com/
> 
>  drivers/net/hyperv/hyperv_net.h   |  2 ++
>  drivers/net/hyperv/netvsc_drv.c   | 46 ++++++++++++++++++++++++++++++-
>  drivers/net/hyperv/rndis_filter.c | 37 +++++++++++++++++++------
>  3 files changed, 75 insertions(+), 10 deletions(-)
> 
> diff --git a/drivers/net/hyperv/hyperv_net.h b/drivers/net/hyperv/hyperv_net.h
> index 4841367fdab2..aef30cb52010 100644
> --- a/drivers/net/hyperv/hyperv_net.h
> +++ b/drivers/net/hyperv/hyperv_net.h
> @@ -182,6 +182,8 @@ struct netvsc_device_info {
>  	struct bpf_prog *bprog;
>  
>  	u8 rss_key[NETVSC_HASH_KEYLEN];
> +	u16 *rss_indir_table;
> +	u32 rss_indir_size;
>  };
>  
>  enum rndis_device_state {
> diff --git a/drivers/net/hyperv/netvsc_drv.c b/drivers/net/hyperv/netvsc_drv.c
> index 1d43c73fd73f..d2a1a38bd744 100644
> --- a/drivers/net/hyperv/netvsc_drv.c
> +++ b/drivers/net/hyperv/netvsc_drv.c
> @@ -928,10 +928,11 @@ static void netvsc_get_channels(struct net_device *net,
>  static
>  struct netvsc_device_info *netvsc_devinfo_get(struct netvsc_device *nvdev)
>  {
> +	struct net_device_context *ndc;
>  	struct netvsc_device_info *dev_info;
>  	struct bpf_prog *prog;

Please preserve reverse xmas tree - longest line to shortest - order
for local variable declarations.

>  
> -	dev_info = kzalloc_obj(*dev_info, GFP_ATOMIC);
> +	dev_info = kzalloc_obj(*dev_info);
>  
>  	if (!dev_info)
>  		return NULL;

...


> @@ -1023,6 +1040,7 @@ static int netvsc_attach(struct net_device *ndev,
>  	struct netvsc_device *nvdev;
>  	struct rndis_device *rdev;
>  	struct bpf_prog *prog;
> +	bool rss_failed = false;
>  	int ret = 0;
>  
>  	nvdev = rndis_filter_device_add(hdev, dev_info);

Ditto.

> @@ -1036,6 +1054,19 @@ static int netvsc_attach(struct net_device *ndev,
>  		if (ret) {
>  			nvdev->max_chn = 1;
>  			nvdev->num_chn = 1;
> +		} else {
> +			ret = rndis_filter_set_rss_param(nvdev->extension, dev_info->rss_key);

Please prefer lines less than 80 columns wide in Networking code
where it does not reduce readability (subjectively, that is the case here).

			ret = rndis_filter_set_rss_param(nvdev->extension,
			                                 dev_info->rss_key);

> +		}
> +
> +		if (ret) {
> +			netdev_err(ndev,
> +				   "unable to restore RSS parameters (ret %d); reconfigure both RSS hash key and indirection table.\n",

But leave strings unbroken (no need to update the line above).

> +				   ret);

...

pw-bot: changes-requested
