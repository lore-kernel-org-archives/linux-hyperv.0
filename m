Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598849;
	b=Ayj0eqe9Vtdqj4c/zH2rybbp58UiFEMMnM2Bw23vvvkBlvZTYSMGOzdKbW+EPF4kJjyS
	 1FYI+PHZAEH4lAjNcAD+Ww/WYpIR/SGgC9byN31iv7Ys60Uo2BK8b3WgiN87h0TSnBU3R
	 UhWbRyhgpzYq1rHaVoCnoQLbcwNH84e4Kl3B8KmvkV8a+F32kYuKJwMHvctIGGf0OwIRj
	 kXNcAg3bl6vdVibpNpT99EFE3+J6VOQAvbWB8RRa2Ymqhvt8TuDglaoludy5mw0J/kPqX
	 Z4uKDBqM9E+gcYctXiNIuPnaWE8bwZowfOOoWSgD0Cyl8VCBLp4gNQcb2KEJ+G72qvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bNmU5EBS4vLY5z7A6DJ/pMRE6BEBURflezEJopbsUf0=;
	b=GZkb7ZtTT4y0FdMK+7wUs1ENZxSSlelLJkJYQMX72I7qx1YOyTBH7dis7+ogqr6yPPIY
	 dZtAVxOsXxrNOij/ImSb/Thd0RH5oo+BLr+dBdL9Npwq7snIRgAFRkIYyDm2uss4SoXGI
	 ZeIaTMdZw+h4M5SNkIKSYGg+ziq68hF9TdXRw/d9qWboNja+zuxzhymatIEIshsnpaIk6
	 O+wbZ0+pP9wP8guFfXxKHmkhBe+VLmOPtmuyq33UbWdHn3xr8LzgCMHzq+C+pDPBBACgf
	 e3Wsu0La1qcaLy9QAFx0dJsbi5tX3kfhqEbGXfxuKnaHHAx9CJDhMGdGwMpHd63uNmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=zwTeELD2;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8A87606A6A5
	for <linux-hyperv@vger.kernel.org>; Fri, 18 Dec 2026 13:00:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8A87606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=zwTeELD2
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6bc48670259so2082213a12.0
        for <linux-hyperv@vger.kernel.org>; Fri, 18 Dec 2026 05:00:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797598847; x=1798203647; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bNmU5EBS4vLY5z7A6DJ/pMRE6BEBURflezEJopbsUf0=;
        b=zwTeELD23jUD4FLVTMn3hoVL0qR+drG9qSsG28OWDHpVwGHdmPeNqjT5rf/6J6Udzk
         xz6sA80qplOTAX7BwATIqYfW7WaZwHIpwA/k81MFv7/9UgnzU32DdIAKMQPmmwbAFJBM
         ZQeaY/m3b/9kj00atT9gIwjSIoZJRwEgSDCVSqrhTXPck3XFfbONTX9Ax+m9jvLctUOy
         fC1GOqXi6CIWbhLaz6Wb1Mbe2JkcizWovt+U0FNxBbRNVl4D2zBQAZ+6PwZ9elpJCtXg
         Ur5npHXDXUtLAtGdRaP7HEEUyNaLWSVhKNzVeECxw6mcJ65oBxYlT8ipKmOvEopaiiNt
         YacA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797598847; x=1798203647;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bNmU5EBS4vLY5z7A6DJ/pMRE6BEBURflezEJopbsUf0=;
        b=hqdmUtRViGY7451/TxsEGjfbADBZFaq092wHgXe2KIoZNaTmr7bhNADyCH2aOjJv6U
         19ZU0bNI+OfKcoJPK2rV2oTn3zo4VslntYsInHi1WilHGwBNP/2XJmz37K0CtHjf8F88
         LN+WlcKSNfZR/fOc026+CCfpnSiqqsOgti0mhpAvW0Z9KoMOPdKlxGVOBtctA2qmld/d
         iSxq8oF7jT0p+a8SKPeutbz/xHSKsoD1LvCHgJrshb8EkyqGoRNoGP1ctgnsSrG4LVp5
         5vK/x4koFNioC8EwEaXUFe4AbL5iX942nyD7m95fn6qDYxkvj/wR5fueZQwSVHGDG52A
         HsBg==
