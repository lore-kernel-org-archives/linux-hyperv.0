Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797135674;
	b=itFJZJDLlh2fgQNrVdK3XRFG+g7HIjJi8T7BgbU2GCcBHZQjpRGbi4kn3nil3uH6yH1M
	 C2gjt91G0eSHq7qfufv8DK8xnVgJanOkSzF3sZdUEjtCsLt/vgLypLRZSpXJtvjPCzOj0
	 xOLgPQ+bxBSQXHELwHXEaHVk613t+PzJaeWY5MpPfb+aPOJQOsYbK6xQ4Eyd1stYY1GKp
	 AcOU8ph44/AZS0epukSSQiMruZs1grUF8Wxf8r98E5Ot+Tve8cgCY4vAgdy4EJKABbL5o
	 PqKiymgO3ckWqOu/h5lUYqrPrYMDweBHlBT1sNzmdwhKFc3UP9kzhTVc8rS92wHUnBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797135674;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=28x3r4uVzVRStILvs7a0ISkPFdc3onxYc+bb0VexoKk=;
	b=MyoK9ppwet7GOf/LYSm9ZlbTVveqAKafnjPKQx5bC7NQ0TskeLJm4RbYG8yg2JWknu78
	 CGY/iqWZzRMIcHNoDrRqeBQ1TdR5vzx8fUS/Q7TEUKM15uMjw458u4LCd5WXJdAGzslnQ
	 uNrTWuCprhDPLy1bC66eWHJWWsXIBJ1nPXkNtyUzamlDwR/RwIi0Qokkv4jLomgj4Wk9q
	 0cS3VD3PNBIj8cZJBy35rTl0Wwy1a+8nVmu9bAfEPVzrEtP64sPO3drZEYCPejv7pGc3W
	 5VVRYUey+bdManGILAVtyVV+m18c3SVdhOv3sgabi6TW2t747uWCvmcloeJHzhi4gXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="TzQTfmc/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48795606A31D
	for <linux-hyperv@vger.kernel.org>; Sun, 13 Dec 2026 04:21:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TzQTfmc/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F2FE1F00936;
	Sun, 13 Dec 2026 04:21:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797135674;
	bh=28x3r4uVzVRStILvs7a0ISkPFdc3onxYc+bb0VexoKk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TzQTfmc/BAPPrH5ERBlR3hI4dTCejVu80HdcLWD7YTEzwwwE63fxAKVegYK8nHYv8
	 nUPURz5Sta5/NCRDfkJI+IgRh0rgEgjnB+4Tjri3Mb+mspqEvu9TnxKE37nRqdzsW6
	 Y437gLawJF6GhgzfwIVtWC6x4XgDNnFfS/hSYQeuLUkLJ8Ko9pa+/5QmRoPXfpKq5r
	 KHs/ynuyI2EsPbQ4A36Nm1Vy3gSSq2noyd7lrO4u8rh28gsQCNq6qMJOiLGDlOoWk8
	 wEEt41d2ZDobJgUOzZrd5Dn4O3mQV/ayxIiE4q8TWjVaa7VetZudkdE8rXxTw/g7Sc
	 va6SlzFkD/FHw==
Message-ID: <sashiko-outbox-266274@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] Drivers: hv: util: Deregister the misc device if
 cn_add_callback() fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuho Choi" <oss.patchbox@gmail.com>
Cc: linux-hyperv@vger.kernel.org
In-Reply-To: <20261213040916.1352999-2-oss.patchbox@gmail.com>
References: <20261213040916.1352999-2-oss.patchbox@gmail.com>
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
Date: Sun, 13 Dec 2026 04:21:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] hv_utils: UAF in hvutil_transport_init() error path if misc
  device is opened
--

commit b70dc16413d07816804097a2363263e02efb2462
Author: Yuho Choi <oss.patchbox@gmail.com>

Drivers: hv: util: Deregister the misc device if cn_add_callback() fails

This commit adds a misc_deregister() call on the cn_add_callback()
error path in hvutil_transport_init() before freeing hvt.

> diff --git a/drivers/hv/hv_utils_transport.c b/drivers/hv/hv_utils_transp=
ort.c
> index c3be5c5702633..6804f5e302daf 100644
> --- a/drivers/hv/hv_utils_transport.c
> +++ b/drivers/hv/hv_utils_transport.c
> @@ -310,10 +310,12 @@ struct hvutil_transport *hvutil_transport_init(cons=
t char *name,
>  	/* Use cn_id.idx/cn_id.val to determine if we need to setup netlink */
>  	if (hvt->cn_id.idx > 0 && hvt->cn_id.val > 0 &&
>  	    cn_add_callback(&hvt->cn_id, name, hvt_cn_callback))
> -		goto err_free_hvt;
> +		goto err_misc_deregister;
>
>  	return hvt;
>
> +err_misc_deregister:
> +	misc_deregister(&hvt->mdev);
>  err_free_hvt:
>  	spin_lock(&hvt_list_lock);
>  	list_del(&hvt->list);

[Severity: Medium]
Can this still trigger a use-after-free on hvt if userspace opens the
misc device before cn_add_callback() fails?

misc_register() exposes the device before cn_add_callback() runs, and
misc_deregister() only prevents new opens without waiting for
already-open file descriptors.  Because hvt->fops is embedded in hvt,
freeing hvt while a descriptor is open leaves file->f_op dangling:

CPU0                                    CPU1
hvutil_transport_init()
  misc_register(&hvt->mdev)
  cn_add_callback(...)
                                        misc_open()
                                          file->f_op =3D &hvt->fops
                                          hvt_op_open()
  /* fails */
  misc_deregister(&hvt->mdev)
  kfree(hvt)
                                        __fput()
                                          file->f_op->release(...)
                                            <-- use-after-free

Unlike hvutil_transport_destroy(), this error path does not set
hvt->mode to HVUTIL_TRANSPORT_DESTROY, wake hvt->outmsg_q, or wait for
hvt->release when the device was opened.  Following that same teardown
sequence after misc_deregister() would keep hvt alive until close.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213040916.1352=
999-2-oss.patchbox@gmail.com?part=3D1
