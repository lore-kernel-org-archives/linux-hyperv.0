Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797661279;
	b=WMk2xH08I3HYDiC01B24X2Na/I+BsElKBEM1I/v1/JW1XHYcGm2BGaFgaoGJJMETFYc9
	 YadvGbNS27vAjgjoEDmgxJNTMxmGTrxT2lvj+PFE6eQygY010438TxFiuBFw7WXPorVcG
	 NrjOAupqBOVUc6iFcbpZQmPzEZIL3jJYjHkXD6s+nowh2JQ/EOkbd6xv7YdbOfHUcKvX7
	 s7P1/vK1HNs+Af9Utma9f36KBhsito4GKBrX1xrFBSXONBTtOeaQRHoV+KngqYhZWmnoJ
	 YvtOLlzU3xwu31JK+A4LLvgSzncAi9VlNCm4C/Qw3HYlQO8C6JOFOhqAYoUGRyOja+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797661279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=B/oFaCgwzFpvplUGzi5jyfs+81mDKYj8eOjuSx8vnSc=;
	b=DhEi4BL8aQouZgkq99S5xts4/Bkk0sEyj259hgcHhUd1NWsMIhvATVvyJir/XO4zNYoo
	 VBlvajcS30vBPuvi9U1UYqqwKJfx12idNN0Req0KovV9qkcb/TG04NVpJjRQoK6EOwTvy
	 3493ZOXzYvq77FnYzlgPIVlOVuB835XGgJ+bYOIkqgPzu8c6+DAatcOMo49kJ6qgNvcwq
	 uGAjD8aWy7AkxuocgpC1Yx2Sbn+IUYldePfftwCekkuLWyDcawg8n/hR1TVD8pjd0NBtB
	 Necuwhl8Gb3eFt3t5zoOk1tJJfspOIEaDEvPji1JEmsJKLScbb/Dq3yhjdGMIs9ZEAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fMKm+/TX";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0DE4606A32D
	for <linux-hyperv@vger.kernel.org>; Sat, 19 Dec 2026 06:21:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0DE4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fMKm+/TX
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso3962553eec.1
        for <linux-hyperv@vger.kernel.org>; Fri, 18 Dec 2026 22:21:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797661278; cv=none;
        d=google.com; s=arc-20260327;
        b=fhoNg79g5yUVo68/TwoKmgMfXg4l85JvD16NqKpxaTJwAz4HsdU+GferKkyx4LkHM6
         CDxzxlpbMB7L2GTfNVaFgMZzixIhn5+b3TfRgaSeQrsEwZdYj//SKIaW35xeAKCclQn1
         l+cLMvY2K6I5897rHfwWIbHbqP2WxhlH6xrRR58Ac3bZi4OUBknoaeH0/ww8yFnr9w3D
         291bSngQTUO3UrNQHmFOfA3jHzRj27bh8WyxPlT3jqt+sLJCdl78fM0QkPaKYzLHuotk
         6tAk2TOFU6Bd3INjiaf+466bBg67pFW0N6BVyl9S8YWi5pc2vGyq6/OKev12jMUijEDl
         f0Mg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=B/oFaCgwzFpvplUGzi5jyfs+81mDKYj8eOjuSx8vnSc=;
        fh=onvG0uMJiAo4ogFIL1IIJ6HrMJ2pXDVYnuEB2r+BS5g=;
        b=dTW4U2NY193VHjikqInG3NiQoymDJnqJ/EEg4LPht4gJebeBvzd4GGO8+l99ARLXEk
         Ix6+CEJJyFNjkvGRSRaM3os9OOGPOrOSHRYuXHrRj6WNZfO5WuchL1hpDboe7unWCPFz
         1Ub+2X+6qA5BLbdE68exxe4rFOlXk+2eT3J03vBf/n1KxNyQ3t7/LYR+xdBn1TiZ5HHY
         IhztbqO7vwfY+gv/69MQo42QfMLWCEI+qS6SbajXkLH/Yf831ipSj3QPZgJgeLroCbVk
         9C1JkjRy7G9xECPHs5Zpu6jZMFFqERsKdPkEu4LEWo+FPclRDLqH8MT6k1YgYfR7UxGq
         Iheg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797661278; x=1798266078; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=B/oFaCgwzFpvplUGzi5jyfs+81mDKYj8eOjuSx8vnSc=;
        b=fMKm+/TXlieVa4WEN1layDwKHHAIfVa4vTsuRVldPiEkI6H+n/vWXnCUJzWWq1D6Lx
         Ufi7b9436Ir3U0Z7s5ZLlmoVrLA3tCJplqhTfkCmPu7tj1kHbxaS3WwSPnhXxBgXwlMD
         2/bYOzj1kDLWgHv0wp7DMRnY4Mr5fVGRM+/Cm1wv/7rfNeq4bYU1VGHu44IkHPNyqKHf
         pGK0HGDR3gLKdnfn+lR4ldDcm0NzpF8BAvGwDzE/bCUUxIX4KxoIDU8fZT0YTkJwGvxt
         6sDK7fNGsFK3xiY9jyK0PtSsAREDv/JxUukeNzdP0VjaPbKojLulY4JNMElMwDca085S
         eBSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797661278; x=1798266078;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B/oFaCgwzFpvplUGzi5jyfs+81mDKYj8eOjuSx8vnSc=;
        b=v3+BjRRlBrlVooW532HdK7bguBW5bRzHhpzvwxLpi66bO3QJ8K2IdCIKmWrQTpXh/b
         yUz7pmuAcxpvTErgCewU2TA9WK3FnWbwHgISeZQcC8vatKRHMbfsz4o9T+hio69w3wLn
         ekojgRecFEl9PbKo22TQX8x4ZwYpZFztieam9FrOCZ8foWwFq63qpGkMCC+IRy6yWAQ6
         uX23lCHOzINXR7rCJViUbT6Fij/s4Yr2gNwE5gKq6NpIMGopQb9+Fqg5kbcMJ5PoIxjk
         J2YSgK6EWS7ovAPK+wz4OsB2vhgUNyL3iHH4MppiRVoRXXzrjofVjhS8PsglPUXuwEFC
         V5Jg==
