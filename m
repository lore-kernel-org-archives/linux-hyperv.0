Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796709939;
	b=SsJ0Ybc1SQlkjNohnVKBSIaIs8gpstSQ+xqpJ8lXGoXFgba+ZYfNR3JBa24ROzIP4Fp1
	 W88tpnz6PjDo6+wmTlVzT6R/CYcK//H2LVMaS9grO5a72KEKOoHAj1qTbVRip4SA6vA5j
	 kUnGiBeRaKNDAo2+jXcA2KHg57m4XKE6T+c1XeqhgQgq3coTI/u1taJfjW3pbmjjhru/t
	 G+wFDFlS/+2iob5F7MqbmO7Ve5M/BanF0VTyQZNwDn3SAQTlIjgz1saem7yUgEH9ov88t
	 GJ5HHex/GT/tf3uODlz9bs4Uo7d7W87z4nKa6aEdwiS9tx56SXP9gWz+UHaA1egsQAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796709939;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aug/IE4aIswyuwJQKoWO4A+b6+DGf+Ux9Euc02TLjNk=;
	b=kGP1dv6SxFjTlcA6V2DZoCT7YTlpPW3+tEQDw2IF0o9yJoc+NQFTFZzVFB1DNL0Fx4W+
	 MnnJlscVOfw0E44FpTclFWpHthwokPnr04U3qm0GIzUvwVtJDMkJ6IWs+JP4DiRIwSqQ2
	 TcyV8dQXMzmPn4rNGXEE+0P3u/8mjNNiEvtVpGlN5nOcVlxFwLXej+PbvL3sZ69iNqK/c
	 3nmItd7qklVt7MNrULGzcPXIL/6sLAIDoHotkDdQQ4/Or7wT/DXPtPAO0+ZiSYORiUlER
	 kHPme/L6AklNNS5vGxtbrW6GfWA1j7CMFkyRMJyOKNwxVWJWLV90f7piVffr9lfaIIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BowaJB+i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65FF8606A31D
	for <linux-hyperv@vger.kernel.org>; Tue,  8 Dec 2026 06:05:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BowaJB+i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF71E1F00936;
	Tue,  8 Dec 2026 06:05:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796709939;
	bh=aug/IE4aIswyuwJQKoWO4A+b6+DGf+Ux9Euc02TLjNk=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=BowaJB+i/qBWPZfOKFBP9z9oj2B6soGhZQgW1KMBjqzOPHT5lGWAL0HZGtbIcQnfX
	 e3y201VhIhHY82b+6L9VJS1iou+is0Y6ptAr6E6UkAun/BZ6V2JScQ3hd2ZKVE/udF
	 9FqJzVp489yq0jQCuFPpK3iZkqFVXFJYZs/9JH+Mqtez8FoH+RC1Cm9ogW3SVuHJR+
	 DxAUFSWd+ETAkUxabIZVSU06tws/VaGKV+t9xDXsB1YHvjsh9Q23cN1omT/RXmDio+
	 zy7JZ+s6+AlSK8nFoaOGvbbro5n0LUIorRVJQcGa8qbkViWYgwr5wJuv9d8Hw4qWjf
	 BWS0YLsqdxXcw==
Message-ID: <sashiko-outbox-255854@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 8/9] net: hv_netvsc: abort primary channel NVSP waits on
 rescind
Reply-To: sashiko-reviews@lists.linux.dev
To: "Erni Sri Satya Vennela" <ernis@linux.microsoft.com>, linux-hyperv@vger.kernel.org
In-Reply-To: <20261207060510.511998-9-ernis@linux.microsoft.com>
References: <20261207060510.511998-1-ernis@linux.microsoft.com>
 <20261207060510.511998-9-ernis@linux.microsoft.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 06:05:38 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net: hv_netvsc: netvsc_connect_vsp() masks -ENODEV as -EPROTO
  on rescind
- [Medium] net: hv_netvsc: data race on channel_init_pkt after rescind
  wait abort
--

commit c603e9536965f54a0b3492778a3347893b6f0f54
Author: Erni Sri Satya Vennela <ernis@linux.microsoft.com>

net: hv_netvsc: abort primary channel NVSP waits on rescind

