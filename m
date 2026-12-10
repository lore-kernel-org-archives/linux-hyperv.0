Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.65.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910113;
	b=AJ1KRPwugp0mUPnMzJDujfC0mvXjWjO3STsRjOuqxry+Lp/XecvTsjqsn3HmWz0Wmfzw
	 Qx0w6y2ZV0V0j7IE9Bc7Z+sTK7+BX9QwB6DkYtT2zmTWClPKSNiNZion/JNHrrTJiohyx
	 lHxyInS29uR9AnQXULEN5Pz3Duooz2n1zJbAiHDJand9Ey94gdyhT9wl6GsdJKy4dRgxM
	 uFNzlTqhbskBSF++RKJxQ5v+nB6KhHtj2otLqNUONlJGwzRuw+eiwpLotYgkfCzP7FrJD
	 qdWNJPjo34wG/949v3Cv8gqn+cImy7X7vbuG3rhpmtC6xOpVRnVqznkIUrvYl+8BSSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910113;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Flowmailer-Platform:Feedback-ID;
	bh=Ds6Un9F5xAM/q2v+P41vbiOUhK6oHPYaIfeb+yz1/iw=;
	b=1o2oHMDmrv1YRGWzto/JN8lBLSEkTUIrzVPL7M46vXuFzLAHkj8BWhIY8rTNcQsA/9R8
	 a0j6SrbI7kRD/pNlmMHLeEqU/ePRt/HAX40NiLHl/NkUmnpqZ/cz7+skITsWkc6QHkIER
	 JCVBbmpTJQ/8Ql4/xlmx95ASjIf5p6i+ORiJRsIIlzEKaFPZuIDpd/L+ypyX1gPuuQCJ6
	 ni1epN1D+Kvyj9LPbeMdIPpikhcRGlCTifR9y7U2HRMUausJtm+F830mgrIWavEUGUyju
	 S+nn1tmK+PFnm0uU3WzIB9LJ8b/9b21ns0u0t66szfiW9gH3KcFystE3tubnE3p1qcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=florian.bezdeka@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=ROPJ745h;
	arc=none smtp.remote-ip=185.136.65.225
Received: from mta-65-225.siemens.flowmailer.net (mta-65-225.siemens.flowmailer.net [185.136.65.225])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B95B2606A33E
	for <linux-hyperv@vger.kernel.org>; Thu, 10 Dec 2026 13:41:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B95B2606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=florian.bezdeka@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=ROPJ745h
Received: by mta-65-225.siemens.flowmailer.net with ESMTPSA id 20261210134142d95bfed9ea00020742
        for <linux-hyperv@vger.kernel.org>;
        Thu, 10 Dec 2026 14:41:42 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=florian.bezdeka@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=Ds6Un9F5xAM/q2v+P41vbiOUhK6oHPYaIfeb+yz1/iw=;
 b=ROPJ745hc+Zo8nhlxC05m1ohxr7oLK7M7wOi4OvZtPSx/UDf8r3LbIoYZEI+sSszD+C5jN
 sBdIa/ai4jqV2OqsSdI9+32m8K3R+mbza7rRpq8ptHycoavwAoS6XwbFRYG7BW5Tja3bDK6S
 DHmoR9NR+v/4nd/kCvxWMIlBwJkp1VaG4shipFH0NnHsXy9DUCQhRQ/M2tF5umXq6Q6oncsK
 pYXQtLOQlUwKo4U/Fyswq3sDVCDTmNlcDUolo/dNphgsdAcUGz6bPLyuwuTlrQ5v7W4TKVVo
 VmTw6Se5BZ9uc+H5YCs7Bp6Rn8cm5OS3SuVmQZFDM/G0k+U39nmbSbag==;
Message-ID: <6335f0ae6c267abd28a5446f6a3b2d482206b496.camel@siemens.com>
Subject: Re: [RFC PATCH 00/10] genirq/cpuset: Evict unmanaged IRQs from
 runtime-isolated CPUs
From: Florian Bezdeka <florian.bezdeka@siemens.com>
To: Kris Pan <kris.pan@intel.com>, tglx@kernel.org, maz@kernel.org,
 'Sebastian Andrzej Siewior' <bigeasy@linutronix.de>, John Ogness
 <john.ogness@linutronix.de>
