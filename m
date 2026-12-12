Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797080513;
	b=RxySz7SQ70QtUw1IPJoFmh0o/hisUtpHNBSS3eVQvk48A5wemsKxCVjFcq81hlGU8yqj
	 fLeYxPPh2XgXzVB+VLwBbMV/F50aZxlUVUI928pU/xjoha3ENj7U4URCoUcG+c9QnL24p
	 rAXoo/1cIpCt45X/DhyaP5HRvVHgI12eo4VR6s2zPwPbfuElhLkCbxnqMN2kqk6I4gPIL
	 AAKQMkpC4REgiw9yHj+HG1mzSnsPJA6Mv0D61gVbxC1zUcQbymvSFL2Wn3nuYlYzDkElk
	 QI3SA1hJjrI9/qf3TOVxXjYDPbSbrygTmZ2HBGjE5DncbOHA4JjgogJrIw7WnzaK5ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797080513;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=d9o7/X+4JD2GWsq+xkQTI3bjCbs8x5kqV4xOu/hRYEE=;
	b=YHjlHt1bbsQ+nkRCL+ABj4l150EFWWZMjHMPJVDd0qYeLltITI+H8SQPXS8NieVCGUUv
	 ta5Xx80rOD7dLjbblDRAqN3nyxFTP6UoT2O16hCVumkVaFyzuqccX5xXwmMeGGQc1VPBp
	 5Namb70pkaYJWlpbS7rMpraTk9TClBHrnLzAAKy5GXdT6Cnw5h9IUujUaQtt2UnptYufC
	 9PkIX3PdYUhovr8ym50tHmAmCoPzp0aoAcIiJk8GMaBDrn/47vcubiVRWikkhqgWj0Jr+
	 wb1q3zLr7axunv/18fDgCUtxAlUlQWGkF7eTArDiqJ9gTq7fEsA3n/Hd6rHkhrR6aJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=of++S9BS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C62FB606A31D;
	Sat, 12 Dec 2026 13:01:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=of++S9BS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 838671F00936;
	Sat, 12 Dec 2026 13:01:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797080513;
	bh=d9o7/X+4JD2GWsq+xkQTI3bjCbs8x5kqV4xOu/hRYEE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=of++S9BS6cMn4/eYoaNLLVZwzjbHNYw6KOHKuKK5SS7Mgo/bU0fKsaosWh9x0bU/M
	 IVUXLUghAtBqyXOTRqJtnQTICisZCjJ+gP6nQKqczIkAIQPPJ1DbVPvf+vA4I+gFLO
	 +dWvnZm8pQpuLhY39CRdMjGlqdv4ORxyvezN60B0ZQgxT1j4qC5Xu2QkxKDNLUXsSm
	 Fq7EmD0qe1YfYe3DgOFI8m83V7is8Y8kIWMtSMcpBonjuXiN5k/qTcXCfr71EtIlGq
	 CSKsR3dfWMK4yh+xKR3x9riRz3HbbNZoZOpm7h0jDLlmlnThMzUFj8zQlFKxjvcUT7
	 ou8okvta5N59A==
Message-ID: <sashiko-outbox-265562@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 4/7] topology: Add the cpu_capacity attribute on all
 CPUs at once
Reply-To: sashiko-reviews@lists.linux.dev
To: "Saurabh Sengar" <ssengar@linux.microsoft.com>
Cc: linux-pci@vger.kernel.org, linux-hyperv@vger.kernel.org
In-Reply-To: <20261212124607.1623011-13-ssengar@linux.microsoft.com>
References: <20261212124607.1623011-9-ssengar@linux.microsoft.com>
 <20261212124607.1623011-13-ssengar@linux.microsoft.com>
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
Date: Sat, 12 Dec 2026 13:01:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] topology: register_cpu_capacity_sysctl() uses unbounded
  parallel AP hotplug
--

commit 6ab2881140f6059c9ec021f7632cd1ed9a3aed8d
Author: Saurabh Sengar <ssengar@linux.microsoft.com>

topology: Add the cpu_capacity attribute on all CPUs at once

This commit switches register_cpu_capacity_sysctl() from
cpuhp_setup_state() to cpuhp_setup_state_parallel() with max_active set
to 0 so the cpu_capacity sysfs attribute is added on all online CPUs
concurrently.

> diff --git a/drivers/base/topology.c b/drivers/base/topology.c
> index c890e2a5b4280..9c8ae979ceb79 100644
> --- a/drivers/base/topology.c
> +++ b/drivers/base/topology.c
> @@ -254,8 +254,10 @@ static int cpu_capacity_sysctl_remove(unsigned int c=
pu)
>
>  static int register_cpu_capacity_sysctl(void)
>  {
> -	cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "topology/cpu-capacity",
> -			  cpu_capacity_sysctl_add, cpu_capacity_sysctl_remove);
> +	cpuhp_setup_state_parallel(CPUHP_AP_ONLINE_DYN,
> +				   "topology/cpu-capacity",
> +				   cpu_capacity_sysctl_add,
> +				   cpu_capacity_sysctl_remove, 0);
>
>  	return 0;
>  }

[Severity: Medium]
Can this use CPUHP_BP_PREPARE_DYN with plain cpuhp_setup_state() instead
of waking every online CPU in parallel?

Passing max_active =3D 0 maps to UINT_MAX, waking every online CPU's hotplug
thread at once.  Since cpu_capacity_sysctl_add() only calls
get_cpu_device() and device_create_file(), nearly all of its work is
serialized on global sysfs_root locks (kernfs_idr_lock and kernfs_rwsem).

On large systems or overcommitted VMs, waking every CPU into those global
locks creates unbounded cross-CPU contention and risks vCPU lock-holder
preemption stalls, while still paying for remote hotplug thread wakeups.

Neither cpu_capacity_sysctl_add() nor cpu_capacity_sysctl_remove() needs
to run on the target CPU.  Switching to CPUHP_BP_PREPARE_DYN with
cpuhp_setup_state(), like topology_sysfs_init() does, runs the callback
directly on the calling CPU with no remote wakeups or lock contention.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212124607.1623=
011-9-ssengar@linux.microsoft.com?part=3D4
