Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457271;
	b=zTgZMXJrVUfIKmJxFxceKuRhrKeMqKd/t9q32RrTUuHujT5gJpKt4YHlH13wCJxpfRSw
	 4J+Bm1e2Ik1RgoxpZ29MGNAh1z3V+B+0M2Bmtci2iAZw6dsU8sPZyY/ryzEJMD9jqV5CV
	 fnYhEi/G7nvfNg/Ifxkacd9ktdm4hT4sOw2BfoHMW4GMxj2Rbn+LPSvZEXpWXyDnz6kBi
	 1x0c9ToHkbpNLMlIRN1orGCZ0hpP4ZpG4PNN1x2cyrXz1XJOWHANNc/81ITPB9PGiJuCD
	 CKEnO99AyplkfnVSJEhO7uQJHc2wMDhKaC402Bgok00nSZs7qo70WWtXAo6LSRRc2JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457271;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=jrr8rr0861ZDARu8AB6t1DOzWuT99hz3879ae4DnXPQ=;
	b=3zrsQZGxUmQPoBjl5Nflv8AC3Z0jjBI0Iu88t1dMr/KJx+5BN2qfrkqiA15KzGsdVO/P
	 xLjt4laplOfOzr6Bd/Kmo0Ddove79x3A8vfdU5hLni5U6JYQRxViRLp9z5aB14O6jz5QZ
	 sBtoKE0hjEYVuVz4gOscobNqriFfYVi6JOXMO8vh1Gscqah5uNlHVjy6TqnVaIUbtL9uo
	 0IST2t++a1HNS/SbREDK9prZ6Kmy8HJR9N6XZBMqWUM7jWxo2sMvmM1jzXAPSFo4QHjSo
	 pzHn9KMi66BKEtn9uOE2zdIT1bnsbecIrVOKNXgqugizILiMn44VDVuQ/UbSB3fkmkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=adpkUIlm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13572606A689;
	Wed, 16 Dec 2026 21:41:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=adpkUIlm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 260AF1F00936;
	Wed, 16 Dec 2026 21:41:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797457270;
	bh=jrr8rr0861ZDARu8AB6t1DOzWuT99hz3879ae4DnXPQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=adpkUIlmHxb/EzxY9KrfstX05BLIzp+Ro5G174kKwGUjOFpHvIMK1sJgGgURZmje2
	 O4J9+kE9DVSphBpbFFbyWCsL83dpqItId1lcUj75+20Q+o+ZXOUbgjCqVxbp1TMr/6
	 sRPW+eJ/gbmQVQAFEygeycDMoczXPjgvvwvSrWqpVEnT6kWOFNcnqI40Fi7TNUwZSz
	 bRLyuGfqej7S+4PeYKH42vWDrRPOI6l8qoEfDhLEQ9FQEQUF0/fpJUclIf27EKlhl8
	 26p0O5n9vdaLU3st4OuxmeMa/msrig0H0Xvn8uSu7+ISG99S2sfxcVlrIcS3ULuT9T
	 qysBY0yY6OOEw==
From: Hamza Mahfooz <hamza@kernel.org>
To: Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>, 
 Haiyang Zhang <haiyangz@microsoft.com>, Josef Bacik <josef@bacik.io>
Cc: Alexander Mikhalitsyn <alex@amutable.com>, linux-hyperv@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261215-b4-mshv-vtl-uid-v1-1-ef0046e0f8aa@bacik.io>
References: <20261215-b4-mshv-vtl-uid-v1-1-ef0046e0f8aa@bacik.io>
Subject: Re: [PATCH] mshv_vtl: don't print the raw value of a kuid_t
Message-Id: <179745727006.1726940.5779298017006674797.b4-ty@b4>
Date: Wed, 16 Dec 2026 16:41:10 -0500
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Wed, 16 Dec 2026 15:18:37 -0500, Josef Bacik wrote:
> mshv_vtl_low_open() prints the raw value of a kuid_t, which only happens
> to be the uid in the initial user namespace.
> 
> Use from_kuid() instead.  No functional change.

Applied to hyperv/linux.git (hyperv-next), thanks!

[1/1] mshv_vtl: don't print the raw value of a kuid_t
      https://git.kernel.org/hyperv/linux/c/155cc39c019b

Best regards,
-- 
Hamza Mahfooz <hamza@kernel.org>

