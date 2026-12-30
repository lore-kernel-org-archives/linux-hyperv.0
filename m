Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798654905;
	b=IpxtBbUTTM+IVU/St9x5UPDQdTqqKZob7kvs+brXgfiSBmooIIthQh6r5qq/w91VWeRp
	 FilG57QvUYXU6/71oMePbUEj+qD1wE/6IPuZcmORso0Fjjzo1klL/ZG7cnATMsvwVCXeR
	 6RnJB2NUI8LHJr7Dj3kQqRGyXgEbyZPYNf3FvrdMTob7xZWSJrCrzl/YA26uLDwV7PdP6
	 SxtpJ3MQd60zD8rhiXyawKHiTem8oRe6rlzB7Yy17ySc4ItRu/zgpEiKu0AjimIgwxkty
	 W27Rygb9KeiBIo1MmW+UU5IxvqJBk0/O+xDhTDhiu7xgv91UOINpQENg19zIygfRGrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798654905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gr4UJxC2RyFMAdKz5YZs0ag8nXb8m5M+1QhOIspdC6Q=;
	b=tdTU1Aqt9HjTYv7fw43ahAQbtK0zFvZ2x8NF7l96R0SKueyWS3zWS1YW2lb4mfq5pLvy
	 xi4EWRG+AbgVH4Sbx/0JRxFNJ7tvRn4efUFhx6G8I1FsohffhAzhfW6krG1iZTlRD/gAD
	 ZdNjNmBbXTqbCfIV9gQY8/j6XTY3i5fYp81/ErMfs7iNsWhDcK9g2Qxqn3o5HjDpSPi3i
	 sS6mN9LIj57Lky4dAWrEdHglBfF7DVfx55hd/s4MhgrAPHcnpOV4iy9P01966QfxpHUZJ
	 RMPc7+XICCtkQCBnC5uYUzpol0elelsVMB70CLYML4ndru5FYl1vogvJpexUZQp87jA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PHYtFpn4;
	arc=fail smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7783606A683
	for <linux-hyperv@vger.kernel.org>; Wed, 30 Dec 2026 18:21:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7783606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PHYtFpn4
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-5607be82928so120053931cf.1
        for <linux-hyperv@vger.kernel.org>; Wed, 30 Dec 2026 10:21:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798654904; cv=none;
        d=google.com; s=arc-20260327;
        b=qDIFXwUR8ELfumQoDVg9PvsJPQngnMgPPkWkkF9twO+luonz+gkJAD/MiCgMHWaM6M
         AM41ELkINxli8I/mkqvYQq5OIxdWJZP1rlUC1QVA43A0SuCSeogylHwU8EyU/UswxSvL
         B2adcjLc8egzfSMrA6xCMBKg8wCu78O9Jy0Pb47iQBjeJyTXk6zVkugau0GCmrAby90x
         N+gDdMIy2JGvNZd53oHHMFVLVVWdyCYg2+paXJTYdwETuHxIOAnZkszkiwpW+H5dhDqP
         VfPUcWNFmke9+kvogbGVK6Co74lPSznx+SKrS3CiOLUtRyFgG/IkgpvScgMT2TMDh1vW
         5N7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gr4UJxC2RyFMAdKz5YZs0ag8nXb8m5M+1QhOIspdC6Q=;
        fh=CEe8etqb+pjqR4rDguYHPZ79UIIFeA/TeoTB4zcVN74=;
        b=HyWRagaHtz8sILh8O4FUbh7x2na4gclk13HogiccQjzDeYFZphg1+iwbcObayAIjlg
         ZkLiJx1Ov7pj1SqqOpM+ZB6gTAuP0BtWF7S4eAkvUkCAN9pZycnkg59pyaG6VgxcvVQ7
         0Af4aG2PxDjbqMlqw0eFs9E8UX+U7OXGUfj3g1yOvB+dHxqPyIyHA0yDFal+WSPfiab4
         NhxVPwTaDAMLtHRDJV2IuqpL6txmNVFWPMtCHGAB4T+maF2zTr+xXChNnWBSqTUYkH7V
         R1tYTKTvS2sUpC2LIoOuPPxKv+Qfd3c1+DQVzAkurd1IV1anI9lFNhuSZuz7SthZvVqQ
         +Z1Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798654904; x=1799259704; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gr4UJxC2RyFMAdKz5YZs0ag8nXb8m5M+1QhOIspdC6Q=;
        b=PHYtFpn4k5Fj7p7OP3OlRKvBcQpMo56zPmQgGwTwc8yJlh9xHe3wZuN2ud9kyAgOXi
         g1wHKaWopuguZvyrMKlgsB5TDHBiVAvsoaDxpIzPE1ciCiFGEloS2FzLJL9aMhJfReGg
         wMIef0zuYHn93DYbVjG9zjg523vAZuo9H/nza+vRl5T/KrL7hgmfCaJu4t1esu9IGTnU
         RJluOD0EkWCY3Ujaf16gvs+1DVJ5VNkyNrRUww9JAaLOEYrk+czKMlgCYCzL06l9Qicx
         CkNMM4l8hbLnb//1wM94Am6hBCpt2WdehlZIWo7EXbe+1CLj39cnIfiSukJbeEYjJBz+
         weRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798654904; x=1799259704;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gr4UJxC2RyFMAdKz5YZs0ag8nXb8m5M+1QhOIspdC6Q=;
        b=QJxKXB/GREq4M3Mn3rx00xU4Ainatzq5EuNAxFNKR0yjpCtN1hfL+3PM2lPK8MHkOU
         ItnqZUu0bNyAV937C7Yp7Kt4UFFgQ9OBgBhIozeLNuh89KyDJ5bWKSMhVuAS31ah3Qmo
         LnvZQGBzQP64VBgmdpXChzTXS4hpQm81Q6LlNgz3F2BjPrEfZx2+n52oW1zD6j0ewfsl
         dntdSZSUNO4V6Hx+azDbfRiY0U/+9p7yOlcKbAgGsGBn217LO8L19txa+3mPxE7w0yxk
         kfOwLpqBLKPX+CuLcPq5zlr3GwOBbie7MTX8s6LwoSueBD+og1+AmJ5immCWKB9OWxer
         MkyQ==
