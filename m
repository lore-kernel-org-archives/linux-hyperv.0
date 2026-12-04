Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383309;
	b=DvZG2t7pfSrx6VAKq0rU69IJGxwfGPXZuyBiyrJxHZhr7Bi0/vqJj1G8/cZf42ITgEFs
	 OGhMQkQk11UR6+aSFD0vhx/q9Rie7nO5+2EgS3OM4UsQqGAwFLMW+t/46NJeC2/At8Dwr
	 tX3fUt5rSe4Vae8lWZNYH7PCF4BTbaVPkE3kIGwRBP9VRvGEjFYg5v0CEhnt5EQIA5Hkn
	 TEy83mTn8jSznP0JokkWQdWf7aCDBT+OG9FGM3AmeCivKBKV3D4M5fmYnAYoY+qPdRr04
	 9B3hWSOmyx7a3Sj+oBr7fG0+5WnHtUFHzK12onpVnqUDcH6JA2yYxxTn7qN2CrRiQoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383309;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=2y1RtbDpBNklgKD94Dj3fn196eN00tnfQw8uFN0PrSY=;
	b=l0Rw+Em7/X8U7eVLZqq5vlQrLO/XdAK/vcv9VP2efl2geA3aj1AjHIFPbwqG4IxlsnDU
	 5u772666mpEhkJN5dFTgVsXAKecC4UjJG98f2FLzT8L257kdhNi8IG/KndV8PIOo8FYnp
	 eLJreYoMI8qc6UMbKtTg116I9abNsHD+sk1IxysoY5XKogvdOEBqPDl2AvaoudCVr9tfY
	 bTXspRztmAPFFs22KHWO/Wr8OYR3Oo7Cawc6zv5halxaBp5JhPnSLyu87w43m3PItV7FD
	 ppabpOS3dlOfyzWmbNfMigmR1KPHbN/9coypG+RiZi9S9et3lTjrRXAmxaxw/pfZHFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="a/9Yi8KD";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=msWctkBT;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 920C7606A32D
	for <linux-hyperv@vger.kernel.org>; Fri,  4 Dec 2026 11:21:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 920C7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=a/9Yi8KD;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=msWctkBT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796383308;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2y1RtbDpBNklgKD94Dj3fn196eN00tnfQw8uFN0PrSY=;
	b=a/9Yi8KDeTpy1cpFAXIXd3UaPEfUGcvUMd+X+Vhy8NTshC5u+CcrfzTvdY1r91aCvuzlVf
	i+ahHKgf2JuUkld6vk61gO6um88UY0iqpE/BeHA1IKHrEIbWyi5PTRoz1R6mKpLMkui2D2
	krGEv+DgGth9vUW5IkqX3Yu1hVG0kJc=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-199-xHP-mNxrMbCB43ecCJDLqw-1; Fri, 4 Dec 2026 11:21:46 +0000
