Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453493;
	b=FzP82cqipZulw9rkdVhY8yIyoBI0OQDMn5Jj/+2PVbBLgg8LnqSdWwVYsbVsVJCgRJER
	 A9dISV/1Qo2M9CAUe7KfNg6pOIYg0xkzVDD1jb/ckLCW2297PWgDt7ycn1EVqtxeFolOp
	 tx9RUK8o3VO6jSTM7YmqrUEwScLQgdQwL9zWrB9gjHluC5nynrqKLHxpFO9kRtJmPkOhB
	 nt5oBZcFua3AU18c0RBFn2skyd0Nc1+d3lR09alDGoJKT/a+mw6L3tfjqCFbcF0EZ0w1z
	 ZjTvAyUqcC0qw+9VYxfXKFNxWgisrlnPEq6te2iMToFR9RKNJbzIfofVl3BQguOyxag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453493;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3eWcrjPFK+7aUSvaYHibMIL+QOhxOND7J+v1KPTS4Uw=;
	b=OpdAg5r+y4wXQPaNKXG+fzD7uww+zmds5QptyVWptXUyLL8xaaNiZ1N/8xupWsFr6ZYx
	 TCJpeG7c6yoQSv4uhVF98zEBu+oxD5B5uScQ6+q+p/k0DVQV1rzXRfIb7hl4VqDEDvInG
	 1wixje5dNCHlO7u3DhxQ+ouFvclotNucpVahj5TyuwXpRodMddhAcFCCxBeeP7kqY68DQ
	 R1Mjso13OsmGNvq00RTLPuGGI5w3hHyYkCZmvfWChH+cD+D3G1O9l0ZUAbyKF2iXo8/gt
	 1eywlAdI6whBr7otRnabfLDJEvwLm6HtdqRf/VdbY8pCanAi8cOI3oKJglsr+vAmklw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AhEKz18K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 873D9606A31F
	for <linux-hyperv@vger.kernel.org>; Mon, 28 Dec 2026 10:24:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AhEKz18K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0739D1F000DA;
	Mon, 28 Dec 2026 10:24:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798453493;
	bh=3eWcrjPFK+7aUSvaYHibMIL+QOhxOND7J+v1KPTS4Uw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=AhEKz18K7nTnhQe1IWr3+CcUyo/EMmRlfCawZD+CyoUxyNzetSRkf3rU2hoaivsxt
	 bpBWKx7CTmO9cbN74VybMI+IJRAJqbZoZyr5i2eadGBP6Xfta/rnl7IcLX2zpJY3KN
	 7A2lpdYZejxO8r/Sjd3wSuWy07gCxLdb6fFfQm4Ok4qQoSZZGl0+chG/1HooC+oq8u
	 84MM4baquXdajiKRAiTUYZd+2fTZz9FMavXyGaxU7k4Di+2/mv42HXZo7hWKIdmS+w
	 bfeBGKlzxctHVd8vYzgh1XHwmbfvMGXCV6MASz09ACNTzQcmrl/1AM9nEe/rt0kMVo
	 zRJp9w4vOhY7Q==
Message-ID: <sashiko-outbox-290216@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 03/13] mshv: clear SynIC mappings before freeing them
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wei Hu" <weh@linux.microsoft.com>, linux-hyperv@vger.kernel.org
In-Reply-To: <20261228101345.4087506-4-weh@linux.microsoft.com>
References: <20261026141512.2987985-1-weh@linux.microsoft.com>
 <20261228101345.4087506-1-weh@linux.microsoft.com>
 <20261228101345.4087506-4-weh@linux.microsoft.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 10:24:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mshv: spurious Fixes trailer referencing refactor commit
  5a674ef871fe
--

commit 9f1d7c6f90890504f26b9b7a414f4609bf369d4f
Author: Wei Hu <weh@linux.microsoft.com>

> mshv: clear SynIC mappings before freeing them
>
> Map the per-CPU SynIC SIMP, SIEFP, and SIRBP pages (after validating
> non-zero GPAs) and publish their pointers before enabling the
> corresponding MSRs. During CPU hotplug teardown and initialization
> unwind, withdraw per-CPU SynIC mapping pointers with WRITE_ONCE() and
> a compiler barrier before disabling the MSRs and unmapping the pages,
> so local interrupt readers cannot dereference stale addresses. Address
> the CPUHP callback CPU directly and only disable MSRs that were
> actually enabled.
>
> Fixes: 621191d709b1 ("Drivers: hv: Introduce mshv_root module to expose /=
dev/mshv to VMMs")
> Fixes: 5a674ef871fe ("mshv: refactor synic init and cleanup")
> Fixes: f1a9e67c1138 ("mshv: limit SynIC management to MSHV-owned resource=
s")
> Signed-off-by: Wei Hu <weh@linux.microsoft.com>

[Severity: Low]
Should the Fixes tag for 5a674ef871fe ("mshv: refactor synic init and
cleanup") be dropped?  Citing a pure refactor commit can mislead automated
stable backport tracking.

That commit only renamed the per-CPU callbacks and moved synic_pages with no
functional change.  The bugs fixed here came from 621191d709b1 ("Drivers: h=
v:
Introduce mshv_root module to expose /dev/mshv to VMMs") and f1a9e67c1138
("mshv: limit SynIC management to MSHV-owned resources").

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228101345.4087=
506-1-weh@linux.microsoft.com?part=3D3
