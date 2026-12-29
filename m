Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798569976;
	b=VxFW2AMDRO6taPvFdftj7XGDNacBOIf8e9Ib+VxqVkWLQqKoTaEpf+yYLr8fLMN5jT+3
	 3LhIZrXprgA4l5F9kG+UXkBbc0ycuRWJTPGSFoLpfHyGLkUFhLW04EkyAoL6i8+cFOxr3
	 HAKwgNPTtIdNppUVpfQMvU/eBTWcPlpR3RGY0YkfwuBd542nK0ZF60GQvtUvRgkekjNp6
	 m/KeOYxVsQTdbgXt+mcnoGMacVHIgXj+DmLH0QTa4vB08wxgj6IacAVclbzmRT3DecteF
	 l1VA9J2ux/FESijuRX1utiXlPIZA4QkjeCkviAdLIfXMnX+0FXhiBZLkiInhPrvdPaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798569976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=H67vAE0oamXe2N7dHG6/vHxVFcJfNwDKglFc4dnhqbQ=;
	b=XQTkP3QDs1hfTTERGhfNKafrDmhCLFKnG4ykEUZAJp3wjOMzWAFttgzyflIci6xEzYlt
	 RpJuCiqrWwE9kLTVAIBwcUjm+It2zsSKj+QAwPdcgLDzvBgCBGUVmmbnXqBNbufFsoxT8
	 NxuEPmDyOwW8ArpL93byjYhf6JLx4DCsGWV8Gn1RBVX5Fb+jB/8kfjR7IFw+f00OP9AJH
	 V6BZnunQ/8O+SqkMWqsi5QaPiK42qLIqDmPYn48TPGH9oPAHST9KYq7SsjIT3BT0EBdiu
	 1nFIsZt/bckmqn/hxjT8RHQH5nV7vfiJwTf2fL2vyWxBIrJn8jmMvcfi+lKnFpTM5xA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iz2SfHDU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDF2B606A31F
	for <linux-hyperv@vger.kernel.org>; Tue, 29 Dec 2026 18:46:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDF2B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iz2SfHDU
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38af265f23cso14321136eec.1
        for <linux-hyperv@vger.kernel.org>; Tue, 29 Dec 2026 10:46:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798569975; cv=none;
        d=google.com; s=arc-20260327;
        b=pU7uocRYQ+MYiHJRg5TJBX039OswTGWXtc/5Ntp+PkQF4ZgpIUcEDI6gcMQlhdrsKZ
         jxzEQpWm1oiOSTF2TrKGCiYwWqKRY4wLmagoPQ4hm7vUr3H59jcA1nDv4qORdCXCWVZ+
         DRYqvY75YiRPwTo3RtC/1vg0iYV+Ms3om+Wp8QIzfZUvkv8HNuRV7Phusg8tsmMgG/Uo
         xKfSznDj9FznYTmqB3ElfteiZjUI6alo5+pz54o00AHeBUHnC3PhP36DogOy6Fvb5iP+
         /TnjEnHJanlBiY5oT1DkEcKTtKH+ONt0k2CbdH1WlfXOjb3PXNFw80x9xg93VAy/5a+S
         iBIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=H67vAE0oamXe2N7dHG6/vHxVFcJfNwDKglFc4dnhqbQ=;
        fh=0G31Op835yiuW7DNT7unnYY/Vq4/itXSa9S2WleezUE=;
        b=Qe4URW1LX4u6VHh4d/irl0ZaOlUcb52+xsenwNNHdKZDCbatI5bnaAJKbU1QfyKRI/
         cMCTkez9HNJpuR24oeA8M73rN2Sj3199Mtz0l4twixIWgfncY7sIKRriVuPeGc4ohoDz
         hmPjIER+OgEsigrKrLZ+NzzW8gVlQMuWazTecsfDGt6ejd+uuW2n/fWGIk4ilCdtyJi9
         n4gRRIiSD26Kwxradem6XBS6/4WVH4YDW6Idsj/8n/3PQxZK04Hd1t6VC7QjAd9JZ7+t
         NRQtslZm8F5a0/JJ7L5/TvUK3QA4ZguHCVIHeFEGxuC1R/RCoE+03Ae7waufIrc9qGxU
         EZXA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798569975; x=1799174775; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H67vAE0oamXe2N7dHG6/vHxVFcJfNwDKglFc4dnhqbQ=;
        b=iz2SfHDUd6XIZHPAqkS3FCIwja5WhcC5J4DpRmcZrUB6Hhr8wG0ox+7eL0MNL5hjTq
         /PspGJxVusui12pvMRX6u7LpCihc58UXbzXkkyQLI321TeG4hU1K0utQT44S5WrTLTBw
         eNZb0biR8gmiFIEYJaSJtmFGzhecFwyjogQVrkUa+KDTJIvAfdDDNCoC+UhITV5Ei2xy
         PUkdV9czgQGLYFkwT6N5Iub83A9bDNeXis0Y4RW/zVw/+imMva+ZVuzcx8pXFQ+cre4H
         WbOaaqefNx3MhQjeIM4UgEbCcP5pZzU84aWDkLvL28/Kqo7fx/Ho0VFTMx5oSNVrE9WL
         6ZSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798569975; x=1799174775;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=H67vAE0oamXe2N7dHG6/vHxVFcJfNwDKglFc4dnhqbQ=;
        b=npuWpWfEE0WXV+1f3SB0FsyfOJIrWU6x5YP3yE1TAPRjlYQ4Le7THa6nYvZE6bCL7i
         Uj15hyYR6pxMEgAzzX3DwXm6DjqMiYDoQhn3sc4mgLjWiH0zFNbmLCBdetXD0itvd1Gw
         1vNA41sOpik2LydNmX0lSHiRQCoPbi25UYue0JATzpTu1ydKIRCv8F0p3O/1+m3FrFe/
         l5smScK4Z3YL7AId18UtQKRClWR7sPeJRReq7gjvkDPFrsBCaOLm0c2HWbCApBwBjMWp
         OQFu3auYRBi6OqcbuVyN99uqgZu2eHe2D0dY8R4T556AMascUJQQ3c/MX41/HdkiJTQZ
         tMSg==
