Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798064352;
	b=O7A5uLkerJNkhIgRvFNr2PiKyikV3nG42EMtknS2zjqa3mTyurubwmFFYV8xX+fefghP
	 6TIdA2WLusJAQ4jie9j2rw4NNgwtQQNaMndYBZ09qUiMSyk0mz38vqohJfgTVuiSd/cXk
	 dgVoD/tHEBJ4oPfCRQbtpxc3+1fT18isdqi7ze2NGPC9Jkxjg02CV/Nee6nEQhiZLHuTT
	 9DhBN10KPA+qRMMCKePf4re7XeH9ysGHICKwQFUuG1dI5U/3cyVQOYqPQ+SEXpUmQFhvq
	 RvvlTMaAfq69amvfq2To149OyzZLFLpOHGDaorw/J5fuG8ck344AULNBIWaiSL93Zbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798064352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pghNfRhqozRy2Jmfh/Qs9GZjtwimuTpK8dqR3Gsl4p0=;
	b=jRMtAZnwFllwQCDOhQrFziOGZiNi380pDT7bksoIgxUAn1qysBGADxN3KbsgRcOdmnoJ
	 14hQysNFX3PIMdG/2EBwXuptl3cXe6GpSyhikvmlI0ox6O6NDpZnlKblaIEBotzDHfMMr
	 ULPTVj2P2vkst+fSnMqoJMumc/XgGU47H3qmY4msj1agQR5ISjGUZPo4tQkoHnxUwpZvb
	 HQCBd3eyxbcAeL47TCLyDqZBRXxxjgMgJS2sFTIh6oxEyhyiYdUiQrZT639k9GjQtomVk
	 zyaxt96x36gb6OdhJxcGRd81TB786aB5jSHkWST2/dTdtLT5Cwc6YTb0qeRJ3E8VUCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=veGWzgtD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82178606A31A
	for <linux-hyperv@vger.kernel.org>; Wed, 23 Dec 2026 22:19:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82178606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=veGWzgtD
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3282db206d3so1079122eec.0
        for <linux-hyperv@vger.kernel.org>; Wed, 23 Dec 2026 14:19:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798064352; cv=none;
        d=google.com; s=arc-20260327;
        b=FwdGWgXwIUZDhlD89qDuPlb4D7QzGT1ama0eHQ8rs8x286VdUz+pGxfiS8lu4/Z2Jt
         tsNBij//be3uybbhFyJGc+ibFerBMYmGmUj/vD4VPmMp/ph5Pj1KY66/fA7hAtYE+9mc
         hASKp6SPqvuZymlCODcq7gEND9jOJ5RC2plBDQJQK6U484V68jviysTMHzO+t01in4e3
         M++nPf7Ocu6r8MfhPHwgFQWyvCf9bFiwI0Su/N3W0iTcKy2RiRVxYQbgo1jEEJyeoinq
         xET3Zz0Ro9vJEOuNW3GjiTv5n6l8lfWg/cG4Ya7T1c9n5KW8DGZvxbnDuIddNbE1iWY0
         Nq7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pghNfRhqozRy2Jmfh/Qs9GZjtwimuTpK8dqR3Gsl4p0=;
        fh=Br8kjRmz2XAwAmUV2B42TwuE6yuwnHIzhfUwEJS+r6o=;
        b=XbBP5cNNb2aM/GYrV1BRrThkn1AYd9Cd1gH6RWfWSfPOvCopk5UFygdi96LwjtM02E
         o3aeKwoDOZ4s0Wuv/bfYGskfCr1C7sbwNmGgugNmPOnI4QAMXqXxk6GWEu0+9coO3Scx
         groNyC8/rf4tLVoipWcb5YrBu0zGue/slzRsXZmEoUbBSI6jZicyR2fYW0DYvfBvf1lH
         tKFn2V/DVDWwJN0S3awRJaxbeiAZupnOyzUhHEhxNUIO3fD1klGhqEnbWR5QZW1EOnPU
         7qrXpnl+nfWR5qLzoZGgQCKsCgmJgwMSThEWKprqceMuqmEeQ9S3pYeUu7fWO52zRkch
         Mv+A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798064352; x=1798669152; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pghNfRhqozRy2Jmfh/Qs9GZjtwimuTpK8dqR3Gsl4p0=;
        b=veGWzgtDB5WAMIQ52DJFXjMfSEWZZbOwvrjhjedTSh6sRqKMwAn5RgwYk54bnxfSY4
         kCm+zJh7BSTIa+fcZTmig3RSMYcunEnLoZ2jkCjlma2pN9Mu8YtRSawByIrJnFQz0b2h
         Qz4hYCAEPuzOeVLXNayZg0g3yU1iBKwJpL2ngzSROWj8a0pjasniMqeY9jDb3nK+UrUt
         eHFw6FYKD+wJN7BkJ9wuZZ/nuYkCXZ84AD12eFbj3ZQlYwLj4HRIX/mDePAwvJPRJPag
         99ahfThLyKfvZevQ2Wb/wVbPc/ojy7n4YcsCmnjuz0oiweIc373lUGyHnxb36oh5wFAz
         6oRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798064352; x=1798669152;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pghNfRhqozRy2Jmfh/Qs9GZjtwimuTpK8dqR3Gsl4p0=;
        b=t6mLMRAQqo9EYbkmDnsQB+m758d0olNyJipufreiKJLMhO1VLerZYMb8KEE21RS70m
         0cc30n5Sdfkfeo8HPpM+1yNOV7LJ4UZLZ6TZ5uLbCqtvR2bxvUecRqUV00OhjB6sJiD+
         2mDj7zPHFxbKrX9nwsGDlwwTwCqK082589p3LhlWRtnCwAvm7RPO9T+Jt0Kv07g0lExC
         sPgGXVATGYLx3F42gECVz2dHGDmbPV5/CHNTYA24i45e3bkQnyB1VUU9WOHD+QD4ue6W
         O+5hgGVY+9CFySQhrQeSc6DRcMReBo8MP3/2HmXQMQUyJQkTHl7H81c/jorzrarvP7Pc
         nYwA==
