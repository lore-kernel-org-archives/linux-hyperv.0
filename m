Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796624127;
	b=S4aiCIfTfQeeHCtbF4ONhc2ArQw9eBxRVlFDIZRAytXTJYtgsdeC3ooDmOxPOGtWQkqU
	 ZBpFEM1gwi3jyGNzLVzSAIfMxIfvfS5wB6p8IayGZ3axR5IO1C7YztXshFr3UxMEL/XcV
	 YuhEAQ0e9aAQYT0OVXaiFT+gojF/zo6ZiVqJLx6wIlpRpjK1aHjlpGGOzvKGsm07CHrV0
	 3wqK9vEOWGT0rY0NYjktxY5jL9fCGx0NuA0xJsS/enTvsA9Jcf9XmLQMlR+s6E01MS74L
	 ic4WoF1fQEfXn+igRMziAZMtGwFf3GQwLZqdXyJuhqVfmxQ3hI5zsSGDgrVHxj1tIvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796624127;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Message-ID:
	 In-Reply-To:References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Priority:Importance:X-Mailer:
	 X-Originating-Client:X-MBO-RS-META:X-MBO-RS-ID;
	bh=B/rnHYSd9V6v/j6RD25SGljC21lKgQeCKJem7xEJPl4=;
	b=Ke0fOMin1a/YjMLnJ8koZBKVZu2JQ1pFnC7Vh5/44CTPQfukGHqEoGWEso8b/3SjVZU0
	 qEzvkMAs2N4+JyFuVwFZKRp6A30Lylx29kZKN5TwYp4f9SNLrRDg/qa/cfCXz6PRToPTK
	 amEZ0HIum6HlxijCO8EPNTcS9KKrK4L3dR+C6qI5oj8Uq8E93lkIm+yqa/JoKuXeR/+B3
	 nc7gTapqbCu88f6dwKy1ayggg3YAvMf/WXbzhXyl6dh119zhFImJIcyKKgJLbTQ2wjh4V
	 BCvhoOPPtHnjwKHs9aVB5hALU66gvWizI4tFHbjJMWv0/rRvPl3yMM5zBi7XV7Znpeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=fjOU+ojd;
	arc=none smtp.remote-ip=80.241.56.152
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E593606A31D;
	Mon,  7 Dec 2026 06:15:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E593606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=fjOU+ojd
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jjWzw28wrzKn9C;
	Mon, 07 Dec 2026 07:15:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796624124;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=B/rnHYSd9V6v/j6RD25SGljC21lKgQeCKJem7xEJPl4=;
	b=fjOU+ojdEsfDocXBwlpPnT+Ode7EA1AoyEvUCBHpQjXD3UsPSQ5XD2sMY5s2yiG89W04mX
	Std9kEfuZ8QiLIuR8qzbE59UCMwydEbN4WgdJD5Rd1cAhwgSeMCYH68SZgyrK4dG6OPhXc
	KKSmHWqBL/WKh7Br5CvMC6ITfHStsOEAk6TLPTKlfDZ6c0G4kM4drtaKhg9n1ktdlzXQ1g
	bpmj4cDVuEyzG0SsCGqpjPJLbvlQ03q1KRs2t/LXl8CFSZGvZbIcycKdnH8MJminPYmhCM
	jjAGZVKBC/ar2njLJqR06kzI3zOjR4uA3njRYRhZHpWqfGqkNa7+hgF0ixAbFw==
Date: Sun, 6 Dec 2026 22:15:22 -0800 (PST)
From: vdso@mailbox.org
To: Naman Jain <namjain@linux.microsoft.com>
Cc: hargar@linux.microsoft.com, skhan@linuxfoundation.org,
	rdunlap@infradead.org, mhklinux@outlook.com, muislam@microsoft.com,
	ssengar@linux.microsoft.com, anbelski@linux.microsoft.com,
	linux-hyperv@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, corbet@lwn.net, decui@microsoft.com,
	wei.liu@kernel.org, haiyangz@microsoft.com
Message-ID: <1421382001.145389.1796624122840@app.mailbox.org>
In-Reply-To: <762d0243-ec02-4049-96ca-27f0cc6fec8c@linux.microsoft.com>
References: <20261203054302.3544702-1-namjain@linux.microsoft.com>
 <580714666.62719.1796457238593@app.mailbox.org>
 <762d0243-ec02-4049-96ca-27f0cc6fec8c@linux.microsoft.com>
Subject: Re: [PATCH v2] mshv_vtl: Add a per-CPU transition statistics ioctl
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Priority: 3
Importance: Normal
X-Mailer: Open-Xchange Mailer v8.54.538
X-Originating-Client: open-xchange-appsuite
X-MBO-RS-META: eh7fsdzii5khzriyykbu4i6nsdo65d6u
X-MBO-RS-ID: ab3dd7e00ac43b39504


> On 12/06/2026 8:33 PM PST Naman Jain <namjain@linux.microsoft.com> wrote:
> 
>  
> On 12/5/2026 1:23 PM, vdso@mailbox.org wrote:
> > Hi Naman,
> > 
> > I do remember num_vtl0_transitions was shared through a /proc-based interface
> > but maybe that part wasn't upstreamed. The new interface is above and beyond
> > that by any measure.
> > 
> > LGTM.
> > 
> > Signed-off-by: Roman Kisel <vdso@mailbox.org>
> 
> Hi Roman,
> Thanks for reviewing. Yes, there were couple of challenges in
> upstreaming that interface, so we had to move to this new approach.
> 
> Would you mind sharing your review on v3 please. I had to solve AI
> review comments on this one.

Hi Naman,

My pleasure, thanks for pointing that out!

Cheers,
Roman

> 
> Regards,
> Naman
