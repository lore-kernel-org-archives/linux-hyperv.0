Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797916876;
	b=RKlVQh+fO90ZV6HxrpeXaZHG/ySbFcPUBPCFFulJ1wAsLqR9n8IcgeOxFOw9/02IwgG/
	 iWyvpMknZyX+zK954UnGgfvZjsUnEM+fWOyVoJ/QZPH1bI+qA78Q84LJ3B8UN/ERxJQ/e
	 CzclyI81HAudRLWyDVbP2ASYyk58HAz0599N/nKhGlGP844gInyZ8NlJ9m+2wr1sAU1iz
	 ko3NYudaeZwklPBAlu7BF1vd5NEwGQfPVYUUMJdDwuGkdteg5cQCh5fz6FWVJ/8A2Yf2X
	 UQeyElswiTzkrEGDBPERTd5QF/XMSBNb7Yd4NDVKXEMq7bzO9H3boG2Kbz2nAecJg0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797916876;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=I44LbYH5GdcnWeJju8aOKBK7hhhuG7tEE9h4lA8vvhM=;
	b=CAGGhkSH2oC3MCFkag5HbFWZER6QamCDmCy0S+TfNpytEZRXqZoUc/l1wviLHZ92gWqK
	 baqz+8cqfKVwtObMx+DNnEuwuisP/Zhh1RMQr+IrLzPtpZyipNtQAFf6LtZXlf0tcm1Mg
	 nH+Xg6T3lKXNMlS1HTr/PNS14O6SoqjHUJxoATOXmudXyWGAsxJPUKs2bQzO3GbzPyDEc
	 p2RqeDvIZfIr4YFjJUSy8bAZz9kEKXLvl4a3I/DtSetW554UchX+BWu3Tb1LvdOKy2219
	 Qwn9Sa4q74nUWfOD5XvUbyDhTrx6eFAR9pB9BAModhsQlqzwQi918zQNnGgFi0C4H0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=bafsvCPN;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 44F31606A31A;
	Tue, 22 Dec 2026 05:21:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44F31606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=bafsvCPN
Received: from [192.168.1.200] (unknown [182.70.187.208])
	by linux.microsoft.com (Postfix) with ESMTPSA id D69B720B7166;
	Mon, 21 Dec 2026 21:21:10 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com D69B720B7166
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797916875;
	bh=I44LbYH5GdcnWeJju8aOKBK7hhhuG7tEE9h4lA8vvhM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=bafsvCPNc0R44IqovFLAU1cJn9VsVyRtJ9Y0ARe51t+lRL9vs08+VXBHHlMfj2ZNH
	 9ERAkZNf/TJZzP7HGuD7e08+4P1wNiKzkjcZ1BewWGVv7r/KdX43NoQFznbQEZkNlA
	 h/EPa+9DX2Xfa7dLfs8ARIkIW+fmouLVbV3481GY=
Message-ID: <d21778cb-f8ce-4686-842b-f112ef951c98@linux.microsoft.com>
Date: Tue, 22 Dec 2026 10:51:09 +0530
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
To: netdev-bot+sashiko@kernel.org
Cc: haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, shradhagupta@linux.microsoft.com,
 horms@kernel.org, linux-hyperv@vger.kernel.org, netdev@vger.kernel.org,
 gargaditya@microsoft.com, ssengar@linux.microsoft.com, amir@boussejra.com,
 sahilchandna@linux.microsoft.com
References: <20261217062839.273246-1-gargaditya@linux.microsoft.com>
 <179784051104.3147.6106714091256836900@kernel.org>