X-Gm-Message-State: AB4q+uEJh+G8EuqON5qWxBeEeX19t8NyFFvtsvxSBsjnFGTcZSz+ZHw6
	5scJC/NScGNGbz41bp8x1CZ5iYC6LK5XKSBS7KLPP8Es2SEKNwv889UTusBAwM+9DSiS9TFQ3fP
	fu0WGUW/1V/k2TxkAeHJSXMXbybeIiNs=
X-Gm-Gg: AZFdTZeohcep29xxErLbj9xz9tYZ/kJIM9eCr3jle96v/AitCVFN6iEV5MOcjBLK0wz
	JIg2R48f7i+5dCeujOavTRMZ1VlOaUm05ynjS8vh7HKgz7TbvLEvtyyi+Mhu4hPxmDQkjY9WoFi
	8WcFYI/jNpQd7t8+OEpj4/fGKmVu79b9Tmqt0+MDDkS1//1sh82RThYD+SEjEptFBc0rfGkBEch
	2H0WTrlvjd7pyhZDqD4DvB43uOtqlJYVO9wzl4ywqsrs88F5wo2ZM0DZsjYZgbDXBMkW5jhR0J0
	v4G05UgXqPmeaE4BJlLRQBXVWWSIthbCRcG9HFLq6skRe27ZOBHFtS8koVmvSQYGnr2QPUhAb1Y
	KdIDvhB67cV9eHVCc4Z2ceRb4WPmJ3f50tjcjMj7WWQpeZBSSAGV4nI5ZryXDeZn/64y+JQg0uw
	==
X-Received: by 2002:a05:7300:b54b:b0:38a:468a:3b4e with SMTP id
 5a478bee46e88-38a9cfe8bedmr806326eec.9.1797661277756; Fri, 18 Dec 2026
 22:21:17 -0800 (PST)
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216221443.1983133-1-mrathor@linux.microsoft.com> <20261216221443.1983133-2-mrathor@linux.microsoft.com>
In-Reply-To: <20261216221443.1983133-2-mrathor@linux.microsoft.com>
From: Tianyu Lan <ltykernel@gmail.com>
Date: Sat, 19 Dec 2026 14:21:02 +0800
X-Gm-Features: Aa3M54qtbXOgRYvvocoJPg9Q2EEssmntC3xf156gIkLROmbHTTtuRzAe6_mk84g
Message-ID: <CAMvTesC=KFQRRi=Q3_NXacfxHw2rBTSbnrff2zdUqBC1n1o6iA@mail.gmail.com>
Subject: Re: [PATCH V1 1/3] Drivers: hv: Rename HV_STATUS_TIME_OUT
To: Mukesh R <mrathor@linux.microsoft.com>
Cc: linux-hyperv@vger.kernel.org, linux-kernel@vger.kernel.org, 
	haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com, 
	mhkelley58@gmail.com, kameroncarr@linux.microsoft.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 6:14=E2=80=AFAM Mukesh R <mrathor@linux.microsoft.c=
om> wrote:
>
> Rename HV_STATUS_TIME_OUT to HV_STATUS_TIMEOUT to match the hypervisor
> public header files. There is really no reason for it to be different.
>
> Signed-off-by: Mukesh R <mrathor@linux.microsoft.com>
> Reviewed-by: Michael Kelley <mhklinux@outlook.com>

Reviewed-by: Tianyu Lan <tiala@microsoft.com>

--
Thanks

Tianyu Lan
