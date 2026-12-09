Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796787972;
	b=xBfV5BlNUOkU1BJVvZTeCDOZfo0aiEu+AuH9PEr5kGBD+v5TF0IOtEeheojsE2YEF+G4
	 5THH+sK0si6jAm+ciwnTfS1ZDXWtpWNCYe0wYQALCEAmK3k7qbn7cVpBfVQOUxvULqvUv
	 9vSZrOyW9qtf0hUuPy5DQt8D1fRPgVRad0tSi+j9nRgxbEISVGsKmg5ojkop8UgBw9+gX
	 Q4Ws+Sz0xQEUh4bSw4bMppQu9Owo8TJgmF7SW3VIPdoKStaMQqQ74WVQgXfPc+QkJ++DQ
	 Xn4kizFjnN49HdY52yM9mRkTazT/R++v11IQXXXWvD0JfmKgRc2l+qbhwQqqeRnOKfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796787972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=NyoRQaevC3T39GATcfedryMLpOGQ/WfTZyKnflPTS38=;
	b=Xfwyb6N11J1KZF7yhTbhXN8wsln1McV2yVszGtETuop2tVkT+xLSZ08O5QuoGWf/OvPh
	 vhnsXCC8Qst2pQa07nYIJ2Ji55Jvr74AzSXrGlC+f/rbGSPMFOzlTcqXtrTQHbWHFCzmx
	 mo2tcTkvADwbYWfrbFhjRYSX2vNvfn4rONK6qdugrZLHJnJrWf27Z2Mnr7wg3+sVbC+5k
	 CjncamsTyZsLONanFy/rzcIcSPa8n/eg+odVFjYA4wLWwTfdnEb4/Of5wuEK/Z4VnlO5j
	 yVXQYkyHmJK+nVtrCyANQL8gK4+U9YHxKIXAV4qOj3zfww83VslxrwCQPxB4H/HCFMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="ElW/Emnu";
	arc=none smtp.remote-ip=209.85.219.72
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAC41606A32D
	for <linux-hyperv@vger.kernel.org>; Wed,  9 Dec 2026 03:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAC41606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ElW/Emnu
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921dd642509so9411436d6.0
        for <linux-hyperv@vger.kernel.org>; Tue, 08 Dec 2026 19:46:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796787971; x=1797392771; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NyoRQaevC3T39GATcfedryMLpOGQ/WfTZyKnflPTS38=;
        b=ElW/Emnuik2zjLdqdZAfldfys6Rtdgl0nOm57urfYsgxzqO8ePXNOCt1fGlMo6+Epo
         v9awOoi9WD/1aZ43760pyFmcPDn58OPEvvMZDubN9jPRYSTR2W6f+wwlk8v57oKCa86j
         ETX32eu1JZLoLmG3DjXrAO+K8WA0WK8YnYZvlUrXOT6om5KPNxCsNEmtmF/Au0FF+gr9
         jrslmbiZ40Do7sslXUOFHcSXc530O5JokWiRhkLxW3zsvCdV7WFBsbGornJDhdcqLwOb
         NKM1lu3A4TbG5krdQjBwthWY0aIJIVl+fdtBZsIvUvY54LkIzR5wBO7ii60QRvrStfXM
         kgLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796787971; x=1797392771;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NyoRQaevC3T39GATcfedryMLpOGQ/WfTZyKnflPTS38=;
        b=P8PDT7NyTMHumJHLDpw/ztrU5ZGoWWsU/eWahGEuuOGN2G5j9f0bUD0ZvbTTMFLUQT
         vxq0hcu8dLcH3XskSgdbT0xt+HDc2AIC7wi6Q2omr6nsGvK5+xR36s55p8EPynaqb2NL
         p1FViWhyD74TUV7Zb1h01eRfSpBui7V9FdTqQJc6ohuLEwVfCVZhA4PqSO7C4U+lEsgD
         VuboIwKqx9Igm4nQKKznM21RR0Oby+hxTNFAmUTqrjLeRwGJsBqjUG+IlTzzGbjSwWL4
         3c91Khk5dHVLq/5AUijwjG1RghNyo9Khf4Qd6pBNyWk2UzpxFAXUGsQZ83uf8ZPMxw+u
         iUag==
X-Forwarded-Encrypted: i=1; AL+hErFS8RL83B9yaRl9QQMWtLkZYQDfA/JAaDw+O+tDZG78rt7PF1Ux3y8uVxM8sbKE0ABjVuN7c0Y7XwjHQQ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+pd+vICRjId9tlz+KkgO0eruf8APyW2ZynxB8r7vS5gUvSiBp
	mIMp9Kfr8RaaWIARszxLd0AIA/1TlxOUhvVsKg316mrhmJ2bq+CL8iZEYfvycyzEWIVYrQzCHWO
	0cS1525C3gA==
X-Received: from qvrs3.prod.google.com ([2002:ad4:4383:0:b0:923:aafd:bf10])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:3d99:b0:91f:289:5ea7
 with SMTP id 6a1803df08f44-923c361ca3bmr20823166d6.5.1796787970753; Tue, 08
 Dec 2026 19:46:10 -0800 (PST)
Date: Tue, 08 Dec 2026 22:46:10 -0500
In-Reply-To: <179618099162.3305.14943192357429817825@kernel.org>
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202030600.416477-1-thnkslprpt@gmail.com> <179618099162.3305.14943192357429817825@kernel.org>
Message-ID: <willemb.7fcc7bc44560@google.com>
Subject: Re: [PATCH net] net: mana: Handle CPU-less NUMA nodes when assigning
 IRQ affinity
From: Willem de Bruijn <willemb@google.com>
To: netdev-bot+sinfo@kernel.org, Avi Weiss <thnkslprpt@gmail.com>
Cc: netdev@vger.kernel.org, linux-hyperv@vger.kernel.org, 
	haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com
Content-Type: text/plain; charset="utf-8"

netdev-bot+sinfo@ wrote:
> Hi!
> 
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
> 
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
> 
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.
> 
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
> 
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> -- 
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.

Please respond, and Microsoft maintainers PTAL
