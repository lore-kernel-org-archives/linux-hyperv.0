Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795994727;
	b=ugwl8QeInC71dbi3MIhpqU6yX3zd3kzltNZERM5N+ZecUxuq9x76GInQr3IzWPXh7Bvg
	 LhhbF3gGgtX5N2M1QMVKG5bwJ2UqfCu/RydmZnYAETVQyaOmHMIqLT6kcnClDzub96NLm
	 1oolsV4dP0WsT7QaZpAG+0WrbOBqelwpYnhrOkrPZJHzZs/SdwJRpJOgkTB0FShvtlFnH
	 I9KcxDJyVJrVgQSTbE4EjDrFoKPRr5u9W5Z7FeGtK/YAjDjj/k6I25mxzt+oBYynFV2/7
	 OF32rZlxyYBs3H+mT+iufGaImE3SOB8Y95S6fPkPwkWfvzZLCi1vf0GC5T/rpZd2gog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795994727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=6MAI4P7sUz9iWdfKU5kB2L2nDYbGcQQzhTukROUMT6I=;
	b=KZG5MJ1qEieZA1gHKVd/Z3eIb5XP/kPTJ7DIyp2lTH/y4A/Voj8P8Mhbsn7XWZD0oKW+
	 f9C85XKl1DKCSrKQOGYX7uj/1ychzsw0oJSrgM8gaRx4eaMLRDf3terOBG4ycGdUGXBcU
	 vCwutQZcChg5GHJ2g5hVAKR0oCQCMfuYF8VFSkuZEz2CFHBw6FaFeUkACLVNwXKXxrbdV
	 eWsKSr8eBXcFag8b810Ggg/cgeGLLQ2mvKwjt1IRdF8w1It/VHd+7HDLxV6oo1/YlR+aN
	 4d90VPrXsALkz1PrjzNXzB2L1YYEOQzAFabdtOtp52Y19vFLZVXJ9rDP6+hKhTK+/6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BPntBggI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED273606A31C
	for <linux-hyperv@vger.kernel.org>; Sun, 29 Nov 2026 23:25:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED273606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BPntBggI
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c158c4c15fso11413184e87.1
        for <linux-hyperv@vger.kernel.org>; Sun, 29 Nov 2026 15:25:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795994725; cv=none;
        d=google.com; s=arc-20260327;
        b=sm+A0FySuVqzUJpuh8T537LRSc0jwDKI+XVs4SxOhDJbc8IXupLk8XgqMSnAdIYlis
         oqAm7Ow5EuADWbQDpQ5ETx9z8NuaQa2bpO2kr75llxmUOytE4V3Heoa9ZHQzvycJyk4t
         LiUbpbF9Sbm4R8iMMU2kCH5WbzoqetB93P9lXGa8jnlLRfnVIjnrIDkkzWECR2BOBBcX
         34n/Anlh0vTwFblW96cnkQ/5C6QkEVXPcxHzvIu2ARIU/YNCveRldQbVQT8X1eh4aChW
         g1a8MtYwqoErd+ZmUR9YRG0LGQJPKKb6kizePTXi/ddPDYstSNS3GLJH5G+pyIxH1cQX
         dUiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=6MAI4P7sUz9iWdfKU5kB2L2nDYbGcQQzhTukROUMT6I=;
        fh=JO3+2kuPWaS4NewSATtc+5cNj6HJONzjQPuB66586LI=;
        b=YsPKJCAPyuNOiK3VY57aAEEnDlgggSytb4jq1CHub63LIcl1J8nqTbALrZC6GXIe/O
         DZYnnZeTYbPJADj0DJDEXiATvlGhxdtgdFypEYF+0cKqGp8/zKWnnQ24YQS1F97lBaM8
         TfjEBLGnO3lO00xa7C1scILpSwvNCWlTHZl63n0Y7dOIT0eZFyMsIZQVFpbcA4SKbtMw
         1T/We83gR7UXXlqDWuNI0bVI9SEQMXq9doQPiV35C7sYWRMLBXyMcrqZxCxvhBEO3UdP
         rqIuxAIA0dL7ymT7Uz+qNUJu8zM9gW0F3N+JPqpPMFLLoJ2nrRp2FAKsMeubTO0WCALe
         thig==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795994725; x=1796599525; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6MAI4P7sUz9iWdfKU5kB2L2nDYbGcQQzhTukROUMT6I=;
        b=BPntBggIhbG1BlUgGJO6+M8VU2IzUdvvcvRNaJ96+t0xTD1XcNBPJWnq9Jx80vN8Qb
         y47xjS0ecGfneLR5KoGQ119llvau/44f41jWURQATtNd3oxnqdI2pYi+A+pX5tZnMqc5
         jjRN8pvnyaw5h/X9tklvb8AxjK9DwjxQUo07V6NvaTntxI/uFRHuoueivecbHL82Vt4L
         CPLpiuLIU65OTVOgKUjwXpf1UgiJRKTIdtS4NMLqyCy4hxyjz/eu/65g9RVIwEFrRnQq
         ELhXRajPm2kF0bezmltBHqHTfs0B4Vy5S38aVTVynV+3OG31bBAkYn6Qax1QrtEDAr7C
         /pyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795994725; x=1796599525;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6MAI4P7sUz9iWdfKU5kB2L2nDYbGcQQzhTukROUMT6I=;
        b=Ib/w+rYesHZJKzXuQ2SUQ8CcOpHTZx+uEs4+DTeGFcARrU0Qub2kirCe7WoE+2T/UL
         6WzR1eBqceL/lRhXSe2NobSExrWmDIE2BYKZWMINTvNcrGR61KWRfeoYQ4t9ctqSLcCt
         x2I4HY+qCJRzeudJvwWvmne+H8LEna2InrUp2AKah2kJwHwFQpBuO6TETA3QKBQxVL96
         6UTnMdfqWSatcoDLrheAMeTwGY8ys5FIJJHpe3ym5NjajHOezT0IGPjuUicX/MGvSGdn
         Z3Z1vC6ArnNxAWf/hRi4aiBJH1TgC92+Yu8V+k12/ddrwC3C0ZGyGNodfOzIIVpDoaLI
         eeKw==