Content-Language: en-US
From: Aditya Garg <gargaditya@linux.microsoft.com>
In-Reply-To: <179784051104.3147.6106714091256836900@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 21-12-2026 13:38, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 3 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] After a subchannel or RSS setup failure, the patch sets the
>    cached Toeplitz key to all zeros, and nothing stops that zero key from…
> - [Medium] In netvsc_attach()
>    (drivers/net/hyperv/netvsc_drv.c:1062-1071), the `if (ret)` failure…
> - [Medium] net: hv_netvsc: stale rss_key cache on 1-channel
>    netvsc_attach()
> 
> --
> 
> net: hv_netvsc: Preserve RSS indirection table across device recreation
> 
> The patch saves a user-configured RSS indirection table before the RNDIS
> device is torn down. It restores the table after subchannel negotiation
> when it is still valid, and keeps the cached RSS key across recreation.
> On subchannel or RSS programming failure, it clears the cached table and
> key and reports the custom table as lost.
> 
> Closes: https://lore.kernel.org/all/40fb2352-4859-4334-849b-f6a4229605a1@boussejra.com/
> 
>> diff --git a/drivers/net/hyperv/netvsc_drv.c b/drivers/net/hyperv/netvsc_drv.c
>> index 1d43c73fd73f1..4c80d03df2973 100644
>> --- a/drivers/net/hyperv/netvsc_drv.c
>> +++ b/drivers/net/hyperv/netvsc_drv.c
> 
> [ ... ]
> 
>> @@ -1036,6 +1053,21 @@ static int netvsc_attach(struct net_device *ndev,
>>   		if (ret) {
>>   			nvdev->max_chn = 1;
>>   			nvdev->num_chn = 1;
>> +		} else {
>> +			ret = rndis_filter_set_rss_param(nvdev->extension,
>> +							 dev_info->rss_key);
>> +		}
>> +
>> +		if (ret) {
>> +			netdev_err(ndev,
>> +				   "unable to restore RSS parameters (ret %d); reconfigure both RSS hash key and indirection table.\n",
>> +				   ret);
>> +			/* Do not report the saved parameters as restored. */
>> +			memset(ndev_ctx->rx_table, 0, ndev_ctx->rx_table_sz *
>> +			       sizeof(*ndev_ctx->rx_table));
> 
> [Severity: Medium]
> Does this leave rndis_device->rss_key holding a key that the host never
> received when the device is recreated with a single channel?
> 
> Suppose the host advertises RSS (rsscap.num_recv_que >= 2), but
> device_info->num_chn is 1 or only one CPU is online. Then
> rndis_filter_device_add() allocates rx_table with a non-zero
> rx_table_sz, sets num_chn to 1, skips the subchannel loops and returns
> normally. The out: label that clears the cached key is not reached, so
> the key copied here stays.
> 
> netvsc_attach() then skips both rndis_set_subchannel() and
> rndis_filter_set_rss_param(), since both sit under the num_chn > 1
> check. The new RNDIS instance is never sent
> OID_GEN_RECEIVE_SCALE_PARAMETERS.
> 
> This is easy to reach. One way is to set a key and then drop to one
> channel with ethtool -L. Another is to change the MTU or ring sizes,
> or suspend and resume, while the device runs with one channel.
> 
> After that, netvsc_get_rxfh() reports the old key as if it were
> active. netvsc_set_rxfh() still accepts updates on this device,
> because it only checks rx_table_sz. However, a netlink RSS_SET
> carrying the same key is dropped by ethnl_rss_set(), because it
> matches what get_rxfh returned, so ops->set_rxfh() is never called.
> The user has to set a different key first before anything reaches the
> host.
> 
> The commit message says the failure paths clear these caches so that
> retries are not skipped for settings that were not restored. This
> single-channel path is not a failure, but it ends up in that same
> state.
> 
> Before this patch the cache stayed zero here. get_rndis_device()
> zero-allocates it, and rndis_set_rss_param_msg() only copies the key
> in once the host accepts it.
> 
> Should netvsc_attach() program RSS whenever ndev_ctx->rx_table_sz is
> non-zero, regardless of num_chn? Or should this memcpy be dropped,
> leaving rndis_filter_set_rss_param() to fill the cache on success?
> 

The key is cleared on the failure fallbacks. The single-channel case
here is a requested configuration, not a failure: the configured key is
kept so that it is programmed when subchannels are set up again.
Without this copy, the cache would be all zeros and a later channel
increase would program a zero key to the host, as happened before this
patch. With a single channel there is nothing to steer, so skipping a
same-key update in this state has no effect on traffic.

> [Severity: Medium]
> Should rx_table be zeroed when rndis_set_subchannel() succeeded and only
> rndis_filter_set_rss_param() failed?
> 
> This if (ret) block handles two cases. If rndis_set_subchannel() failed,
> num_chn is forced to 1, and an all-zero table is the same as the default.
> 
> If rndis_set_subchannel() succeeded, num_chn > 1 and
> netif_set_real_num_rx_queues(ndev, nvdev->num_chn) has already run. The
> all-zero table then points every bucket at queue 0 even though several RX
> queues exist. This also happens when RSS was never user-configured.
> 
> When the table was user-configured, netvsc_attach() then calls
> ethtool_rxfh_indir_lost(). That sets rss_indir_user_size = 0, so the
> ethtool core assumes the default spread is active. Meanwhile
> netvsc_get_rxfh() reports the all-zero table.
> 
> A later key-only update (ethtool -X ethX hkey ..., so rxfh->indir is NULL)
> goes through netvsc_set_rxfh(). It skips the indirection block and sends
> the stored all-zero rx_table to the host:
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
> RSS is enabled again, but every bucket still steers to queue 0.
> 
> Before this patch, the table stayed at its defaults after this failure.
> Would filling it with ethtool_rxfh_indir_default(i, nvdev->num_chn)
> instead of zero match both what ethtool_rxfh_indir_lost() implies and the
> real queue count?
> 

This is the same failure-path policy discussed for v3. When the RSS
parameters cannot be restored, both cached values are cleared so they
are not reported as restored and matching retries are not skipped.
Substituting defaults would be no more accurate, because the host did
not accept them either. Recovery requires explicitly reconfiguring both
the key and the indirection table.

>> +			memset(nvdev->extension->rss_key, 0,
>> +			       NETVSC_HASH_KEYLEN);
> 
> [Severity: Medium]
> Can this zeroed key be programmed into the host later?
> 
> After this memset, rdev->rss_key is all zeros. The out: label of
> rndis_filter_device_add() does the same thing with:
> 
> 	memset(rndis_device->rss_key, 0, NETVSC_HASH_KEYLEN);
> 
> The next successful recreation through netvsc_change_mtu(),
> netvsc_set_channels(), netvsc_set_ringparam() or suspend/resume carries
> the zero key forward:
> 
> netvsc_devinfo_get()
>      memcpy(dev_info->rss_key, nvdev->extension->rss_key, ...);
> rndis_filter_device_add()
>      memcpy(rndis_device->rss_key, device_info->rss_key, ...);
> netvsc_attach()
>      rndis_filter_set_rss_param(nvdev->extension, dev_info->rss_key);
>          rndis_set_rss_param_msg()
>              memcpy(keyp, rss_key, NETVSC_HASH_KEYLEN);
> 
> An indirection-only update such as "ethtool -X ethX equal N" with no hkey
> also uses it. In that case netvsc_set_rxfh() falls back to
> key = rndis_dev->rss_key.
> 
> A similar path exists at probe time. If rndis_set_subchannel(rdev->ndev,
> nvdev, NULL) fails in netvsc_subchan_work(), netvsc_hash_key is never
> programmed. The cached key stays zero, and a later set_channels programs
> it.
> 
> With an all-zero Toeplitz key, every packet hashes to 0 and lands in
> rx_table[0], so all RX traffic goes to queue 0. That is the symptom this
> patch is meant to fix.
> 
> If the host accepts the request, nothing is logged. A user who never set a
> key cannot easily get back to netvsc_hash_key, because the driver does not
> expose it.
> 
> A zero key was already possible on these failure paths before this patch,
> since rndis_device is kzalloc'd. However, this patch now uses zero on
> purpose as the key after a failure.
> 
> Would falling back to netvsc_hash_key when the cached or saved key is all
> zeros avoid this?
> 

As discussed for v3, a partial update or a later recreation can reuse
the zeroed values; recovery under this policy requires explicitly
reconfiguring both the key and the indirection table. The probe-time
case is pre-existing and can be addressed in a separate patch.

>> +			rss_failed = true;
>>   		}
>>   	}
>>
> 