This commit replaces indefinite waits on channel_init_wait with a helper th=
at
polls in one-second intervals and returns -ENODEV if the primary channel is
rescinded.  It also reorders initialization error cleanup in
netvsc_device_add() to reset channel callbacks and disable NAPI before clos=
ing
an opened channel.

> diff --git a/drivers/net/hyperv/netvsc.c b/drivers/net/hyperv/netvsc.c
> index a8f119734d0cb..3855fbecdc1d3 100644
> --- a/drivers/net/hyperv/netvsc.c
> +++ b/drivers/net/hyperv/netvsc.c
> @@ -31,6 +31,23 @@
> =20
>  static struct workqueue_struct *netvsc_wq;
> =20
> +static int netvsc_wait_for_nvsp_response(struct hv_device *device,
> +					 struct netvsc_device *net_device)
> +{
> +	struct net_device *ndev =3D hv_get_drvdata(device);
> +
> +	while (!wait_for_completion_timeout(&net_device->channel_init_wait, HZ)=
) {
> +		if (device->channel->rescind) {
> +			netdev_err(ndev,
> +				   "NVSP message 0x%x aborted, channel rescinded\n",
> +				   net_device->channel_init_pkt.hdr.msg_type);
> +			return -ENODEV;
> +		}
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
Can reading net_device->channel_init_pkt.hdr.msg_type here race with
netvsc_send_completion()?

When a channel is rescinded, vmbus_onoffer_rescind() calls
vmbus_reset_channel_cb() and sets channel->rescind via
vmbus_rescind_cleanup().  vmbus_reset_channel_cb() stops future ISR callbac=
ks,
but does not wait for an already-scheduled netvsc_poll() softirq on another
CPU:

CPU0                              CPU1 (<softirq>)
netvsc_wait_for_nvsp_response()   netvsc_poll()
  wait_for_completion_timeout()     netvsc_send_completion()
  /* times out; rescind is true */
  if (device->channel->rescind)
    netdev_err(...,                 memcpy(&net_device->channel_init_pkt,
      channel_init_pkt.hdr.msg_type)  nvsp_packet, ...)  <-- data race

This data race can log a torn or corrupted msg_type.  In addition, because
netvsc_connect_vsp() keeps iterating after -ENODEV while NAPI is still acti=
ve,
the next negotiate_nvsp_ver() call can memset() channel_init_pkt concurrent=
ly
with that memcpy().  A follow-up netvsc_switch_datapath() after a rescind
abort can similarly memset() channel_init_pkt while an in-flight
netvsc_send_completion() reads pkt_rqst->hdr.msg_type.

Passing the sent msg_type by value to netvsc_wait_for_nvsp_response() and
breaking out of the netvsc_connect_vsp() loop on -ENODEV would avoid the
init-path races.

[ ... ]

> @@ -621,7 +645,9 @@ static int negotiate_nvsp_ver(struct hv_device *devic=
e,
>  	if (ret !=3D 0)
>  		return ret;
> =20
> -	wait_for_completion(&net_device->channel_init_wait);
> +	ret =3D netvsc_wait_for_nvsp_response(device, net_device);
> +	if (ret)
> +		return ret;
> =20
>  	if (init_packet->msg.init_msg.init_complete.status !=3D
>  	    NVSP_STAT_SUCCESS)

[Severity: Medium]
Does netvsc_connect_vsp() mask this -ENODEV as -EPROTO?

Its loop ignores the error returned by negotiate_nvsp_ver(), retries every
remaining older NVSP version on the rescinded channel, and then overwrites =
the
error with -EPROTO:

drivers/net/hyperv/netvsc.c:netvsc_connect_vsp() {
    ...
	for (i =3D ARRAY_SIZE(ver_list) - 1; i >=3D 0; i--)
		if (negotiate_nvsp_ver(device, net_device, init_packet,
				       ver_list[i])  =3D=3D 0) {
			net_device->nvsp_version =3D ver_list[i];
			break;
		}

	if (i < 0) {
		ret =3D -EPROTO;
		goto cleanup;
	}
    ...
}

Besides the redundant negotiation attempts on a rescinded channel, returning
-EPROTO instead of -ENODEV causes call_driver_probe() to log a spurious pro=
be
failure error rather than handling -ENODEV quietly.  Breaking out of the lo=
op
and propagating ret on -ENODEV would preserve the expected error code.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207060510.5119=
98-1-ernis@linux.microsoft.com?part=3D8
