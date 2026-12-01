Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796102173;
	b=LW0+AU8nci7tJ8YJtb6kw2r2/sHRN9qWTDyh1aa7/HXIwTteyXLuDBOw9VKIW7f8kABK
	 nvBRDvjQYrHXJQHRRk4pcAoyLYsrwhha6H6PUKRBRqna4QhD+W/xT2SX458QMf8CsXF+o
	 dQakfeDloEwymZOFoKtIQ2Q7Ncv4qNMB6eOSZg6cdVDAXEt/NPq0UPTemtTxDKANBMn9G
	 H37AOcRosCuophnyUYi3alx7eV+o7u7UmKn7ZS8Umu731dYBQl7N6QXkjF4ouVfvHaItH
	 CV8SE6teTxcrBg6/PJkRelm+tA0nyyc8wdA1+nKwM3RX5c+SzUVEioWA+J66OJM79UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102173;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=zlJhOKPAYgVLHCzOReLjjL1tbTThNjMu5bxd++2+fw4=;
	b=5Dr3IDIJGqwzISmTFO9BgOd3xDU0r9l/NYccA465ZKT1mPVPmb4MEk09H1xI6z6GiuUG
	 xUo5Ar9S13egch6emTNw4TzIm/eYdY87Gkw9qMEWhFiAJdAB5Tfz+pGnGHK/pYOtDg1Aw
	 qUpURebG7hZdjPw+d/soJR6U8MHf24cdEgDzf9dA+4oG8W2xfO6xB6+iEnTph9N+eA0dK
	 BzEA1RhwPfqfs0n6hjqlwTGpQFCSRXqSihvGxOtLEE7/fqZcZoewXupwettoKSWdhsjyg
	 W7tArYH/bna2UHVy54V+u4G7CxL4yK0/pdmc7+hlGE8r0dqnMDdxnJF8Ido14UPSLVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lbpWHBdi;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DB1F606A320;
	Tue,  1 Dec 2026 05:16:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DB1F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lbpWHBdi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796102172; x=1827638172;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=zlJhOKPAYgVLHCzOReLjjL1tbTThNjMu5bxd++2+fw4=;
  b=lbpWHBdixVp/kpU4ePB2KwWobp8jGFksOandrQ5xuHdV01RBzTY9y9WH
   Nq43ft6JT9E6LwKhhQnPn/Beuy+wsYhx+1z24fYeGDSBXvgfqWfja/3nt
   B/0GoPihG/95USdctun6ZwEzVQbUUw4XEO3mmHZUe9EpbLOnxCRVAfRzY
   TOgELdZQIAQSt4N9JFTzCNNnNwXrTKk4x4ily6TmwSHCS80rJwYakX9w7
   fc5ffSyzD5TZnZqUhcqQ+dxJallNCOAjB+xUICPu/CCpCeSZ9SFdAfJFN
   B5erlLZjFi5pchr0MOFHBNny68t8Z+w7BTTT0ZmAv5ZBJmNYD6O+wyKTT
   w==;
X-CSE-ConnectionGUID: sAgG8zJ4Rfu60CAdFHcb1w==
X-CSE-MsgGUID: 9SMpJTvjQ7m0EMVew7nZkQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4851421"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4851421"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 21:16:11 -0800
X-CSE-ConnectionGUID: pmjLvzsdT3K4XyDcC4g4CA==
X-CSE-MsgGUID: G3QvItfaRlCwAVlCcJjwhQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13722840"
Received: from pankris-x299-ud4-pro.bj.intel.com ([10.238.152.122])
  by fmviesa010.fm.intel.com with ESMTP; 30 Nov 2026 21:16:02 -0800
From: Kris Pan <kris.pan@intel.com>
To: Thomas Gleixner <tglx@kernel.org>,
	Marc Zyngier <maz@kernel.org>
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
	joro@8bytes.org,
	juri.lelli@redhat.com,
	kuba@kernel.org,
	linux-doc@vger.kernel.org,
	linux-hyperv@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	longman@redhat.com,
	lpieralisi@kernel.org,
	mingo@redhat.com,
	netdev@vger.kernel.org,
	pabeni@redhat.com,
	peterz@infradead.org,
	radu@rendec.net,
	robin.murphy@arm.com,
	steve.wahl@hpe.com,
	suravee.suthikulpanit@amd.com,
	tj@kernel.org,
	vasant.hegde@amd.com,
	vincent.guittot@linaro.org,
	wei.liu@kernel.org,
	will@kernel.org,
	x86@kernel.org
Subject: Re: [RFC PATCH 00/10] genirq/cpuset: Evict unmanaged IRQs from runtime-isolated CPUs
Date: Tue,  1 Dec 2026 13:13:10 +0800
Message-ID: <20261201051310.3791344-1-kris.pan@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130033709.2704805-1-kris.pan@intel.com>
References: <20261130033709.2704805-1-kris.pan@intel.com>
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please ignore this series.

It is an early work-in-progress version; please do not spend time
reviewing it.

Sorry for the noise,
Kris
