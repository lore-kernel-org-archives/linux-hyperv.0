Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986725;
	b=sogjNyRMAkDcW81bdd0VWgId3JpGshLbRdoI796D2PdwddJxN9VpwxkPsamOgKwUVhSP
	 +y1zlr22y/dSj0xG2r5aBByF9SpIGPmL7iFFU6seH1XOxANuCL1lUx8rAeWYRVGtEPedF
	 3bkpFH7xWLDy+F/vZuoJAQ17ajsD5PQqXpTXcOqItAkeIZB+3SmAcyk/DFmjL+eVAqAY/
	 8QtWote5auKuQE3g4JHrsNBCBmfpX6gf/Gcl6IjQRaflUk5dgvifGXtpswSmpBBEPZifK
	 DEx5dycTpaakl0urMlrnKu6zADxPtyjeN3TqVI5pc8Ykuru15Rg2PpM4lF5dmXQZVrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986725;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=aKHWLHnkUnWmJjErna7blF1yxBy05X2qeED6ADcVuF0=;
	b=A7Tz4QYEwt18ztK19iCylTHmibwDJvPzV1UHVURWtHNszJGBtWBj2z+kB8NiehFQD/XM
	 4SjDNNcTvesDCwRAXMWa7srMQXMkprahbGHjhJVt7zRRzbAszbLG+e3vSGZQ7IUA8X3Fs
	 qX78cyJ6fXT0DYKTYwizXpXr7LSm6cXKZwwIJAdlfBy/IWDKX+7F74YmfIFE3GrMYrFe+
	 d/HlGzT9tMcaAQKP9PkVrCbUgces53fIxXKqQo8629qjNZCed2RuZlVYktNByWqq58378
	 sj7CVIUAmWibOkZJkbfCxxzhC9LYKTZjqj9Qr+6/UxAIIvxfrFd9Ot9R2uLaeN4Rl/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LOeNIoTQ;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=n5OaEUyg;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40D44606A31D
	for <linux-hyperv@vger.kernel.org>; Fri, 11 Dec 2026 10:58:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40D44606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LOeNIoTQ;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=n5OaEUyg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796986724;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=aKHWLHnkUnWmJjErna7blF1yxBy05X2qeED6ADcVuF0=;
	b=LOeNIoTQYA/mXeNACk1IFRVTd5OLuqDPD3JKGpr8VRhEFYmDLN7ybs5igI5VnHKTRyz04n
	xufWRG6iPyIGXVCALDn+x0EHuGPmw0v4qxNLI+LWplQzLP38kpWPyvk0unnrzERGcgNszh
	Iy5RceAix39NC9KMlWkwiF8nqvyHd3A=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-519-LwfY6cFUP8mdYQL_S32aYw-1; Fri, 11 Dec 2026 10:58:42 +0000
X-MC-Unique: LwfY6cFUP8mdYQL_S32aYw-1
X-Mimecast-MFC-AGG-ID: LwfY6cFUP8mdYQL_S32aYw_1796986721
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bba5f21b85so3678515e9.1
        for <linux-hyperv@vger.kernel.org>; Fri, 11 Dec 2026 02:58:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796986721; x=1797591521; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aKHWLHnkUnWmJjErna7blF1yxBy05X2qeED6ADcVuF0=;
        b=n5OaEUygLuqA7BOiANGw02G2QEtY9HamoUSrMzL2evnFqkUeJ3duZFHF3uSeiU2qpA
         Qk/9NqQqXhenyJ1CbAbKK6KQfHm5KADW7ZPydFvBstWrJOr8QVwcwlOoYLjTUR2cwV9q
         oUsmsUR7CUdq1xBwmWjWikLE6IStxp2dUHbIjpDZAA/MjSHYj4oLaK6jDm+JuAV+VU9u
         pr6TcvlLzPG39muveszO1jJxBi3S5fKmG0yCmrl/w38jw/Qhp/6Zdx5MLYRXc91/sCho
         4uc2Obx8685g8RrWrYLUbn2Au6JitbHe2P9LYQ65Xtna5USTk5KG7oooQvlPnmP+hHz3
         vM1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986721; x=1797591521;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aKHWLHnkUnWmJjErna7blF1yxBy05X2qeED6ADcVuF0=;
        b=uuDRs0WulWfZwzNIW23eaP3MwhhjUoWGCtDvaWFBWpViXl457ij3fV4EdbcvjvGTov
         0SbPVYCm78ptMmXkhJTU3gAR7nk24MWNbnYe56yQwC+9YgTlK9Dj4+0RE9E7O+NZDnQy
         tO0vJfZrLAosVHWanVh+DUIG3ZJwCXZxdSHiYXI+J8K8YdmDZXcvjkt1exUmO2UGxcHF
         t/cWLoAHg3ZxJSjEfJuEsymTOs+5faDcCFjAAa2B8U4F/38KAao4qCpJ9VCKNHTIhpC6
         PoHaWtKsrjkCFhDmHn9fi1VSi2dxXEuQ/7idoZmRsajY639iRjz/sPKdnGE112wmpIbg
         qGvQ==
