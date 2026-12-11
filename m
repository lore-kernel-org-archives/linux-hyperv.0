Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796955889;
	b=od4d6EbFDIkU0Envv/yGspmWvWtxLqW2M6HMB1spEN/vaHfQEkbhrZwDWjFXkbZjQZzy
	 qYdBYIijnsx6zCQJ0KQ037xPtQ+CtbZ+Cbltup+ShDDOQyCBtz+Rg+rQGIDQiSI7j9TJc
	 jNpkZAUEshbG5FInTCfTTUmvqBIkNcIJwfsC729XUyCa9zjvGbNny+rWrmYiipFVlEbaM
	 hVR9cLLdam/PpSS7w9JImAYDQj2tahI33gPNZZpdEHmfoCiVVQch+i7LU8H7LnRmR/w9b
	 Fh9kv9OycNwUePPK6zYA0vD4Uuzp/Q8PKbU/EytrxnLdY1IElzxciX9+0W0O9g2zQpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796955889;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=owghEgMwGGOacQVpONSoDhq6nX4pnmuEs7VG3yFyjWc=;
	b=Wrr3RiwfAKEunt7nI9hOkzGQGWzcKv/jK7tJ+kcg6C+RXiMLdpn7ucNAdP31ECe/2fQE
	 x3EVEPtK4AZYhTKxOmz3mkpS2HZwx5nrTQoUlcm2wWA44cLyIu7mi14sGrXJ6PouY54wY
	 wgV1SKeZCQ3YlXxU0/6JaGrfElME0rySwrJvdpOT/pNNaUhdNr7xiaV63biC74XUAnngi
	 ZPhbb+bsjgPSE3u78BFuI29PtnyN94IP4zguYIQm3nyaOC9isl1DSgipN4cUYqIb01/DG
	 T0z8edNSOxgvY0yfUImTyt9jUtC7Z8rFhHot7B+JBaq829E/U3zwQV3ckU9RJt6PTpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YibKq1h5;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88039606A31A;
	Fri, 11 Dec 2026 02:24:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88039606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YibKq1h5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796955889; x=1828491889;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=owghEgMwGGOacQVpONSoDhq6nX4pnmuEs7VG3yFyjWc=;
  b=YibKq1h5Xt2n51kBh/JDiGv+tEYxK8qaG6Z5GaM0i+XydT6Gr5MoYHPG
   hg8ql4vr+QvS3QFr51BZgMbxTkU1J2f+EqONcO8HiH75eVGzQgyHY3My9
   mIsXJMcIVhlKLqdPhEk6JOcxKPl73PDdrcw9JMlVvi5Q3V7958R3dCEn8
   xDGR7d9CGgQ9vlvNKTp+SjkMWxSaVU4BiE5susLs3rli8TRoUxT2Fhwd1
   12quxFXD1FuIubZ6YHtpedi0LYEaieGBjdrLiY5AO4Jgf1jTogiB2tZGt
   RYH1oAfwciFqkikpVKJZrifXgd4TsEkt4J4afOL07LWMhIWUV4E255tfz
   g==;
X-CSE-ConnectionGUID: Yh+9faORQ3C6dN0avwCy+Q==
X-CSE-MsgGUID: 4tSFActvSW+oK99VFpA8XA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="6019739"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="6019739"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 18:24:48 -0800
X-CSE-ConnectionGUID: DjxJc63wT+uJ3SG3CsjIFQ==
X-CSE-MsgGUID: NZsDqUOqQLWPRM+vU/mB4A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15925191"
Received: from pankris-x299-ud4-pro.bj.intel.com ([10.238.152.122])
  by fmviesa001.fm.intel.com with ESMTP; 10 Dec 2026 18:24:38 -0800
From: Kris Pan <kris.pan@intel.com>
To: florian.bezdeka@siemens.com
Cc: baolu.lu@linux.intel.com,
	bhelgaas@google.com,
	bigeasy@linutronix.de,
	bp@alien8.de,
	clrkwllms@kernel.org,
	corbet@lwn.net,
	dave.hansen@linux.intel.com,
	davem@davemloft.net,
	decui@microsoft.com,
	dwmw2@infradead.org,
	edumazet@kernel.org,
	frederic@kernel.org,
	haiyangz@microsoft.com,
	hpa@zytor.com,
	iommu@lists.linux.dev,
	jan.kiszka@siemens.com,
	john.ogness@linutronix.de,
	joro@8bytes.org,
	juri.lelli@redhat.com,
	kris.pan@intel.com,
	kuba@kernel.org,
	linux-doc@vger.kernel.org,
	linux-hyperv@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	longman@redhat.com,
	lpieralisi@kernel.org,
	maz@kernel.org,
	mingo@redhat.com,
	netdev@vger.kernel.org,
	pabeni@redhat.com,
	peterz@infradead.org,
	radu@rendec.net,
	robin.murphy@arm.com,
	steve.wahl@hpe.com,
	suravee.suthikulpanit@amd.com,
	tglx@kernel.org,
	tj@kernel.org,
	vasant.hegde@amd.com,
	vincent.guittot@linaro.org,
	wei.liu@kernel.org,
	will@kernel.org,
	x86@kernel.org
Subject: Re: [RFC PATCH 00/10] genirq/cpuset: Evict unmanaged IRQs from runtime-isolated CPUs
Date: Fri, 11 Dec 2026 10:21:49 +0800
Message-ID: <20261211022149.3041103-1-kris.pan@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <6335f0ae6c267abd28a5446f6a3b2d482206b496.camel@siemens.com>
References: <20261130033709.2704805-1-kris.pan@intel.com> <6335f0ae6c267abd28a5446f6a3b2d482206b496.camel@siemens.com>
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

Hi Florian,

Thanks for the LPC / RTL summary and the stmmac pointer!

Just a quick heads-up: this [00/10] thread was an accidental WIP
posting that I retracted.  The cleaner Phase-1 RFC was posted earlier
this week [1] (sorry for missing you, John, and Sebastian on Cc), and
Thomas just outlined a 9-step plan to rework the genirq / vector
foundation from scratch [2], which should address initial placement and
driver affinity hints centrally in the core.

I am reworking the series along [2] now and will make sure the three of
you are Cc'd on the next posting -- and please feel free to Cc me on
your /proc/irq timing RFC as well.

[1] https://lore.kernel.org/r/20261208064413.1613273-1-kris.pan@intel.com
[2] https://lore.kernel.org/r/87mrqei5u8.ffs@fw13

Thanks,
Kris