X-Forwarded-Encrypted: i=1; AL+hErFrFFmrZDLi7x4AwsKWwnXhvExoUT2FeJBo7v5zmqFOUOcAz+9kidb/AKQZpuKTKvEJpNfbpfIniyK5//o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOgT5DtZzo2FF/ewu1DZH4w7SSYlr9/56DhyvFTcVoq/CTRw/x
	DNGJQXRFGugQm97NbmhKbznscNLy7JxR4Z3a1yl/4OfF6d8WhVM3WnFkOXEzuNSHVI6+brhiaHC
	u7ze3dCwdOSc1DmO2+kaoIP0u8pEOEdA=
X-Gm-Gg: AZFdTZddRVJax48XdYgnJWaAYXyM26xEo/mr4CcBS34qZ8M6wBE0XsaT8JEL0sl/zaT
	TA7EyVh9oLuujZ3O4o9qSjZlmTKdrc+B9yNo/pl8rf2C3iCvNZWhHcT6azuuxiZv7gxl4eVeefQ
	oSYoTwxIZukWn1PCAWdJV/J3g3gHEKtd4rCiLdaEF862LyoPZOcJd2W/6EmP8Fk6T7tl6PgDITV
	TrULjt33QEvojFgZLB8mpNacz5W+n7xW8RhQCJ/C3GNV3HLXIAZj4S9Qd4ZFBP3682PIHBf2jJp
	hkke8d8BTVfQJeKsganUAjAEgIpjOfUjwgASeWXyCMKHvhHDV4IfwtkVoKdIzG0sUkxb5V/0U/E
	lEfqiFyNOYekd8LYJ5lHUcS4t49SuxB4UMbBdrtn87MhWqwd1U92c4216OyJ+tZRNyQTxU9xyJo
	12m1c=
X-Received: by 2002:a05:7300:d507:b0:386:a8a1:9855 with SMTP id
 5a478bee46e88-38b1487aeb9mr35407823eec.1.1798569975128; Tue, 29 Dec 2026
 10:46:15 -0800 (PST)
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222040714.1229230-2-oss.patchbox@gmail.com> <edf0dff8-0f61-4109-9e3f-a30fc44a045c@linux.microsoft.com>
In-Reply-To: <edf0dff8-0f61-4109-9e3f-a30fc44a045c@linux.microsoft.com>
From: Yuho Choi <oss.patchbox@gmail.com>
Date: Tue, 29 Dec 2026 13:46:03 -0500
X-Gm-Features: Aa3M54q5l4b5gbRGKDbv3MEEV3Bi3bVOs8HLalEYtLy5dx1sph04_Gj4Y_EW_RM
Message-ID: <CAGG=RgB1+n6yE_To2Y_5ttWqAxwJPkAMgnr4dFQ3349tOxpJew@mail.gmail.com>
Subject: Re: [PATCH] scsi: storvsc: Destroy the error workqueue after closing
 the channel
To: Naman Jain <namjain@linux.microsoft.com>
Cc: "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
	Dexuan Cui <decui@microsoft.com>, Michael Kelley <mhklinux@outlook.com>, linux-scsi@vger.kernel.org, 
	linux-hyperv@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 29 Dec 2026 at 01:30, Naman Jain <namjain@linux.microsoft.com> wrote:
>
> Similar logic exists in probe as well, please check and extend support
> in this patch.

Thank you for the review. I will check it and apply the change in v2.

Thanks,
Yuho