X-Gm-Message-State: AB4q+uFRch8n7PULUL8VgT/A/DozltY5eZlFGbY3wR7jKFSTcwLlmOPe
	NVekSsLnESvqMcO6D5V/sX+Yt+Wgm0xZJ2RSHeC+Yui1t8EHbs+3CuwRlc9M3JrGuQ==
X-Gm-Gg: AZFdTZeNJJac2crjuhu8gGMj3JDlMzPuwt/gHiJ7IjbnoizpVHak48xmkcaheLEiRX+
	VHsyxDlC0lH+U5eMahnXs0gftML50t1galiGk+Si5HUr7JmXx2IZ0hz09Me+V93KJEYIbHjjaVW
	J9+bVWU6sJSdvB8+OTqHXNu/7HTOU/OXUM739exM7dQoDnhSCP0zgUGDwMknulatCkYisN0DCZ7
	FtwnmuegUxsWCiaxNecds5ZsXCfgfOmw616esBu08Xsh5laqy3t9Jb0MJlHwIfrNCH3a+Xby053
	fsRs/VzvDRIXWNldCAMgkwx7nr3/Uoe2lBVjHzJHEinI+W1s+cZStQjbX2V6fYC2c7j1aPqnBxb
	CjwgZaqT0TE14R7pf+E2RVRo0W6/XBbjbKoovcPfkapuWehQ3tSKOTJ7JJQ3vO/PLT8bqKgaXHG
	jEXGwRARoLn3Xw5RIuH0c/X80Ua3EaBJxdMtMdu1YQ/0Gqr2Bzqi1v1pPzqGPsqLQdSNY+meDhC
	wMaHaU5yeWe3aAwWRriZA2PcRafZ3lyeC8S4nCLILmtcdlCpeX2bjm2O7tMwCk9AqDbpYMcsUZF
	2tRnDlW6GsMKa6YNEXNOwTFxuoZERJXqVeHRY78TMwprd1TcerQqdCj5tcf90+H9JtVTWAYFaaZ
	sue2JQtywuXaAEV8rLH5M6v9yqCgNIN/dYPtnGJfHXBwf7fjYTnVvYTKqwoLxzytsoTjFNRtSHx
	66NJj6Ni+C2+lYJT1blUk2YSMOPK1+SrCgrCmUYFMnBgzdeqOSNsZfP4SNrcJKIFvTMVJNsJRgT
	zsIZs6EwU3mIUAilds8UUVCixBKl+jbh3Tvh+msZ4uDiicx9G9ILWMHaRttcI3KQ4lSS3l/uKRZ
	nD+PvjliLUbrdyKEJ1luWQRZGnxmL+MXHX8=
X-Received: by 2002:a05:6402:c50a:20b0:6c2:a9a0:a69d with SMTP id 4fb4d7f45d1cf-6ccaf58f7e4mr990681a12.19.1797598846469;
        Fri, 18 Dec 2026 05:00:46 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d8d15sm3958145a12.34.2026.12.18.05.00.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:00:45 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: ernis@linux.microsoft.com
Cc: linux-hyperv@vger.kernel.org,
	haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	kys@microsoft.com,
	gregkh@linuxfoundation.org,
	stephen@networkplumber.org,
	linmq006@gmail.com,
	juvazq@linux.microsoft.com,
	namjain@linux.microsoft.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] Drivers: hv: vmbus: channel setup error path fixes
Date: Fri, 18 Dec 2026 14:00:46 +0100
Message-ID: <20261218130046.1511128-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <aySx3ZHahyp6VfDq@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
References: <cover.1797087109.git.julius@bairaktaris.de> <aySx3ZHahyp6VfDq@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 04:09, Erni Sri Satya Vennela wrote:
> would it be okay with you if we fold those primary setup-error improvements
> into the initial VMBus patches of my v2 series and credit you with
> Co-developed-by (along with your Signed-off-by) so the maintainers can
> review a single consolidated series?

Yes, fold both patches into your v2 with Co-developed-by and my
Signed-off-by. This series can be dropped once your v2 is on the list;
please Cc me on it.

Julius