X-Forwarded-Encrypted: i=1; AL+hErHbXgWEL8RUl2Rwvzrm34xLjIEi8QVRacs+WVMBuX4VKE+Lc0oNj/8ZYz5TnV9yPrCCN4Ap2+eUYESYNjo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+aEVr6oTFA98x5ng3BMjePwI/z0LQR7Lf2mmc5Fk/vRxSXdjqQ
	KAY/DDCtt78tf45Zrz0VwB8VokEMiJLwfOBtNj4Hyx1pqCcoHMnKC9/DIqNT5wPe1rNiBpAxlOJ
	lggS8NDhzX18x9MqikdBB6X5pcMwELco7dcbfj794sKVhN67/is3Vo5kMeYIQhoPJyA==
X-Gm-Gg: AZFdTZcGah1Vi5EueCYtg5lVMO/JXrscIMNhYCU3Dl10sWIoTXIssMJOYI0Q7DcRarx
	AzcGpCk2aPoTvc3UZcm+1k2eVNp2djupP6/gd71zvZQasjmm8Yc3ZJMS0TBSLHcive/w+FLiN6p
	rhs6RQHLH6bIyuUX5dR6Ebv6llOyP0J6gD3J1coTcLzBceci6BuN9fABwzxbxbJQ3YkmM/BetaM
	X93e+i6v/TfnFsDiFeqcXJwsvvE7MH6xYciy1iVNaKdZEGgQp8tKnAYDdLtwtAyiUe1K+IKu3mj
	AKctu/K3WPjPDBOVBYxgb3FRf8Ml8fptujXH0NzhLA6j9xiCxT2bxtfHbE1uShZU3AqpldzxsoY
	oOd8id9zWGii8k6Bzc2YDCMWTrpCsU6gqLi7nLXd5uvu1dDEaNQJE8w==
X-Received: by 2002:a05:600c:4ec9:b0:4bc:2b5d:d371 with SMTP id 5b1f17b1804b1-4bc2c948419mr22428255e9.15.1796986721507;
        Fri, 11 Dec 2026 02:58:41 -0800 (PST)
X-Received: by 2002:a05:600c:4ec9:b0:4bc:2b5d:d371 with SMTP id 5b1f17b1804b1-4bc2c948419mr22427715e9.15.1796986720985;
        Fri, 11 Dec 2026 02:58:40 -0800 (PST)
Received: from sgarzare-redhat ([80.116.143.202])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a3ca90sm38437615e9.0.2026.12.11.02.58.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:58:40 -0800 (PST)
Date: Fri, 11 Dec 2026 11:58:33 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Michal Luczaj <mhal@rbox.co>
Cc: Bobby Eshleman <bobbyeshleman@meta.com>, 
	Stefan Hajnoczi <stefanha@redhat.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
	Simon Horman <horms@kernel.org>, Bryan Tan <bryan-bt.tan@broadcom.com>, 
	Vishnu Dasa <vishnu.dasa@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Haiyang Zhang <haiyangz@microsoft.com>, 
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>, virtualization@lists.linux.dev, 
	kvm@vger.kernel.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-hyperv@vger.kernel.org
Subject: Re: [PATCH net-next RFC 0/5] vsock: constify transports
Message-ID: <axvXL9RvixeF1Y3Q@sgarzare-redhat>
References: <20261203-vsock-constify-transports-v1-0-ed0c08ca9e0c@rbox.co>
 <axLn6cRuGGSMBisR@devvm29614.prn0.facebook.com>
 <a9af3137-008b-4f84-ac77-776b03bc38ba@rbox.co>
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <a9af3137-008b-4f84-ac77-776b03bc38ba@rbox.co>

On Fri, Dec 04, 2026 at 08:06:19PM +0100, Michal Luczaj wrote:
>On 12/4/26 17:18, Bobby Eshleman wrote:
>> On Thu, Dec 03, 2026 at 05:32:16PM +0100, Michal Luczaj wrote:
>>> Hardening in the spirit of commit 56130915bbe3 ("VSOCK: constify
>>> vsock_transport structure"), which constified the only vsock transport of
>>> its time, but then effectively got reverted in commit c0cfa2d8a788 ("vsock:
>>> add multi-transports support").
>>>
>>> virtio_transport structs are immutable, move them to RO memory. No
>>> functional change. Value added: less .data, fewer options to take over
>>> function pointers [1].
>>>
>>> File sizes are essentially unchanged (deltas -8 to +64 bytes, <= +0.01%).
>>> Sizes of .text and .bss are unchanged, only movement being few hundred
>>> bytes of the transport structs relocating from .data to .rodata:
>>>
>>>                                       .rodata  .data
>>> vsock.ko                              0        0
>>> vsock_loopback.ko                     +384     -384
>>> vmw_vsock_virtio_transport.ko         +384     -384
>>> vmw_vsock_virtio_transport_common.ko  0        0
>>> vmw_vsock_vmci_transport.ko           +352     -352
>>> hv_sock.ko                            +352     -352
>>> vhost_vsock.ko                        +384     -384
>>>
>>> [1] https://www.kernel.org/doc/html/v7.4-rc5/security/self-protection.html#function-pointers-and-sensitive-variables-must-not-be-writable
>>
>> Thanks for following up on this. All LGTM. Sorry for letting it slip
>> through the cracks in my series.
>
>Great, I'll wait for your series to land and adapt this accordingly.

+1 in thanking you on this ;-)

Stefano
