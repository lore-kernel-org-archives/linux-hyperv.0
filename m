Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797451291;
	b=40LJ9RKsm6uqkt/BxNHd9UOwH9NB1YoUfs0psgpN7/zuVw2chjlwaYz8SeUGCjkYUUYg
	 UTrbvQi+eWTLx475wTrIKXNeyI/cTTXgAVh2t4qsyPRY+6ce68sdw9KDz7S/6mE6QsaID
	 G1mkheqfMvCdQmT7JAAAQlseBwa7snAeXLN/jv6n8AaBR3u+Z2gB3CISaVzfZZkRrPYFA
	 YkfSvW3D9jGeNakyievqyBqQYAiTl4g/CCjfE7mFO+Yolqm4zYd3KYSqlQp/8sskpCFGT
	 Yh9udi/tNUOBpkWp2r3+5AnCvc5NnJoObdzCWQ6v8xfl33u2NovfT38b2VsPmIYLXWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9JsyxGiQb8tL03x/g1SWCFf7YzjaCltN0Rk2ezTQyCs=;
	b=trbWdJE1c/EEpQfLjax5ACGA4ykU+UuuZwEppG0CRecmLYyfZx7Mu0fQkV33MyjR9hnu
	 OAortvVEypRcP8i/joL33Wr1WWxVuxH5L0GMwrllvsP8djL1YuRzbzcbUHUTBEr3VSgHX
	 dnhBw7Cm0s6DRHgP7dYXfxDcoBFRhOR6ShbHPPGxyJHhHAILbuEqFwFaQzvOSHMq8yq4+
	 TlzZYpOEvyq7+Cw7L/1GHUiR+rGIuxU6tXDmqnAV9N3BY6eueQ04gifbkZ4fF8/JOgk1c
	 4mw/Q2TorhsNfl32AiiE8Dec5Vf0W71Dqbp6BPPWDgmMO35ChLnbFV93O6n4JZgNnSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=S8mwraxZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AED59606A31D
	for <linux-hyperv@vger.kernel.org>; Wed, 16 Dec 2026 20:01:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AED59606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=S8mwraxZ
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-492690dd5daso1943498f8f.1
        for <linux-hyperv@vger.kernel.org>; Wed, 16 Dec 2026 12:01:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797451289; cv=none;
        d=google.com; s=arc-20260327;
        b=SA5t72gXRkHKEcPWNV9Mua0gvTBThOiSVK5c6cmwLC/Mvpc0XwGuLOibW46Vb87zXJ
         pzr4i6wFHjkMgrrCWF7epkafM7S+8f//8zH7a3W1bAKhSeBWqV0GjZf7NBzWr8RIFR/w
         Y1drCHrUekl8mq6WMgCRjXY2xUjuEFcGik2c8kHyPdLle3txcTL7EUI/lF66OlKAWWFE
         JHqw7jq7aV+h6gYRZ1K7T89ZVzL9uxQ/oqtMlnwQqmTxEMFywj6GWCadP0LG31O6hMzS
         DUM/5TjFF3SGjv1wAAyrQJNRvUu3XjAUpGQ4OSdd1icWExApGusoEL5SMFfwml+8e7Hy
         pekw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9JsyxGiQb8tL03x/g1SWCFf7YzjaCltN0Rk2ezTQyCs=;
        fh=4LThE0ueSk22cAwM/plHqHOtAwogKmCgVaBceCAWlcc=;
        b=L4u4DHY/tsj7MabSnic61f7Gh5NvvLNZNEld91FXnFKzgJtPKJLrP1rys4OWSpBulS
         SFIz2TxH7JAf4mGCF8NfyVCQiJa2oO8ReLoFN1HdZrhe+uwQ7r9udq6wbVcsEGgabce9
         JKRhavhQirKfi1aORIN4TzOwcSxxqjHcPscT1OIqvw8C0sJGgq4xiC3dJ3LJW5OVmiVi
         MxEQdsWdjIjx88vo+YG8OQbFs9vhUgUSDbxOCJ6eZdyXvbaW4yTCUtubAAh5tgeZA+kC
         UbVFDMfPdZGtCDBawms7bXyPqIQJ3U0TBJYrPiCyQfwWu5cUSVwmRa2nCUd1RY/fM9mb
         g6fg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797451289; x=1798056089; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9JsyxGiQb8tL03x/g1SWCFf7YzjaCltN0Rk2ezTQyCs=;
        b=S8mwraxZjScF5L+ZsVijudhWWmwhdZFfY1EhZLiRFlMve2YBz/EqPHJA8VYgPkl4Fe
         n65DcwqnQthu6zQ+1MHA0uscXw0UsFP9NHHd47PSijuv3OHfJRZ1NafFqb1XkXMOeBwq
         98T0v/c2Y1KeH3C3xWacm0UhUFT7GeqvtZmdEG2a3+SotJKFavHFUQB+EimM45jie5yx
         /IVtjdR+echb1eno43P4OUHKUCgyUgw1vdQde/iUq22pdqt6a23KV+rzaWclr1XcD5Cp
         qibtsaDIyZM/G0Q4PcdbKsEj2oEWxecyz+9t1r5NCLn9ZbHDleU0W6ck91obXXO4N4q4
         vgRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797451289; x=1798056089;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9JsyxGiQb8tL03x/g1SWCFf7YzjaCltN0Rk2ezTQyCs=;
        b=N/mzLC9WUpSfQ5C793nEA+wfu5W2Dm9WZqC477ANVbbgM75Cn2ZQ8bPxOjsd2RDncd
         DS5o9VmyQOGuZxKcf1S185Yd4WXlDb2w+L1jvsgD6uIQqx+aAKklwcSkGdJMpVvb3KFW
         ySUBQj0ZYimetIUrlY3AXmXbW+eS3yPeVO5j2mASmjyIwza1dAhHOJXKCot9MM5zJZN5
         guABIJ0T232InPfH6l/h1zFVWtSJYsdJQ90Vq2YL2EAO7HnPqOWqcWCf3ajyMe9MpqYq
         VzFngaZO0EVxYVlrnpkRJwXHBZEctwTQWXvdLVQ0yIC4XVRPB3VlYXApcuXtdEy3sFJL
         Cs3w==
