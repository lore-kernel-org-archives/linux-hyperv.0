Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.101.248.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031452;
	b=2PlP3uG/7x5D1Z67fx+iIVmDkmxuIkXdw/vwc+Rf8zpqxevsU0erJo7RVTLoY93jo4fm
	 POpVqlbtapOseLzdA07Sez5oktFOyvIr9p6pTBGSiMs8QoFdhvZxh7q52bxVpywqGub9B
	 3Ez811rXHp285GZW0+1z+pGOsutlUIU7m5Hy2BnHVv+iF80DvxCBeqLTMsHYpFHGlWxYw
	 SYvamE4aFLRtAJpqHIdfi7s587l96prNEmSwb7apBP3KWPamhzbzbiMUIKCKNcJUnDDu4
	 5HoqlGCgLG/C8tMzYJkkkhPAz5JC785SF3Jnzq5KRGdkxAB+f6SbAwF3rTO2IFrS/MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031452;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer:
	 X-CM-TRANSID:X-CM-SenderInfo:X-CM-DELIVERINFO:X-Coremail-Antispam;
	bh=yeO+mPIlpTdaP9UBXzl3ryDSzvATPanKjwLYBfp2oOA=;
	b=Ssj1j79/gZwIeMdmTq9Lrw3MYbtRxcfJJGohoyLnh/a9A1qc2+F4zaeSwu8tQOxnooqz
	 Z8P/0IbTrCp2bGdXFxubEcwv35FZJQRkq3JeoBIpGfyrbZB6JALZdQgDOflrc6KPSPf0j
	 ShdOIzgs84bSqTJY1D0rPpRH3mmDKZOrYVUbX98pbvlATn9vBct3rhQV0JjckyF2/Eb6I
	 euoxIDV62FyI/XcpBwY4bMxiynrV12g3JtKihPTePqxFD9T40fzdHw2CpjBPXFQGMz1D2
	 +PAwrMCK8bQ6HOK8ijyvePkPv1fD/WRhRC70tAwDQBC/JbC5WRDT/TLcsu6irIkdn9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=zju.edu.cn;
	spf=pass smtp.mailfrom=zju.edu.cn;
	dkim=pass header.d=zju.edu.cn header.i=@zju.edu.cn header.a=rsa-sha256 header.s=gw2610 header.b=ab9TGxYZ;
	dkim=pass header.d=zju.edu.cn header.i=@zju.edu.cn header.a=rsa-sha256 header.s=cm2610 header.b=ae+4XVjT;
	arc=none smtp.remote-ip=46.101.248.176
Received: from zg8tndyumtaxlji0oc4xnzya.icoremail.net (zg8tndyumtaxlji0oc4xnzya.icoremail.net [46.101.248.176])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8FCF5606A31F;
	Wed, 23 Dec 2026 13:10:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FCF5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=zju.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zju.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=zju.edu.cn header.i=@zju.edu.cn header.a=rsa-sha256 header.s=gw2610 header.b=ab9TGxYZ;
	dkim=pass (2048-bit key, unprotected) header.d=zju.edu.cn header.i=@zju.edu.cn header.a=rsa-sha256 header.s=cm2610 header.b=ae+4XVjT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=zju.edu.cn; s=gw2610; h=Received:DKIM-Signature:Received:
	Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	Content-Transfer-Encoding:Message-Id:References:To; bh=yeO+mPIlp
	TdaP9UBXzl3ryDSzvATPanKjwLYBfp2oOA=; b=ab9TGxYZ8Ge9OSnalMFL1pJlg
	b/LfHJ3fChWE6abBNbYtZKeCM2aFGGEvGvpQ9lG3L3Z7NDL8XOyIPwgu8WOfNkzW
	Q+c+TsD3UtsSbfIJR+TnLaNql1fqkTvXcFbCP1rlzeSqILKzlYvMxQx/H5VbopI3
	gCwomQuouh9o+n0Ez8=
Received: from zju.edu.cn (unknown [10.190.168.70])
	by mtasvr (Coremail) with SMTP id _____wDXsH1MyCtre0CHAg--.2014S3;
	Wed, 23 Dec 2026 21:10:37 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=zju.edu.cn; s=cm2610; h=Subject:From:Date:Message-Id:To; bh=ye
	O+mPIlpTdaP9UBXzl3ryDSzvATPanKjwLYBfp2oOA=; b=ae+4XVjTRewaCscmcL
	ZucqpAUK8LR0NA74/OHqrD2s6OfChBAgo1aG2Xnx8vthUyzxNBpsaBaNAyt+05MI
	5vkUb/i4pGt6i7zq2Y+WqJYJYi++gJ3dHVbSqy4Y92kZ/S7UDqi3QfAq0KCcVL6E
	x4x9BF2RtYQVI1FtqP38xCNoenQv20oqU3d9DQMcWeLqbHPlta50exfPkDq27VxF
	5qTTMq6dfMHh/hhTGjW2ctsRPTYnK7GenTlU4t4mfOcKkrhQ/SwMiBf4BNNNhgel
	LoFjwcVaOTi/+k1/jdSO6uegWBpFaKX3cp53LwU9gn6O8USgbdYcxRWC4kYlNdHR
	9s5A==
