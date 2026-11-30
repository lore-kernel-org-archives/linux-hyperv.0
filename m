Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058191;
	b=h1aeQo2/5a11F1MWdqZCrfSgzaP6f8CnvntaDA6J9cUpiQneMeD9QQCb8RN66o3hXoRt
	 mDmWFBRdokCeYETcoJ3L/1zYFqd27iC8tsE/uj5sCGV0s8pYhP72T5ouFszO7GMsi0tWm
	 cEZ3n0jseAhzhSOpO+gNuOGI9M0tJupL4IwSw75dU1jgKUdyCocjkf3/nnzm/0RUDtYlp
	 JhCSaldm435oFcTlDwuyogLNX+fy4ts4W4n0jA1J4UlBUJ/JxQHmdUziZ5n2l9ProfwBs
	 BJHPmLZaaxNv3sC41k+1GeeWHwJx9pqN7v/eEmaWOcaBnEygWYanlkg/sK8UO2Dk9bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058191;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Spam-Status:X-Spam-Checker-Version;
	bh=MC7PHNi667dQIEey5zMl0upNfTsvDmZJJre1UG3Yrcs=;
	b=pRekwZG1xHAfzUNRa/5Cb/eXAGQyxe/iCihxaf9nwuqt455fmdTOeGYAdrno06vO/+bh
	 mfPzK2ZCt/asayk8lu8cD9dVr6mwL4srLKk9JZfzpEBKxLDwmhDSxbXKvTOq17A1Bb5AE
	 nxkcm+m96HUBldAoSFRKtSJQ1uxLdun6lY6NLNv+YDI+I+Y9zE48bbU8g+NDloIRkyFLv
	 QSTuj1FtW5R/kfcKgBmoMVrXOSE7CEAgBKCvraws2LtN7gM8OU5aDFPkNXWLM/yy/Wb2o
	 YNI/YEuCSy22HTuCUAXmsR9tqtrQlDs/qMKtjyD/60kA23ccl5zm1LE56NKG56GJGAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=KZOaJ+12;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D1818606A31C;
	Mon, 30 Nov 2026 17:03:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1818606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=KZOaJ+12
Received: from [192.168.166.159] (unknown [4.194.122.144])
	by linux.microsoft.com (Postfix) with ESMTPSA id 0BCD120B7166;
	Mon, 30 Nov 2026 09:02:55 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 0BCD120B7166
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796058182;
	bh=MC7PHNi667dQIEey5zMl0upNfTsvDmZJJre1UG3Yrcs=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:From;
	b=KZOaJ+12SIOu/1x8iqL4koSSbjmHm/MkHQ2B41/VBmxhv1NZqKbkbM6CK28ErHdoP
	 H/zM96F6b6qKUk50yTnGdl8dq9wbcZfT7oqEsHoyUFvtazlBkzgRU4B8q5hJy/Jtau
	 TNKtSFvFdmSbwYalO6+wzisHEolPFa2ClbOdyP+U=
Message-ID: <e0151b45-88b8-46b6-931c-15db5d2112c7@linux.microsoft.com>
Date: Mon, 30 Nov 2026 09:03:02 -0800
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Easwar Hariharan <easwar.hariharan@linux.microsoft.com>
Subject: Re: [PATCH] MAINTAINERS: Add dedicated entry for Hyper-V IOMMU
To: Yu Zhang <zhangyu1@linux.microsoft.com>
Cc: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 easwar.hariharan@linux.microsoft.com, Robin Murphy <robin.murphy@arm.com>,
 Jason Gunthorpe <jgg@nvidia.com>, Jacob Pan <jacob.pan@linux.microsoft.com>,
 Tianyu Lan <Tianyu.Lan@microsoft.com>, Mukesh R
 <mrathor@linux.microsoft.com>, Thara Gopinath
 <tgopinath@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>,
 Haiyang Zhang <haiyangz@microsoft.com>, Dexuan Cui <decui@microsoft.com>,
 Michael Kelley <mhklinux@outlook.com>, iommu@lists.linux.dev,
 linux-hyperv@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261125074331.25190-1-zhangyu1@linux.microsoft.com>
Content-Language: en-US
In-Reply-To: <20261125074331.25190-1-zhangyu1@linux.microsoft.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/24/2026 23:43, Yu Zhang wrote:
> Changes under drivers/iommu/hyperv/ are merged through the IOMMU
> subsystem tree, while MAINTAINERS currently lists the directory under
> "Hyper-V/Azure CORE AND DRIVERS" pointing to the Hyper-V tree.
> 
> Move drivers/iommu/hyperv/ into a dedicated "HYPER-V IOMMU DRIVER"
> entry pointing to the IOMMU tree, with Yu Zhang as maintainer and Jacob
> Pan, Easwar Hariharan, and Tianyu Lan as reviewers. Keep
> linux-hyperv@vger.kernel.org on the mailing list entries so the Hyper-V
> community stays copied on patches.
> 
> Suggested-by: Jacob Pan <jacob.pan@linux.microsoft.com>
> Signed-off-by: Yu Zhang <zhangyu1@linux.microsoft.com>
> ---
> Easwar, Tianyu: please let me know if you have any other thoughts or
> suggestions.
> 
> Wei, Haiyang, Dexuan: feel free to chime in if you have any feedback on
> moving drivers/iommu/hyperv/ out of the Hyper-V core section.
> 
>  MAINTAINERS | 12 +++++++++++-
>  1 file changed, 11 insertions(+), 1 deletion(-)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 44540a1eb2b8..dcdc73e9ce6d 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -12448,6 +12448,17 @@ L:	linux-media@vger.kernel.org
>  S:	Maintained
>  F:	drivers/media/i2c/hi847.c
>  
> +HYPER-V IOMMU DRIVER
> +M:	Yu Zhang <zhangyu1@linux.microsoft.com>
> +R:	Jacob Pan <jacob.pan@linux.microsoft.com>
> +R:	Easwar Hariharan <easwar.hariharan@linux.microsoft.com>
> +R:	Tianyu Lan <Tianyu.Lan@microsoft.com>
> +L:	iommu@lists.linux.dev
> +L:	linux-hyperv@vger.kernel.org
> +S:	Supported
> +T:	git git://git.kernel.org/pub/scm/linux/kernel/git/iommu/linux.git
> +F:	drivers/iommu/hyperv/
> +
>  Hyper-V/Azure CORE AND DRIVERS
>  M:	Haiyang Zhang <haiyangz@microsoft.com>
>  M:	Wei Liu <wei.liu@kernel.org>
> @@ -12470,7 +12481,6 @@ F:	drivers/clocksource/hyperv_timer.c
>  F:	drivers/hid/hid-hyperv.c
>  F:	drivers/hv/
>  F:	drivers/input/serio/hyperv-keyboard.c
> -F:	drivers/iommu/hyperv/
>  F:	drivers/net/ethernet/microsoft/
>  F:	drivers/net/hyperv/
>  F:	drivers/pci/controller/pci-hyperv-intf.c

Acked-by: Easwar Hariharan <easwar.hariharan@linux.microsoft.com>