X-MC-Unique: xHP-mNxrMbCB43ecCJDLqw-1
X-Mimecast-MFC-AGG-ID: xHP-mNxrMbCB43ecCJDLqw_1796383305
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-48e011829easo619126f8f.3
        for <linux-hyperv@vger.kernel.org>; Fri, 04 Dec 2026 03:21:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796383305; x=1796988105; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2y1RtbDpBNklgKD94Dj3fn196eN00tnfQw8uFN0PrSY=;
        b=msWctkBTXVWi7qDiOuJACWdgzDlZWcggCT6qpqWzRibLW7E2Obfh6FX+HersxrTGxY
         TXLu7n0P/6cy+5G4VBYeae2WX7TOUXevfYK2ClOD0cTTs5N1hziT36ysCkiDt89pVE/j
         xnU8XRp2BiMOP7/hauvui7IYxL/8JmOfz23Xs8qyq19sxux9UGMCmlE5FJYGqwzl4onk
         MyvyjrGonPKzGFW6ohoawoa6uDeNHcnCk2WjaS7o5c3Nxf49Hv4EZ+pQIY+Iyut3//5p
         Wx3bkgBuCk7SmQHQXD5CGBhuZjXxSSYXL5tWMiIwCePwVQp0AcyxTdpg9pHbvuvoWfTl
         xJNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383305; x=1796988105;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2y1RtbDpBNklgKD94Dj3fn196eN00tnfQw8uFN0PrSY=;
        b=GH6j/3N+QC5jHt4IGCviZDFWJAHntTIzbcIowjBRK0dHQYsoHwNksA+IiDRdF93i94
         WnZRWjQ/XSBzDORQeZSgIx3MlzhSDJa+95sr08sv9oq0Xu5JxzmQwKiI2Gj4PxMws0qH
         nLfVAC4/VfYuRBE0ur3YulfLhuiMDEgdwc8WC8SZqW5zjo7Gv/d/Tc0/2EGSF1ihRCUm
         oP0RRfV5nq8k3nGGQPj4uZ7jh7Fgs78FxOPPNFDQWXiAm/peVBBbSz5BJoAlKkwi/VZL
         MENNzykeFzdvxXvHKRnaeJx6fCHb0wjHmOs6mboH5lmIjJC72lWfahN2vemlb+R5Oyop
         gGtw==
X-Forwarded-Encrypted: i=1; AL+hErE2zSmOS44SVRuMqqw4qnL3Rg0MVynbO0RAU/FJp8ozhNs+fK+YtN4BXepzrkITtsf++mqY7QfIHm29dI4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9oUztuGqMr32whJ73TUdxbn4+VoSiLSGeEJMSkrdHXsLHwdsjJ
	HTuPSb1APJC/XKTKc9zg8rc8Qp52I9c1KMVKtQC1qRdt2MIqYuZ30+/t/JTXviLErdJBs2UsWRu
	b2gcpnzYx2EW7mIChZ7S9m85MpU9XdN1oQcbLGxK31ks9yznu8vqs7Ly6g8YAZzdzUA==
X-Gm-Gg: AZFdTZfYkBea9JKh7mXGaxqdAKj+DTFaFbNoH9IOO2JCO1GMpIOfE6WI8zggz+zxbyl
	Xf/wpY12CV+YR5bvG9sOe9d8lwzz8zl9+hEWJbnED1jOJt1pdbTLgqHWdYBtxSqEPv/Jp6a5a/d
	Hc4mupsYBIDBVvWk+ddGJq1fBr3BGzDWzgTCrWbYajP3mTlxyc8qVlVKlmsCO2y8DDtEZHTuiOs
	L2SyNGqT/cVXldosYjQhWkUFYuXnqQvvpXVe8cgbLI/i1gfiukobh0Ovsv9h2JiMURCLty7f3Xq
	shhGA9kND6DWszVOGzJ0mX1E1ZA+l29SCVgajiL9gZwQcd4Eqodjf8gHq7cJwDSWejI9jJynUuk
	DlN75SSqX+ooTS6HuKLJI5hu7B3QJIW31FM2PT01P1g==
X-Received: by 2002:a05:6000:18ad:b0:4a7:8406:1e91 with SMTP id ffacd0b85a97d-4d1e909a6c1mr3317306f8f.30.1796383304656;
        Fri, 04 Dec 2026 03:21:44 -0800 (PST)
X-Received: by 2002:a05:6000:18ad:b0:4a7:8406:1e91 with SMTP id ffacd0b85a97d-4d1e909a6c1mr3317241f8f.30.1796383304129;
        Fri, 04 Dec 2026 03:21:44 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:153a:4c00:6468:7acf:febf:a046])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174c08b17sm4585850f8f.54.2026.12.04.03.21.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:21:43 -0800 (PST)
Date: Fri, 4 Dec 2026 06:21:40 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>
Cc: Danilo Krummrich <dakr@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Michael Kelley <mhklinux@outlook.com>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
	linux-kernel@vger.kernel.org, linux-hyperv@vger.kernel.org,
	kvm@vger.kernel.org
