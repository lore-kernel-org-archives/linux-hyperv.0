Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647523;
	b=soQ53mA3yidv8HkKv16VAqK1F+GsJx5/OJbIZOTKusS7I4azD3CTjsyKNr6UFLkzTqSC
	 DkPju8ijfodE7GqgOuBDnKllh24jmDbpbnZOESigjoDgivoe/aP3v+cjzCJ1N82wOuJSZ
	 fYgLftZrTSIe2kPtAYFIcLpPVpdjr0i1HwHJCurwXvywO1PcD8MKNWWqXDLFPfV9p+lue
	 mPLW+EWlhHs+XxuQDDAz4Z+0D1pKuCUKc3lq3pJCW5EkA4uUWYZYvP08g39Huz1AwA3eG
	 pB45HtINCzBmIeXr5WB+72L6ES4ApVnOxSyusqRWGYJXVvdK9VOHiheQTE4DZNVp7BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647523;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=L0jJ+Arh2YjKvBypx60tLGQKdh6UdnsdbEUmhdSoHpU=;
	b=HkKWdyFbD7l2Q396qVpY/fezKnaKJtBp41ugaNsS5QkwBAu1Mtav618iZON1GSLgaW/d
	 iSdGw48GHLpKvdsFNl0Q4tA6bEbp0DntlKEYSrhxqww2B+SEMHYewGZovdNztuqfXcFFH
	 fUAelyxf59ESytbIDBusRv5OA95dzq9wzDimaSdHpaqHLP8FYNZxi7R+SSlW7PumIoG4q
	 UlEK53wwAyo6itx5gKlAbYqOOpIDaZVnOK5Tfb1cu7NsIRoOYUQnkIIMUXGXef24EQxGJ
	 Q0iHs7Esk553ia/ojzrCwestLidkorF6XrODYFJqaZkPKP1rrIF31SUiU/nz6KzU9QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B93fb017;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93F1A606A32F;
	Mon,  7 Dec 2026 12:45:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B93fb017
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A6A91F0093B;
	Mon,  7 Dec 2026 12:45:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796647523;
	bh=L0jJ+Arh2YjKvBypx60tLGQKdh6UdnsdbEUmhdSoHpU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=B93fb017e9fV+dQ9gqcD90V+Npw4ZvJKhECL+MJodBL6tTHnQYZKVb/T5rX2GB5S0
	 yal97OZh7UKBYfy8QjhY591suO92Qj150SpBhbLp1W5Kswg8eY5x4184CeItawl3nM
	 x0TTu3LU504wS4afrSfgWJuMCWI4BCyFWo6+raTljo4LEwB8Ur8Duv/e/PGkFY0+Os
	 ruCIkcC7NgHAKkwaOqu5W/luaUa6TXWbmo4KzjAxooulyH4k3Cs6WI1UTf031mFOVf
	 8L7pvMgXp/A/ZCPqHJpAS+CAgjvoxWgMYVwyhmlLSzq/YKpaVfFDaBvGh1EYNlpKLv
	 RAfIuiH+TPfJA==
From: Hamza Mahfooz <hamza@kernel.org>
To: haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com, 
 corbet@lwn.net, Naman Jain <namjain@linux.microsoft.com>
Cc: skhan@linuxfoundation.org, rdunlap@infradead.org, mhklinux@outlook.com, 
 romank@linux.microsoft.com, skinsburskii@linux.microsoft.com, 
 muislam@microsoft.com, anbelski@linux.microsoft.com, 
 linux-hyperv@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, hargar@linux.microsoft.com, 
 ssengar@linux.microsoft.com
In-Reply-To: <20261203112422.52576-1-namjain@linux.microsoft.com>
References: <20261203112422.52576-1-namjain@linux.microsoft.com>
Subject: Re: [PATCH v3] mshv_vtl: Add a per-CPU transition statistics ioctl
Message-Id: <179664752207.457364.16677429755393573176.b4-ty@b4>
Date: Mon, 07 Dec 2026 07:45:22 -0500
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


On Thu, 03 Dec 2026 11:24:22 +0000, Naman Jain wrote:
> The VTL driver does not expose per-CPU transition counts or timing.
> This information is important to track number of VTL transitions based
> on the use-case, debug issues where a VP gets stuck in VTL2 etc.
> It is needed in production, where debugfs and tracing are not enabled.
> Add MSHV_GET_VTL_STATS IOCTL so userspace can query them and print this
> information periodically or on error handling paths. Report switch
> counts in each direction, the latest timestamps, and total and maximum
> interval durations. Include the last observed state so userspace
> can calculate the age of an unfinished interval. These are elapsed times,
> not exclusive CPU execution times.
> 
> [...]

Applied, thanks!

[1/1] mshv_vtl: Add a per-CPU transition statistics ioctl
      https://git.kernel.org/hyperv/linux/c/2218f28a6552

Best regards,
-- 
Hamza Mahfooz <hamza@kernel.org>