X-Forwarded-Encrypted: i=1; AL+hErEhnkwCJ+bT0lwBTIiTJbueF7hu3km2sEQofk2GARO7257BapJsnhAv2zrDFJZhi5lg0C71YBhIKfqkLZ8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8DEQZFoUsRUXR76u12tDKtW1yOeP/YeSsNHffldqUOcMAiVJxR
	6b5DievojZSQUsH0b4u7eRn33nd6Ex+krt2236UY2y7PQuK8H7xgEY53zj+fJXj1JOPbI2v5Soq
	NuPZXSzSN75bHkrtGp0dVmQAP4s7HC5Q=
X-Gm-Gg: AZFdTZf/WkZF0QikgVf7moER7iYOPr2HfpYb9QA6Pc3t2j/O11QZalSCNbGg6DgTNVr
	ZUuzKxNwyxtQtk84vYBN/h5KRncEXWb4+XpPj98sVXOaJKIHLkN/eJ2FsSXQtzwulPG1N1X7WSc
	V46Jdj+pYBQ01tStUVm/7DON7RVkgA+XEicMvJ0tXjfe1Is6DIeSmUzkhkL8u8vSMUHFWef6x4m
	slOmb21wry1gZgtT7nKaJpG2WD8G0hDc3yymHZLx/fYJ+vnv2yj+8WOYTzSuw1vtf06tx6ts4+I
	GJIv1Ak0nYrWKFwFenHgZ1XR1NdMFMr9GXnHjD8VB1UAM+rTCZ1TIA4clzlW4Z32VIt4SOGyg+m
	4dg/prEpVM0gj+6Gdw/U8csWSU8MrI4nwVipl
X-Received: by 2002:a05:6512:3993:b0:5c3:36da:61a2 with SMTP id
 2adb3069b0e04-5c336dbd284mr2438864e87.30.1795994724856; Sun, 29 Nov 2026
 15:25:24 -0800 (PST)
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129184024.1092604-2-oss.patchbox@gmail.com> <2026112954-oops-pretext-8feb@gregkh>
In-Reply-To: <2026112954-oops-pretext-8feb@gregkh>
From: Yuho Choi <oss.patchbox@gmail.com>
Date: Sun, 29 Nov 2026 18:25:13 -0500
X-Gm-Features: Aa3M54pp_jJtiqIyyB2vWQbLvfDGWeldayesMSjTDW5OIJfg0Yd-es1UmcQLSOc
Message-ID: <CAGG=RgB-GKZFLsUSvDNO4ycRxfKhRPMT+10ecumpF3ZDHfR=yA@mail.gmail.com>
Subject: Re: [PATCH] uio_hv_generic: Close the channel on remove if it is
 still open
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
	Dexuan Cui <decui@microsoft.com>, Michael Kelley <mhklinux@outlook.com>, 
	Emerson Busson <emersonbusson@gmail.com>, linux-hyperv@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Thank you for the review. I should have said this in the patch:
I used an LLM to help write the patch and changelog. The test below the
"---" was run as described.

On Sun, 29 Nov 2026 at 13:59, Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> > +     if (atomic_read(&pdata->refcnt)) {
> > +             vmbus_disconnect_ring(dev->channel);
> > +             pdata->keep_ring = true;
>
> What's to keep the refcnt from changing right after you read it?

It cannot change there. uio_unregister_device() clears idev->info under
info_lock, and the uio core only calls ->open() and ->release() under
that lock while info is set, so neither can run after it returns. I
will add a comment.

> LLMs love to add boolean flags, are you sure you can't do it without it
> and just properly use the reference count logic instead?

You are right, it is not needed. The refcnt check in hv_uio_remove() is
enough, and I will drop the hv_uio_release() part, which I could not
trigger.

> > +     }
> > +     put_device(uio_dev);
>
> This feels wrong, how is this code working at all today without this
> reference count decrement?

It pairs with the get_device() added above uio_unregister_device().
hv_uio_channel_cb() uses info->uio_dev, and if the file is closed right
after unregistering, uio_release() may free the uio device while the
callback can still run. The reference keeps it until
vmbus_disconnect_ring() returns.

> And why does pdata have a reference count independent of uio_dev?

It counts open files, so the channel is opened on the first open and
closed on the last close (cdfa835c6e5e). The uio device's count also
includes the registration, and the driver is not told when it drops.

I will send a v2 without the flag, incorporating your comments.

Thanks