Subject: Re: [PATCH v3 08/11] uio: Allow untainted use of driver_override
Message-ID: <20261204062100-mutt-send-email-mst@kernel.org>
References: <cover.1796376468.git.u.kleine-koenig@baylibre.com>
 <173102d4dbf394d75c2d8683a439d5d674b47987.1796376468.git.u.kleine-koenig@baylibre.com>
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <173102d4dbf394d75c2d8683a439d5d674b47987.1796376468.git.u.kleine-koenig@baylibre.com>

On Fri, Dec 04, 2026 at 11:47:26AM +0100, Uwe Kleine-König wrote:
> uio drivers support being matched to devices using the driver_override
> mechanism. Add .support_driver_override = true to continue having
> this mechanism work for them without tainting the kernel.
> 
> Reviewed-by: Michael Kelley <mhklinux@outlook.com>
> Tested-by: Michael Kelley <mhklinux@outlook.com>   # uio_hv_generic.c change only
> Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>


This patch is just a technicality, if the rest is merged, this part is
ok. Without taking any position on the rest, this one:

Acked-by: Michael S. Tsirkin <mst@redhat.com>

> ---
>  drivers/uio/uio_dmem_genirq.c | 1 +
>  drivers/uio/uio_hv_generic.c  | 1 +
>  drivers/uio/uio_pci_generic.c | 1 +
>  drivers/uio/uio_pdrv_genirq.c | 1 +
>  4 files changed, 4 insertions(+)
> 
> diff --git a/drivers/uio/uio_dmem_genirq.c b/drivers/uio/uio_dmem_genirq.c
> index 263c1ebc2d57..71992431770e 100644
> --- a/drivers/uio/uio_dmem_genirq.c
> +++ b/drivers/uio/uio_dmem_genirq.c
> @@ -309,6 +309,7 @@ static struct platform_driver uio_dmem_genirq = {
>  	.driver = {
>  		.name = DRIVER_NAME,
>  		.of_match_table = of_match_ptr(uio_of_genirq_match),
> +		.support_driver_override = true,
>  	},
>  };
>  
> diff --git a/drivers/uio/uio_hv_generic.c b/drivers/uio/uio_hv_generic.c
> index dff92dcbb10d..255c2b5730f6 100644
> --- a/drivers/uio/uio_hv_generic.c
> +++ b/drivers/uio/uio_hv_generic.c
> @@ -407,6 +407,7 @@ static struct hv_driver hv_uio_drv = {
>  	.id_table = hv_uio_id_table,
>  	.probe = hv_uio_probe,
>  	.remove = hv_uio_remove,
> +	.driver.support_driver_override = true,
>  };
>  
>  static int __init
> diff --git a/drivers/uio/uio_pci_generic.c b/drivers/uio/uio_pci_generic.c
> index c0cab3adb7b0..9785df9fc5de 100644
> --- a/drivers/uio/uio_pci_generic.c
> +++ b/drivers/uio/uio_pci_generic.c
> @@ -140,6 +140,7 @@ static struct pci_driver uio_pci_driver = {
>  	.name = "uio_pci_generic",
>  	.id_table = NULL, /* only dynamic id's */
>  	.probe = probe,
> +	.driver.support_driver_override = true,
>  };
>  
>  module_pci_driver(uio_pci_driver);
> diff --git a/drivers/uio/uio_pdrv_genirq.c b/drivers/uio/uio_pdrv_genirq.c
> index 87e43821ab0c..022178248962 100644
> --- a/drivers/uio/uio_pdrv_genirq.c
> +++ b/drivers/uio/uio_pdrv_genirq.c
> @@ -261,6 +261,7 @@ static struct platform_driver uio_pdrv_genirq = {
>  	.driver = {
>  		.name = DRIVER_NAME,
>  		.of_match_table = of_match_ptr(uio_of_genirq_match),
> +		.support_driver_override = true,
>  	},
>  };
>  
> -- 
> 2.47.3
> 