X-Forwarded-Encrypted: i=1; AL+hErHb0NUgNH8Ede1akynMvg8HH4/R/J/N55iNanNWTFIAdYrfaVWLSEJ42RrcUaHURgYOFz2F3llJHLG5ND0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSHLjScqNbmIorv44cZoqjKzfDz0kxBtZITOiO9e7b8SOzA1+M
	NukaT2W0ostRjMr2YZSASX1AgaRRmfla29A7iXrW/wEymQpwk1T5eaGjMhEakaLnXLoxZqkaatz
	o9+a/wDoBKEF2E6mDq5XtxEvZr9s92W5/MnruGrc=
X-Gm-Gg: AZFdTZfyy51unw+imrYH98kCSWunhRwYOmgK1Mvde41Bo2FwpVRxdh8u7GQuJul83m8
	GBaL5Hy018zVRufCoOG864C6oguwOtzGKZX9uSlvNjH/VyWmSFj8C9qtZliHDDemmQv26zM7SSR
	pgeKG2Hv7Zk21k51BVdaTmiH2H+EzsDeOuOfxOiTg/LOOSfnwJvTdgXzk50lkuA4ZC7K5yxivLG
	A4X+O/K3WI/A0LKbKnJNM/A/6eVNEb2wtu8SMfng6+QlxhAyXj6iZsL5zp1KjwayKu5G21ZSVho
	VLujHDXtU7Dm5Xor4UuVECiy6hEhfWUcCK3YvSX4sSGYx6pKhSxodrtTlMbV7lcN9ZhN+PiUo4T
	JaJAGXp9KI50h0HrupQobJuXYRKpTHp4WtOQirK3yys6oM26XuaebDrjsYekL5S9NYpC7Ua/2Tp
	W5aCHhFWiaIaW88fuYcyn4zTFau/2Avho6cWFml31kdVwvK/9Du5MKoAhP9QDDTWoqJ+AiQkRzi
	zDc8yEkWID3HNpIBEI69UCiI2q3p5Sqp3T52blGcDICd4W+nNp5NjhSAjssZRqhcKflDIuu+EM=
X-Received: by 2002:a05:6000:2510:b0:4ea:2128:dd59 with SMTP id
 ffacd0b85a97d-4ea7a886b5fmr6985570f8f.6.1797451287882; Wed, 16 Dec 2026
 12:01:27 -0800 (PST)
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260806233609.212337-1-seanjc@google.com> <aqLv9GwBNymyHs8q@google.com>
 <c9a6455eb88c24d4271b7a7c86f7a4e90799e40a.camel@infradead.org>
 <auuJjiowddGlysWI@google.com> <852ea35e-5db8-4527-a7c3-4c14b9fbd4da@intel.com>
 <ayLiXZFkDS5UXYvW@seanjc-mac.roam.internal>