Received: from smtpclient.apple (unknown [10.190.168.70])
	by mail-app1 (Coremail) with UTF8SMTPA id yy_KCgBXaYZLyCtrXISwAQ--.36678S2;
	Wed, 23 Dec 2026 21:10:35 +0800 (CST)
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3774.600.62\))
Subject: Re: [PATCH net v5] net: mana: fix reset work race with device removal
From: Fan Wu <fanwu01@zju.edu.cn>
In-Reply-To: <ayoKRTQfejKzRunB@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
Date: Wed, 23 Dec 2026 21:10:24 +0800
Cc: netdev@vger.kernel.org,
 kys@microsoft.com,
 haiyangz@microsoft.com,
 wei.liu@kernel.org,
 decui@microsoft.com,
 longli@microsoft.com,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@google.com>,
 Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>,
 linux-hyperv@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 Song Li <songl@zju.edu.cn>
Content-Transfer-Encoding: quoted-printable
Message-Id: <59D8E53E-70B3-4C7A-BD8F-45CB09154CC2@zju.edu.cn>
References: <20260927105243.592348-1-fanwu01@zju.edu.cn>
 <ayoKRTQfejKzRunB@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
To: Erni Sri Satya Vennela <ernis@linux.microsoft.com>
X-Mailer: Apple Mail (2.3774.600.62)
X-CM-TRANSID:yy_KCgBXaYZLyCtrXISwAQ--.36678S2
X-CM-SenderInfo: qrstjiaswqq6lmxovvfxof0/
X-CM-DELIVERINFO: =?B?oFJrLQXKKxbFmtjJiESix3B1w3vZ3A9ovKVTomAyoQazvoRs/NHSP8GI2EvgeEEW7R
	sfnRrXgS1QiyEChzQk8Vd3wxV6FFe85bLSeEsXp9K1kGmazosFw+qhaAiBMJS4qzku2NLV
	Cv6fEt1XDRnUDbhEkUTN5RPxYw6l01w8CbPzC/8w
X-Coremail-Antispam: 1Uk129KBj9xXoWrKw1DJF43WryUWr1DJFyruFX_yoWxAFb_u3
	90yr4Duwn8Ca1Svw4fGF48JrsF93yIq3s3Gw1kGr9Fkr93tFnrXFsayr93ZFyfG39FgryD
	AFsIvry29w1YvosvyTuYvTs0mTUanT9S1TB71UUUUUUqnTZGkaVYY2UrUUUUj1kv1TuYvT
	s0mT0YCTnIWjqI5I8CrVACY4xI64kE6c02F40Ex7xfYxn0WfASr-VFAUDa7-sFnT9fnUUI
	cSsGvfJTRUUUbDxYFVCjjxCrM7AC8VAFwI0_Gr0_Xr1l1xkIjI8I6I8E6xAIw20EY4v20x
	vaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVCFI7AF0xCrM28CjxkF64kEwVA0rcxS
	w2x7M28EF7xvwVC0I7IYx2IY67AKxVWDJVCq3wA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxV
	W8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv6xkF7I0E14v2
	6rxl6s0DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6x
	kI12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v2
	6r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2
	Ij64vIr41lF7xvr2IYc2Ij64vIr40E4x8a64kEw24lFIxGxcIEc7CjxVA2Y2ka0xkIwI1l
	42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJV
	WUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAK
	I48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F
	4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY
	6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxU7gAwDUUUU

Hi Vennela,

Thanks for the trace -- it is the first field confirmation of this race.

On Mon, Dec 21, 2026 at 09:27:33PM -0800, Erni Sri Satya Vennela wrote:
=E2=96=8E Do you plan to send a v6?

Yes. The v5 review showed the in-flight tracking was covering two =
different lifetimes, so v6 is a rework of the work lifetime rather than =
an incremental fix. I have verified the race is unchanged in current net =
main after the PCI transport split (the code now lives in gdma_pci.c), =
and v6 will be based on that layout.

If you are able to rerun your repro against a candidate v6, that would =
be very valuable -- I have no MANA Direct test rig on Hyper-V here.

Thanks,
Fan Wu

