Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004607;
	b=TMR3j9laMP5V/37UBft8uS9+Jw3NmOmw4FHrXnbyscZwkp+y3QJH6stMzGfm8OIAy2xd
	 3AYm5z4uzQScLZyo9xkm93fhG1b51qKPl3FKMxdsZ+/ZusHj0p/g/d5QzKSXa9+Qmew7S
	 jrFBe+VyR+Tnz2smD1wvYpAtniCpNKaDPVfDS4GrHGRkF2ICPAFIaaUF2BF1mAGS1wyjF
	 a0YUaM367KXvTD/Hj7lJPoEBZDSNEIfS6j/dc8pG707FKOdagff7JQUoFbH7lH8Jq+q6S
	 PaY40knAovo79xpnO5AxeNrcH0TJNTqt6Oudmst5xv1mcd6Z2MuwmagtZzXKT88Gu9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004607;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=WLRm47X4tXzEYU9g2LlMXC/1if/4u/ydUO26kzLUQrM=;
	b=HVG6TXbJ9x03cRAKt5xQzGlcMTwt2Zg5KZV/W855C3WKZr+6PdH/iXkkxFFlsqrLv/DQ
	 e4R7LP1sxy7V1jlQ1jZYVKfif/h7kV0SHbv3PdPb/Grb+FWTkW0iiDJMf7hu+fhoJOfz2
	 WTa/NrffHEC+rJIaAI3sBCeu7xogkRmxiuV0FYiJwF8NrDSpnXJnGeJrpK4FnahDO/gP7
	 KTWT4dt8tomb4oprMLvqxl/AvilW6pa3SkUbFxajFnDtCRJGMDzfzdArGDe5qE1DHGbE9
	 VUTi/5/t4wZzHisx4l9+Qh1Swekjbtw6v/Qo5MdKdQ9YnqFl4zfF8ftQWAVe40juwuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=JSWscxIl;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6BE15606A31A;
	Wed, 23 Dec 2026 05:43:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BE15606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=JSWscxIl
Received: by linux.microsoft.com (Postfix, from userid 1173)
	id 50CBF20B7169; Tue, 22 Dec 2026 21:43:26 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 50CBF20B7169
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1798004606;
	bh=WLRm47X4tXzEYU9g2LlMXC/1if/4u/ydUO26kzLUQrM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=JSWscxIlHTwS51fElNzB7ZDOi2912K8epv8w9da8uEoA6SxfXb+eqhvFBMO5OwKtK
	 UVFgVLuicn3cCfLmIv8d8WsUMjmIFNP5Z1Xlcv+gtZwsldzENAj0NuUSi043tv5eb1
	 8lTOgf7rBdpa0hkKz79VLO8BNbcdQKlhMHUE6dbQ=
Date: Tue, 22 Dec 2026 21:43:26 -0800
From: Erni Sri Satya Vennela <ernis@linux.microsoft.com>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: linux-hyperv@vger.kernel.org, netdev@vger.kernel.org,
	haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com,
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
	kuba@kernel.org, pabeni@redhat.com, juvazq@linux.microsoft.com,
	linmq006@gmail.com, gregkh@linuxfoundation.org, kys@microsoft.com,
	stephen@networkplumber.org, mikelley@microsoft.com,
	shradhagupta@linux.microsoft.com, parri.andrea@gmail.com
Subject: Re: [PATCH v2 6/9] net: hv_netvsc: give up sub channel setup when no
 sub channel opened
Message-ID: <aytffoqgzXrLU6jK@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
References: <20261222125904.95118-1-ernis@linux.microsoft.com>
 <20261222125904.95118-7-ernis@linux.microsoft.com>
 <20261222202639.2283650-1-julius@bairaktaris.de>
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261222202639.2283650-1-julius@bairaktaris.de>

On Tue, Dec 22, 2026 at 09:26:39PM +0100, Julius Bairaktaris wrote:
> On Tue, 22 Dec 2026 04:58:57 -0800, Erni Sri Satya Vennela wrote:
> > Count successful OPENs separately and return -ENODEV before programming
> > RSS if the host granted subchannels but none opened.
> 
> When some sub channels open and others fail, rndis_set_subchannel()
> still returns 0 with num_chn counting the failed ones, whose NAPI
> netvsc_sc_open() has disabled. The next MTU, channel or ring change,
> suspend or link down then hangs in netvsc_wait_until_empty() with RTNL
> held: napi_disable() leaves NAPI_STATE_SCHED set, and napi_synchronize()
> waits for it to clear. WSL 2 users hit this, the trace is in
> https://lore.kernel.org/all/20261219201701.1672758-4-julius@bairaktaris.de/
> 
> With napi_enabled from your 5/9, netvsc_wait_until_empty() can skip those
> channels:
> 
> 	-	if (!chn)
> 	+	if (!chn || !nvdev->chan_table[i].napi_enabled)
> 			continue;
> 
> That also covers a link down between probe and subchan_work, when the
> sub channel NAPIs are added but not enabled yet.
> 
> Julius

Thankyou for the review, Julius.

I’ll update v3 to skip channels with disabled NAPI 
in netvsc_wait_until_empty().

Vennela
