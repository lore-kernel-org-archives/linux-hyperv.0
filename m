Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797087540;
	b=zEhnIrMcV5ltvkTnWCb/DWFZrnClZ6y8+PrWeIQlXtDQrqRhnhPIccm3d7/91HMH/N/d
	 4WHqzBwoUQTYriEN+gK73SHxcnlQY07OOeHCqPmygh8YW11ioK4fTvIdPEjNUvKw9Xi8l
	 NI51JCe6rCh3PeefVuilpOy5My2eKUTHdxOWVx1S/GMqYxHeH3fvhwN/dEZE6BBgovjyT
	 gfLTDPHVtBepNW1FJEMRRbzp7hEf9TWZh2jiEeQJatJBvZpCR8Awl/Pqk/rQGZpMwb86x
	 MdYAPiRn0dpedHXCG96c+yu4laIV4kWGNSKUUn4bw97dal+pIkLWlr9HzTBrY1BZqkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GCC6y1XtcImGZuE+A7+RNiSD54m/tgQ7Tj2xcFV7KHw=;
	b=rP930FyjEcdfibBWqPcigct4SUIsq2ssRnQjdM+jFiMxeMMACI/OnRsvGRaSkVhe2EuM
	 Wom2zwaNshvaIXxpqfweXCZDPN4aP2//QYc3VH2vkrUAibW62vTB3NhdrRG9rXP0f2mHp
	 76Ltrg55pXAwcyjZFEprRTg59h4a5oL9bsRAvtud+DyDMwSQQNH6z2SZU998Y/+jHLL2q
	 Sc9uXmcpAWvuuhBv7RKXHMNpqcZHJExhFH6aQ53SQH03FhQwisRm9Y2LtbagX7YdZX0w7
	 evA1uesvGcHyYox3NaM19zftngRR/AGv1aBxQkzUE8WmLwORnHyaQ/Adf4GgY1SDqbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=fe+YFp5K;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A235606A325
	for <linux-hyperv@vger.kernel.org>; Sat, 12 Dec 2026 14:59:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A235606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=fe+YFp5K
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c55ee895fc8so60187966b.0
        for <linux-hyperv@vger.kernel.org>; Sat, 12 Dec 2026 06:59:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797087539; x=1797692339; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GCC6y1XtcImGZuE+A7+RNiSD54m/tgQ7Tj2xcFV7KHw=;
        b=fe+YFp5KJVozmfX8kBarKBZMPkdCTx4VH5faaLaMAtqEpWIdurR6eh754KZJUxPcnF
         FK7tLuyod1/ZTNPY/Eg0if+JSxT6chFw6HA002EIMofU4bX11iPkiI+CIXGbLJEa93hn
         oX30WK7qLnUE4lrUfyJ89SnsZIXC1nzsn6VgnzOeTMlXczNA65u78+9MaYY1HSAe3mum
         /L9W6PvuhuBmCMXXeL3iV+gLJNiepiIfqRfMHcKAWoabJUT9PpK3JxE7PALB9Ud1HpSw
         1ZfZjN0oEJ5ipq7DtyUAJkuY3/dahqjs3e+ksK1xYLTPB377fz2pIlAjm416K3MEpenc
         0uLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797087539; x=1797692339;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GCC6y1XtcImGZuE+A7+RNiSD54m/tgQ7Tj2xcFV7KHw=;
        b=OMRFip0o+G1vpvagyEPELuKMoMIbFAdFLxbJhBmFcEPouVbIdjtLuRbGNW6+sp3e2N
         Y4iFHJx2Je7hLDPdf39dtkq5RmN9rP3+7PxFm8DuyyeJoUkwFe27MoAI5cDEWXP6spcQ
         5rfSd6XskLUNd68vrqilfP+VPQLBHPEEqr3Rp7gZj4f0yvXsjsWHMV/3i+ysZxJI/6bW
         R3eDHV9mJe/d9PloYRqKdBsxbWG3xW6h+YWXdFk2Azn4+TPNn7D5rilK7wKgRGewfBWQ
         7JUKmAYOmop05/RQ8PHiIXvdp5BemFPiFwfczwKk7F+KmLySwrht4ZXKVJlFQIf3fKRP
         JL6g==
X-Gm-Message-State: AB4q+uGRC2yMTfanxiCM2zCuGR2vCxiPF1RNy96RAPf64u0Cre352aH3
	jL8upgefBmTkwumFirI/w6Vm3YTZvCLWkDG2cJdgxzfrcdphWa7YUd4CARSU3w42Cg==