Cc: mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com,
 hpa@zytor.com, 	x86@kernel.org, peterz@infradead.org, frederic@kernel.org,
 juri.lelli@redhat.com, 	vincent.guittot@linaro.org, longman@redhat.com,
 tj@kernel.org, corbet@lwn.net, 	linux-doc@vger.kernel.org,
 davem@davemloft.net, edumazet@kernel.org, 	kuba@kernel.org,
 pabeni@redhat.com, netdev@vger.kernel.org, joro@8bytes.org, 
	will@kernel.org, robin.murphy@arm.com, dwmw2@infradead.org, 
	baolu.lu@linux.intel.com, vasant.hegde@amd.com,
 suravee.suthikulpanit@amd.com, 	iommu@lists.linux.dev,
 haiyangz@microsoft.com, wei.liu@kernel.org, 	decui@microsoft.com,
 linux-hyperv@vger.kernel.org, bhelgaas@google.com, 	lpieralisi@kernel.org,
 linux-pci@vger.kernel.org, steve.wahl@hpe.com, 	bigeasy@linutronix.de,
 clrkwllms@kernel.org, linux-rt-devel@lists.linux.dev, 	radu@rendec.net,
 linux-kernel@vger.kernel.org, Jan Kiszka <jan.kiszka@siemens.com>
Date: Thu, 10 Dec 2026 14:41:40 +0100
In-Reply-To: <20261130033709.2704805-1-kris.pan@intel.com>
References: <20261130033709.2704805-1-kris.pan@intel.com>
Content-Type: text/plain; charset="UTF-8"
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
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-68982:519-21489:flowmailer

Hi John, Sebastian, Kris,

On Mon, 2026-11-30 at 11:36 +0800, Kris Pan wrote:
> cpuset.cpus.partition=3Disolated removes CPUs from scheduler load
> balancing and HK_TYPE_DOMAIN housekeeping at runtime, but genirq does
> not consume that state.=C2=A0 Drivers requesting IRQs after container
> start, reopening an interface, or resetting hardware can still route
> unmanaged interrupts onto isolated CPUs.
>=20
>=20

as it seems to me, this topic needs some alignment. Some discussions at
LPC about IRQ isolation are mentioned below, but I'm not sure if that
refers to my session and the discussions we had. Maybe there was another
session that went into the same topic?

The RT project took care that this topic made it to the "2027 RTL
Maintenance and Improvement Ranking Survey", where it was ranked quite
prominently.

Link to the series where I tried to showcase my problem - using the
stmmac driver as example:
https://lore.kernel.org/all/20260819-flo-net-7-2-make-stmmac-default-affini=
ty-aware-v1-0-3f79a99cadaf@siemens.com/

[snip]

>=20
> =C2=A0 - Trigger policy vs. genirq mechanism (LPC 2026 cgroup IRQ isolati=
on
> =C2=A0=C2=A0=C2=A0 discussions): this RFC wires the filter directly to ru=
ntime
> =C2=A0=C2=A0=C2=A0 HK_TYPE_DOMAIN changes (DOMAIN_BOOT - DOMAIN) so exist=
ing
> =C2=A0=C2=A0=C2=A0 cpuset.cpus.partition=3Disolated users get unmanaged I=
RQ eviction out
> =C2=A0=C2=A0=C2=A0 of the box.=C2=A0 We are aware of the discussions arou=
nd exposing a
> =C2=A0=C2=A0=C2=A0 dedicated cgroup knob or a separate housekeeping type =
for IRQ
> =C2=A0=C2=A0=C2=A0 isolation, and of the subsystem-specific queue managem=
ent for
> =C2=A0=C2=A0=C2=A0 networking.=C2=A0 The genirq filtering and x86 vector =
mechanics in
> =C2=A0=C2=A0=C2=A0 patches 1 and 4-8 are intentionally decoupled from how=
 the isolated
> =C2=A0=C2=A0=C2=A0 mask is configured, and can be switched to a dedicated=
 housekeeping
> =C2=A0=C2=A0=C2=A0 mask or cgroup toggle with a contained change to
> =C2=A0=C2=A0=C2=A0 housekeeping_runtime_isolated().
>=20

If have not looked into the details of this series. But thanks for
posting the RFC, that should help to get all interested entities
together.

Let me briefly summarize my findings again, so that Kris does not need
to go through all the links:

- The /proc/irq/<nr>/smp_affinity[_list] interface is populated *after*
  request_irq(). That might be too late, especially when drivers set
  affinity hints (see below).

  I have a RFC patch pending for that, hopefully able to send it=C2=A0
  out soon.

- The IRQ core is somehow decoupled from the dynamic cgroups CPU
  isolation features. APIs like irq_set_affinity_hint() allow the driver
  to select any CPUs. isolation "state" ignored / bypassed.

  Example: stmmac, but way more drivers do that.

  We definitely have to eliminate those driver self-made balancing
  implementations. How? TBD.

- For devices that are part of the IO path of RT applications, the user
  defined affinities have to be taken into account. All other device=C2=A0
  IRQs might be spread over the "housekeeping" mask. But: The IRQ core
  can not distinguish (at the moment) between RT related and non-RT
  devices.

  There is no "connection" between devices, the drivers using the IRQ
  core and the cpusets.


Best regards,
Florian=20