X-Forwarded-Encrypted: i=1; AL+hErFUoR0X3inmEfEHMw1KSZMq1zHMW4RNEHNNg2cnYTUYEoE+hOqOLFTj01rUjDZGJ6yg3LO5Wcjcuu8w6oc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEj9YF+RQ/gW2hOypy/K9P3XeBrIhEYMb7xMO9D4h1fHMHwcWV
	u7HJSMnN5h1muonlc0Envqr6q9JopyJ2Z5y0jXWfrsqKuoNOAMGKKLauhMuLsdCD3Qy54wq52jz
	7eW3pgjjMrVkmZI2wkTlTkkmdxYgXbwM=
X-Gm-Gg: AZFdTZcp1rWBO6i0PjI1N6qd3yBe4Om1c0ukOCz9xCHA3Rxv5aEsIgo6gO0oVPVkYPt
	m1ssTt93aYMP4s/IMNq8HhdP6jKdpaGntA5i5bKB7IwOiBU1CR785JyiOYJTJKFuof+U6kLWEcY
	sBmt1uORavS3YU2GbQNeCRn2n1GOnJOYR9UPhv6S+TuHP4tsnAjv7Wn73SyJfRe8OOqxpXV75ln
	wTwAxc+vyv5hhb1gITMjofDP3L93mz4mjhygNT6sB+h03GR0t1DF0xNGGwwGysiCrjNu+U8q+YM
	oKT6zz6rjmW6BJVRIIKySLyYySDIrpjvVxGOnicNhDQhke2qlZ5h4mJnVe4BavDe8PL/vktI6rS
	i31cdX4yLooGoH0Y6Y7K8tcXW7IrIbCM6ju6NhyflprxWZK6crw0rRFrukko=
X-Received: by 2002:a05:7300:2149:b0:38a:d71f:103f with SMTP id
 5a478bee46e88-38b181ea93dmr10165032eec.4.1798064351510; Wed, 23 Dec 2026
 14:19:11 -0800 (PST)
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222021952.1156521-2-oss.patchbox@gmail.com> <81d8a320-7238-4b10-8ba8-99139d783b3c@linux.microsoft.com>
In-Reply-To: <81d8a320-7238-4b10-8ba8-99139d783b3c@linux.microsoft.com>
From: Yuho Choi <oss.patchbox@gmail.com>
Date: Wed, 23 Dec 2026 17:19:00 -0500
X-Gm-Features: Aa3M54p_1liiqxI6dU0BdSEEZ949lpXVaPou1u0v_3Fvulu6QrgGRi4qSaZy0Gg
Message-ID: <CAGG=RgACYTwPCSQtMVepCtRfmVnaKwt9cGbdQcq9aXkq3Vhv-w@mail.gmail.com>
Subject: Re: [PATCH] hv_balloon: Disable the channel callback while removing
 the device
To: Sahil Chandna <sahilchandna@linux.microsoft.com>
Cc: Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
	Dexuan Cui <decui@microsoft.com>, Michael Kelley <mhklinux@outlook.com>, linux-hyperv@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, 22 Dec 2026 at 04:24, Sahil Chandna
<sahilchandna@linux.microsoft.com> wrote:
> Thanks for the patch. The Sashiko's review comment seems valid, a
> simpler approach could be using disable_work_sync here instead to avoid
> queuing more work ?
>
> -       cancel_work_sync(&dm->balloon_wrk.wrk);
> -       cancel_work_sync(&dm->ha_wrk.wrk);
> +       disable_work_sync(&dm->balloon_wrk.wrk);
> +       disable_work_sync(&dm->ha_wrk.wrk);

Thank you for the suggestion, Sahil. I=E2=80=99ll use disable_work_sync() f=
or both
work items in v2 and drop the tasklet disable.

Thanks,
Yuho