X-Forwarded-Encrypted: i=1; AL+hErEbjcAZPiNK6e0WBa66DeaIz32e5K36e0INiZGyzF1HiLFkiMSJVC7O/XUk88sN1A8bEGOyXv4o88yI88A=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmgQtQENfLLiQ+dPjE+1Mntiji6BA7czanklWDaiIUi/mqB9iK
	OwawU78/FRQKKPbWNgVmtH5UWlvuJwi2YnfrJx3JFIBNaCVJoze1s73f0QrcNTWNfheehEca0qJ
	lC5/TtuzVukdbrqiHqgJIMuCgRmLh6ow=
X-Gm-Gg: AZFdTZcCESNnc5epzwPTEAwk0Jb4DmR5CSrz3O15y2UP3UXMZ8NVHCGdCxo25H7+ZWY
	NVt+1jYDVFXeBnZ/zcDSq+p4WOORoX31BcSqc/NFca/b63LZiMcmXiC2OSyvnOw9zQzqOhDlWDo
	7i0DoflETSskcMdQTpbSqKP8cpfBXqdr3OVI22c6T8JpPbEo+jSfAUvGsJAbTP76+EMpjUv+oho
	yS+z7W04szhrMtRDghFlLAEDS2YddlHKGs+J4cRdngHBhnit3RYFXly4Ag7HccQgozhFf9MbfIB
	zmd+AUruZkgH2lHCc2qRh5/HKgao9Fyx8KS5M44ti83FbODGL+XLxWiG1LWVWtTEiJDttv/W5ql
	Sl7Tw7szkDCIFMv0P4R1GTjgoaIHkgGuU5PeZgh0urP2xYaTY2ZnYGBKDlFwE
X-Received: by 2002:a05:622a:8708:b0:560:8988:e9c8 with SMTP id
 d75a77b69052e-5608f4c3d25mr434306041cf.22.1798654903875; Wed, 30 Dec 2026
 10:21:43 -0800 (PST)
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230082915.47911-1-gargarnav2007@gmail.com> <5e55fb80-5644-4da3-aa1b-e9d20c767b98@rbox.co>
In-Reply-To: <5e55fb80-5644-4da3-aa1b-e9d20c767b98@rbox.co>
From: Arnav Garg <gargarnav2007@gmail.com>
Date: Wed, 30 Dec 2026 23:51:31 +0530
X-Gm-Features: Aa3M54rBInxzrEpsmFJVA86gK9Bpn1SurH7BVxq8kaHBlcSxKBtVfy3j0C2uWMY
Message-ID: <CADNP_krchnXiQfCLa9mqALgMPFROz5rrE+7XD-ahOqSpkafO+w@mail.gmail.com>
Subject: Re: [PATCH net] vsock: drop the transport of a failed connect() in listen()
To: Michal Luczaj <mhal@rbox.co>
Cc: sgarzare@osdev.it, bobbyeshleman@meta.com, decui@microsoft.com, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, horms@kernel.org, stable@vger.kernel.org, 
	netdev@vger.kernel.org, virtualization@lists.linux.dev, 
	linux-hyperv@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Yeah, that's nicer. I went through it and I think you're right. Once a
connection is established the socket never goes back to SS_UNCONNECTED, so
there's nothing for release() to clean up here.

I tried your version on mainline with my reproducer (fake G2H transport,
not real Hyper-V). It crashes without it and is clean with it, KASAN and
lockdep are quiet, and vsock_test over loopback passes.

I'll send a v2 with that and add your Suggested-by, if that's ok.

Thanks,
Arnav

On Wed, Dec 30, 2026 at 10:06=E2=80=AFPM Michal Luczaj <mhal@rbox.co> wrote=
:
>
> On 12/30/26 09:29, Arnav Garg wrote:
> > If connect() fails, the socket goes back to SS_UNCONNECTED but hangs on=
 to
> > its transport. listen() is fine with that, so you can end up with a
> > listener that has vsk->transport and vsk->trans set.
> >
> > The virtio receive path doesn't expect that. It skips the transport che=
ck
> > for TCP_LISTEN, and virtio_transport_space_update() uses vsk->trans as =
a
> > struct virtio_vsock_sock as long as it isn't NULL. If the failed connec=
t()
> > went over virtio too, no harm done. But on a Hyper-V guest vsk->trans i=
s a
> > struct hvsock, so a loopback connection to the listener takes tx_lock o=
n
> > top of hvsock::vm_srv_id. That starts with the local port, so the lock
> > looks taken and the CPU gets stuck. Any local user can hang the guest.
> > ...
>
> I'm not sure we need a full reset on listen(). Could the whole fix be
> simplified to
>
> @@ -1986,6 +1986,12 @@ static int vsock_listen(struct socket *sock, int
> backlog)
>
>         vsk =3D vsock_sk(sk);
>
> +       /*
> +        * If a transport is inherited from a failed connect(), drop it.
> +        * No point invoking transport->release() for unconnected sockets=
.
> +        */
> +       vsock_deassign_transport(vsk);
> +
>         if (!vsock_addr_bound(&vsk->local_addr)) {
>                 err =3D -EINVAL;
>                 goto out;
>
> ?
>
> thanks,
> Michal
>
