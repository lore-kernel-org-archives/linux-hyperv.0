Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798699057;
	b=fXPVLgADXFx2jez7o/+t8ovA8VXSLShCbc/tmJKnF9eGy9j7oSk/hCm0mUzWvtsrz77y
	 /dFW3YkIWjWNXTgKgKbo4zsGIaXK7GPWA6aR8qbrEg0iN2jrKBFNMv+HQiuRGxkt5NUaV
	 HTeFblpG/tLaUtujP6rgD4aC7RfsVtDs5JNz/NZPJMMT0oG1TB2C63IhBiUYf6DKjhqea
	 i3VYMD1u2Gk2dAd4BaY5HUY6vaLm+d8vD4lMNeAb5txgjXRxTnYxZAAcgyD4IwmeBlIbf
	 GJ6AjPRi0Y0HorPnsUAfQw1gOuRud7V360srOwVAz8m9PSOOHdgyDwnhQHJmsdbuMnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798699057;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=TBRmz24ZM/PfFyKWLD1+HZA1sIDVCaJuP2432HrnAUs=;
	b=RkhOHPgJ6cXmLCTfH5ltiIjU6UinrP1cRiFJrTifqJ5+uDMJD4bv+qMiD/mKfDF0vBau
	 xCcW8TKK2fJMoBrTWW6I2k5BhP9IWjaG6sLaPm3smxhWaEMl63pitPL3qiWgv1UuB4UtA
	 8ZzdIpvYvTpV0MY3H+upD/JrfZufYrVZZkpQLhhmPJPZwJ1dT41A3/2hDELFUO3R/WyzL
	 pOUItd1VfXHRK2M2P6va5jG0LVDwjv6W4G6A+ALif+mnBoZpx1qCtsPSSq4Ifa6UgSksS
	 Sy7jQujsZbNjHbRO/bCmVGUvV9atTFn4ugYIZU8yUHqsr9QgLeKCG5rnVsH9O/SYVXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b="GZ/liiVN";
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 43774606A684
	for <linux-hyperv@vger.kernel.org>; Thu, 31 Dec 2026 06:37:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43774606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=GZ/liiVN
Received: from weh-cvm-dev-vm.y50bckvjo0hefgfnzfztsfttff.phxx.internal.cloudapp.net (unknown [20.169.55.37])
	by linux.microsoft.com (Postfix) with ESMTPSA id 47CE120B7169;
	Wed, 30 Dec 2026 22:37:31 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 47CE120B7169
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1798699051;
	bh=TBRmz24ZM/PfFyKWLD1+HZA1sIDVCaJuP2432HrnAUs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=GZ/liiVNRAmior8FoDXpaJUL9AWQekC31sFqTtpRVp6SyhmXJc4tSjhdZHU8Q5O9i
	 5MNEcTbeZdoqMQkcvN4gMHJPqbjeQ1Z0kPTnJ601E7SfmMaQR/k2WLw/BRdYlXqObq
	 v0jMwd/L5YB+gLizaVRl4vpOiECmPZsewH710R0g=
From: Wei Hu <weh@linux.microsoft.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-hyperv@vger.kernel.org
Subject: Re: [PATCH v9 03/13] mshv: clear SynIC mappings before freeing them
Date: Thu, 31 Dec 2026 06:37:20 +0000
Message-ID: <mshv-snp-v10-reply-p03-weh@linux.microsoft.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-290216@kernel.org>
References: <20261026141512.2987985-1-weh@linux.microsoft.com> <20261228101345.4087506-1-weh@linux.microsoft.com> <20261228101345.4087506-4-weh@linux.microsoft.com> <sashiko-outbox-290216@kernel.org>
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

> - [Low] mshv: spurious Fixes trailer referencing refactor commit
>   5a674ef871fe

Thanks. V10 drops the Fixes tag for 5a674ef871fe; that refactoring
didn't introduce the bug. The other two tags and the code are unchanged.

Wei