In-Reply-To: <ayLiXZFkDS5UXYvW@seanjc-mac.roam.internal>
From: John Stultz <jstultz@google.com>
Date: Wed, 16 Dec 2026 12:01:15 -0800
X-Gm-Features: Aa3M54rkIHlfUMKV0wLwWaVIYOf88X2CP99RDEjAhuRZf58VFItFavR331KPmUc
Message-ID: <CANDhNCpyzQW_EC-ozoDRXnXuuyQLLqJ6CMXrB8aET1GMnwbhSg@mail.gmail.com>
Subject: Re: [PATCH v6 00/51] x86: Try to wrangle PV clocks vs. TSC
To: Sean Christopherson <seanjc@google.com>
Cc: Dave Hansen <dave.hansen@intel.com>, David Woodhouse <dwmw2@infradead.org>, 
	Kiryl Shutsemau <kas@kernel.org>, Rick Edgecombe <rick.p.edgecombe@intel.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, "K. Y. Srinivasan" <kys@microsoft.com>, 
	Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
	Dexuan Cui <decui@microsoft.com>, Long Li <longli@microsoft.com>, 
	Ajay Kaher <ajay.kaher@broadcom.com>, Alexey Makhalov <alexey.makhalov@broadcom.com>, 
	Jan Kiszka <jan.kiszka@siemens.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>, Juergen Gross <jgross@suse.com>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Vitaly Kuznetsov <vkuznets@redhat.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	Boris Ostrovsky <boris.ostrovsky@oracle.com>, Stephen Boyd <sboyd@kernel.org>, 
	Miroslav Lichvar <mlichvar@redhat.com>, x86@kernel.org, linux-coco@lists.linux.dev, 
	kvm@vger.kernel.org, linux-hyperv@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org, 
	xen-devel@lists.xenproject.org, Michael Kelley <mhklinux@outlook.com>, 
	Tom Lendacky <thomas.lendacky@amd.com>, Nikunj A Dadhania <nikunj@amd.com>, 
	Thomas Gleixner <tglx@linutronix.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 11:11=E2=80=AFAM Sean Christopherson <seanjc@google=
.com> wrote:
> On Wed, Dec 16, 2026, Dave Hansen wrote:
> > On 11/4/26 11:37, Sean Christopherson wrote:
> > > Note, this also provides meaningful hardening for SNP and TDX.  /me s=
tares intently
> > > in the direction of Dave and Boris.
> >
> > We've got to find a way to do this that doesn't involve applying 51
> > patches to tip in one go. Keep me honest here, but I _suspect_ you've
> > never pulled 51 of someone else's patches into your tree at once,
> > either. I'm a bit surprised you'd expect tip to do that.
>
> I don't care if it takes multiple rounds, but I've been working on this f=
or nearly
> two years, and have heard little more than crickets.  And I put a *lot* o=
f effort
> into ordering the patches such that the more urgent stuff is earlier in t=
he series
> and can be grabbed in stages.
>
> > That said, there does appear to be some good material here, including
> > some no-brainers, like 02/51 and 05/51.
> >
> > I'm not sure why it takes ~51 patches to get TDX/SEV guests to ignore a
> > potentially bogus host PV clock. Timekeeping also isn't my strong suit.
>
> There are multiple affected clocks in the kernel: sched_clock, wall time,=
 and
> the clocksources used for core timekeeping.
>
> Each of those clocks has interactions with PV behavior, multiplied by eac=
h supported
> hypervisor having different capabilities, behaviors, and bugs.
>
> The crux of the problem is that no one has actively maintained the result=
ing mess
> for the 10+ years that we've been piling PV hacks on top, probably precis=
ely because
> trying to properly fix anything requires touching three different types o=
f clocks,
> gory TSC quirks, and code for half a dozen hypervisors.
>
> E.g. the whole thing that kicked off my interest in this was a hack to fo=
rce the
> kernel to use SNP's secure TSC for sched_clock[*].  We've collectively be=
en piling
> on those types of hacks for *years*, all over the place.  So yeah, disent=
angling
> that in a way that is remotely reviewable and doesn't break existing setu=
ps for
> one hypervisor or another takes a ton of patches.
>
> [*] https://lore.kernel.org/all/20250106124633.1418972-13-nikunj@amd.com
>
> > So, how about this: As long as somebody who knows their stuff in this
> > area, like:
> >
> >       TIMEKEEPING, CLOCKSOURCE CORE, NTP, ALARMTIMER
> >       M:      John Stultz <jstultz@google.com>
> >       M:      Thomas Gleixner <tglx@kernel.org>
> >
> > gives a broad thumbs up on this (not a detailed review), we can start
> > peeling off the cleanups or other independent, reviewed pieces of this.
>
> I think that's going to fail miserably.  This series is bisection-friendl=
y and so
> can be taken in chunks, but in my experience, decomposing this into multi=
ple
> independent series is a fool's errand.

Hey Sean!

So first, my apologies! As someone who's been maintaining an 80+ patch
patch-series and trying to trickle changes in upstream over multiple
years (and somehow the larger series never seems to shrink!), I can
understand how difficult and tedious that can be.

But since I'm already unfortunately overwhelmed with my own work, when
a 0/50 coverletter shows up, it instantly overflows my review ability.
I can't even pretend to put it on a todo queue. :(
(And that's before I glaze over at SNP and TDX, which I have no
familiarity with - can we maybe point to the LPC discussions - I see
there have been some - on this to help ramp folks up)

Now, I'll admit to my capacity running too thin to properly justify
having my name there in the maintainers list these days (Thomas has
really been carrying all the weight for a long while, and I'd be eager
to promote others, maybe DavidW to help).

But for reviewers' sake, I'd recommend trying to go with much smaller
patch sets (a quick patch or two can often be a really nice break from
whatever of my own troubles I'm currently stumped on).

thanks
-john
