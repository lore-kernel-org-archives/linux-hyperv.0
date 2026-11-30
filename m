Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796033417;
	b=srjcEA+NuiJHGiu4OQILEN9+UHvqZSAc/01mTZl5eQ+qbylEkaSEZjKVCleubJToRwon
	 ypS/I2UArooOuRMKf7AwjGoBcHAY+YbpQBrgMkoSAbyo8gJ+4vxfo9HRD2Z4rqa6wqUXV
	 0KvPaITOIZNa8Q5tAOibG2xuOOYRzVmPvxB4moWhX2AlWB4UuDsIUhPYP3Jgu5jv56mHq
	 2lXby6dOVSlj3UhcJbwfdwAa5SuN+2xpCwiTNZZE/+2Eo4MFkNz9uHeorTxC2br0dMGc6
	 K6zCLc41mgdN8Ylyk/Vz3wIFB9krwdqZZgUr1XMGxp6aKnlnmfWUnlMTOezZ/v/NOlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033417;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lHuXjtnGIwA8Zzr3bT7RPQh03xIe4TvMRJ0gk9Qtcas=;
	b=rQrwgLC52MRDOKyMwfVco+oznQR/UEyypNj/OJcVRZ3d2LYbzD2PhcpBwtcGgm+VkLvs
	 1fradKZvqtFJhC5pGHRJcjkXvQeH1twUoEAxE2koRQ2Ho8X9WxFqf4qjWPqx/t9fIrIjs
	 dUw92IRP6zpP1Ep92t2nngCqt6ugZ8C+NwVpc/s917CG2eGgHpGxcOlR68Ye0eaws0AwF
	 6iarOq2TDcGG9jHDo02OszUn+W0SR0jx9YVC1ueNnscwVN+jLr/HVbh7Q/3RXZYk3Dlko
	 Z1i1WneryBcCFoZxo0Fy/9Yn+dCEHqM1RP/c+8dqE2c1jazAACdiHJohceRzXoq+3mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EB402606A32F;
	Mon, 30 Nov 2026 10:10:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB402606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id 6EC6B2454FB;
	Mon, 30 Nov 2026 11:10:15 +0100 (CET)
Date: Mon, 30 Nov 2026 11:10:14 +0100
From: Joerg Roedel <joro@8bytes.org>
To: Yu Zhang <zhangyu1@linux.microsoft.com>
Cc: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	Jason Gunthorpe <jgg@nvidia.com>, Jacob Pan <jacob.pan@linux.microsoft.com>, 
	Easwar Hariharan <easwar.hariharan@linux.microsoft.com>, Tianyu Lan <Tianyu.Lan@microsoft.com>, 
	Mukesh R <mrathor@linux.microsoft.com>, Thara Gopinath <tgopinath@linux.microsoft.com>, 
	Wei Liu <wei.liu@kernel.org>, Haiyang Zhang <haiyangz@microsoft.com>, 
	Dexuan Cui <decui@microsoft.com>, Michael Kelley <mhklinux@outlook.com>, iommu@lists.linux.dev, 
	linux-hyperv@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] MAINTAINERS: Add dedicated entry for Hyper-V IOMMU
Message-ID: <aw1LfRi81D8Wq_iV@8bytes.org>
References: <20261125074331.25190-1-zhangyu1@linux.microsoft.com>
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125074331.25190-1-zhangyu1@linux.microsoft.com>

Applied, thanks.
