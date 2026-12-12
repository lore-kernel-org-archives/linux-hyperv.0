Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797080566;
	b=vPD9qsCP7xvjt0Gm5ZTQO/KvbDqfvWsVAuT7WNioUHIb7mLS29zqsXPyTO5CKGVqcDSd
	 iMhipEoLChHkhnc0kv8YhEynoWelljl2t3EtZ7VaZndjfzcR2bbTRCnuRW626DJ+911wX
	 IaAnxgDWIdvw8+uOkVNaQBjJqmtD5sNIZNR9Zr4mWHUocvYZNCwkYL3gxivqf3t5yXIEt
	 DK3pd7o8NB8gzpTojywrqBuM/FsSfv2DxipVmZrJVPB3MhjvbrNeGX28RCPq5AQyRpauE
	 J9jjWG4biU2NdLElpY7tYxwv3z9Aun2DiCq6muY0pcotjSNPiO9EJm7xtNL9tqyy1cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797080566;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5fhUxsibI7mcVupYhWlK98/J50vfAlhuLs9Q9U1Nzq8=;
	b=I/bnQ1+p/BA1QQeX8R9867od5xLb33QHvYAFeLaBb/QNTMPrf8DWjMm+xCKEu2MzW/pJ
	 Hf1fqHH9qYQv6oQngzCqwCvoKJ38PgVu8CvZ4SeGCl91xJ7fVLcATPs8Y/QSyK3Kjq+Tj
	 zTbUxIHATI0Rig6tF0fPYVzhU5GiBthe2OYls7l8O4p375JTB10hfvnJOe1wBxaqlEQCv
	 SUZQ1cindQd/Eqnn8ZG4kU/kpfPpPmw3kFckbn3iAa2Bs+gGzu76GEzuMj6Owo7AATAII
	 J7nbfyc4iEWlmoY5l6/v27Ggk1Yqz9MvqsLnGGmW3m2UArhj1arnzpOnmdJyT0zhi8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fP8PK0ZM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C0F3606A325;
	Sat, 12 Dec 2026 13:02:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fP8PK0ZM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 321481F01562;
	Sat, 12 Dec 2026 13:02:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797080566;
	bh=5fhUxsibI7mcVupYhWlK98/J50vfAlhuLs9Q9U1Nzq8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fP8PK0ZMSJFvL1TCTw/R8D4F1kP//D7CftvKPG8u819XppUK2D9rYdigB1seZwFnA
	 NQzmOafqNH6vzSsjmm/FGH97WgTjAjR9nUR1OASgNyUsywpksGIjJ/1yDW8EDRKKxO
	 foUaSEXnBSHtpnpcxRJRFvfUErc/ezavibwiXsX1WD2bWBVT7V7gKxqN5fwlbwD0qA
	 2tIVVo0OFU5tvIELA8g1E2vXQZxZ92t7gZebg7p3hteAqkx/3WJZkzrsW0cajI90Qq
	 TLNfC66IuMGgd0vIfz+A1puOYKOzP5x7GQuLPkaMnHFDEUk50M+yfFHw48sDBt5CVe
	 9HlBA+U9TXYqQ==
Message-ID: <sashiko-outbox-265564@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 6/7] cacheinfo: Set up the online hotplug state on
 several CPUs at once
Reply-To: sashiko-reviews@lists.linux.dev
To: "Saurabh Sengar" <ssengar@linux.microsoft.com>
Cc: linux-pci@vger.kernel.org, linux-hyperv@vger.kernel.org
In-Reply-To: <20261212124607.1623011-15-ssengar@linux.microsoft.com>
References: <20261212124607.1623011-9-ssengar@linux.microsoft.com>
 <20261212124607.1623011-15-ssengar@linux.microsoft.com>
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
Date: Sat, 12 Dec 2026 13:02:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] cacheinfo: unmarked shared_cpu_map read in
  cache_default_attrs_is_visible()
--

commit 10fccd985ec4b5bcdf25eb63589d3efe798af760
Author: Saurabh Sengar <ssengar@linux.microsoft.com>

cacheinfo: Set up the online hotplug state on several CPUs at once

This commit switches cacheinfo_sysfs_init() to cpuhp_setup_state_parallel()
so that up to four CPUs create their cache sysfs devices concurrently, while
using cacheinfo_lock to serialize cache attribute detection, cleanup, LLC
updates, and private attribute group setup.

> diff --git a/drivers/base/cacheinfo.c b/drivers/base/cacheinfo.c
> index eb8a907f6d50b..6a7b8b2097321 100644
> --- a/drivers/base/cacheinfo.c
> +++ b/drivers/base/cacheinfo.c

[ ... ]

> @@ -1049,21 +1060,25 @@ static void update_per_cpu_data_slice_size(bool c=
pu_online, unsigned int cpu,
> =20
>  static int cacheinfo_cpu_online(unsigned int cpu)
>  {
> -	int rc =3D detect_cache_attributes(cpu);
> +	int rc;
>  	cpumask_t *cpu_map;
> =20
> +	mutex_lock(&cacheinfo_lock);
> +	rc =3D detect_cache_attributes(cpu);
> +	mutex_unlock(&cacheinfo_lock);
>  	if (rc)
>  		return rc;
> +
>  	rc =3D cache_add_dev(cpu);

[Severity: Low]
Can cache_add_dev() race with a sibling CPU updating
this_leaf->shared_cpu_map?

CPU0                                CPU1
cacheinfo_cpu_online(0)
  mutex_lock(&cacheinfo_lock)
  detect_cache_attributes(0)
  mutex_unlock(&cacheinfo_lock)
  cache_add_dev(0)
    ...
    cache_default_attrs_is_visible()
                                    cacheinfo_cpu_online(1)
                                      mutex_lock(&cacheinfo_lock)
                                      detect_cache_attributes(1)
                                        cache_shared_cpu_map_setup(1)
                                          cpumask_set_cpu(1,
                                            &cpu0_leaf->shared_cpu_map)
      cpumask_empty(mask)  <-- data race

cache_default_attrs_is_visible() calls cpumask_empty() on
this_leaf->shared_cpu_map outside cacheinfo_lock, doing plain bitmap loads
via _find_first_bit().  Concurrently, a sibling holding cacheinfo_lock in
detect_cache_attributes() can mutate the same word with cpumask_set_cpu().

CPU0 already set its own bit before releasing cacheinfo_lock, so
!cpumask_empty(mask) still evaluates to true and the sysfs attributes are
not lost.  The unmarked plain load racing with set_bit() still triggers
KCSAN data-race reports during SMP boot under CONFIG_KCSAN=3Dy.

Wrapping the checks in cache_default_attrs_is_visible() with
data_race(cpumask_empty(mask)) would avoid the data race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212124607.1623=
011-9-ssengar@linux.microsoft.com?part=3D6