X-Gm-Gg: AZFdTZc9A6s1VHO5n85Ost/cKkyhEC9142c65kRiSqKCbsl19rMyNj09yfCSCpS27C7
	JMJlWggxFW88t0gE8okADBViyIQNdYc90tK69AInh78vQGert/kXG1towRod0xnK10yIGDmUoC+
	DxOiht+jVwH//Zn+3WajhTq+wc8IyW3U9GsqfyYc9EUmrBJIjyeU6VGKmp/0QBjdvjmtr+5eeRs
	2s6TBuNJwbkkgTV3Kb4n+FXZN01yOwb22E0yn9tH7uyWK+SLNAPkupERDv1Dofq4+ntI/OZ93AQ
	xXnZoOM7C4Gun4d4gzWQ0MzQx1qO3+D9P1Y9ZsJFL245t8cjLZ/S92WDdpRWNqdNd4QYw1A7+SX
	oFbl1iB62JsWp+amQvUGlEfXAcp9YILz1p7ZrdleAioXlCjYdc+n6Kv7DqH83FmFv7Wxgs3loVV
	C3XdSqTX4GeJqrfxIOkFQ4lwlyvFksxkMjXn73O7YX4LHa3XmlGasTMRfIjB6jjs+Gy1EvzVGyO
	+wKOuftVuV2qDGJ9OyyJ6BIutCxMFhFNTPYqWmZ+4bGvkYxPuwnRYb9AxnIStaOOHMGgaktwbr9
	EdTptuHn8+La+W5ri6linNYh4+clrqIPMtJZ654HDypBk05H4BgMdgaIKds9I5c4bE6o+G6eZSb
	8XjyhPIXg92aoUE9X//QKQl8R6r0NOeO4IgzHYStpohUx3ZFPzazve5mQ5Fak/9kuYsosnXbhPI
	72+jjeetMHw1D2b3zgKJDMoKNhhGIRiGofnOGBHg/x+kWXHulP+nvCSOOknMx8SuEVNhvfa9fgg
	4mJDhS3S7e+4QqUOwHie6HvwH1SdIgk9Z2givqvd5SogVcYgaQ1QfzXwcdT9mWcIxi6KK9zxHYx
	W/RsCUMeZsqo9wUGtTO/xlRuxZIENOWCjSNRXI82/g==
X-Received: by 2002:a17:907:7285:b0:c55:a0c8:f8fa with SMTP id a640c23a62f3a-c55f39a641emr68958066b.44.1797087538802;
        Sat, 12 Dec 2026 06:58:58 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513e7a.dip0.t-ipconnect.de. [217.81.62.122])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d06564c1sm201538766b.3.2026.12.12.06.58.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 06:58:58 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: namjain@linux.microsoft.com
Cc: linux-hyperv@vger.kernel.org,
	haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	kys@microsoft.com,
	stephen@networkplumber.org,
	gregkh@linuxfoundation.org,
	juvazq@linux.microsoft.com,
	linmq006@gmail.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] Drivers: hv: vmbus: free a channel once when its sysfs setup fails
Date: Sat, 12 Dec 2026 15:58:56 +0100
Message-ID: <20261212145856.462711-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <f47ff465-f923-4a20-b207-437bcf6740df@linux.microsoft.com>
References: <20261206230514.631151-1-julius@bairaktaris.de> <f47ff465-f923-4a20-b207-437bcf6740df@linux.microsoft.com>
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

On 12/7/2026 2:22 PM, Naman Jain wrote:
> Sashiko's comments looks genuine to me. You may need to fix these in the
> next version.

They were. v2 hands a failed channel to a rescind handler that has
claimed it, for primary and sub channels, and lets the device hold a
reference on its channel instead of clearing hv_dev->channel.

> Meanwhile, please look at this ongoing series as well,
> which has some things common to what you are proposing.

Erni's 1/9 makes the same vmbus_add_channel_kobj() change as v2's patch
2, and 2/9 covers the sub channel half of v2's patch 1. It leaves out
the primary channel, the error paths where the channel's kobject was
never initialized, and the vmbus_device_register() failure, which hits
BUG_ON(!channel->rescind) in hv_process_channel_removal(). The cover
letter says where the two conflict.

v2: https://lore.kernel.org/all/cover.1797087109.git.julius@bairaktaris.de/

Julius
