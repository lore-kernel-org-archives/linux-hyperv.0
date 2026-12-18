Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579097;
	b=Bj7B6JJwj4KVFpO2L0x3bVnaT1i1yZQhszHcru746nxwWvvv72dRJ76h+pMAaDIpp/Gt
	 DLzF4U7l2IHSZnsT4MyCZaP/+Lg2jqBkR3SR5a+IgZJ+JPygtPBuwsEJt8VJokSEng+q5
	 pMb62NzmuGCfyC3fYyNXn0NWqJL1VA1z/R6qnujE4t/h+oHBpaRtZ6V0sF2y8bY67C2Ne
	 N5mx6Nd5MRoInJWXoowTBVWiakXoSIW+4FULthn+/NLZsSWH1pudc0vjivt17MPvBYmb+
	 LwNkTkqHQjjiAOrjkuA2boFLT9TL6aVVwBfhEOvW0vo9TK7+h/AELnVIs3PmoD57bpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579097;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Cc:Subject:To:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Spam-Status:X-Spam-Checker-Version;
	bh=dKzoN91bB4CrDTjU2MimQ5kp2PpeJvP3tlKrmfjoVM0=;
	b=cuN7sWt2rl/i4UB0liz/wtkQonDmZL7aMoUMhmBIpv2XSjzBoBG8VHeBG4X6SaiV4ivv
	 rzEYHj3HqbpeEAhi1b+K5dsEY2nTaY8dWKETYBxxHgL1/fj8oVUi1zogHlVvqAyXsBoIa
	 qwiCD4yO2jvl1G+iqG2kifu8T56kTZAczedCQz3qgTt3WRfdg5BoD1P5rBTDXDZ2Ic/Mu
	 epJj+MoKnjTqK/fPBp7ZfwCssDXqCIDXJBWqf/uM7LgBpIkn2qOGkgCCYcO5J9yynaXCN
	 zjTeZeOB7mQhGDYZ0JTu3wLPnDumcCt0aNsql6obDLDbcY02CwDA1KfS/e1t1H+X0Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=gHmSRUhE;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B898B606A32E;
	Fri, 18 Dec 2026 07:31:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B898B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=gHmSRUhE
Received: from [192.168.166.159] (unknown [4.194.122.162])
	by linux.microsoft.com (Postfix) with ESMTPSA id 7A6F920B716D;
	Thu, 17 Dec 2026 23:31:25 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 7A6F920B716D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797579095;
	bh=dKzoN91bB4CrDTjU2MimQ5kp2PpeJvP3tlKrmfjoVM0=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To:From;
	b=gHmSRUhEwPlzN300PVh2QV6ZIQWJiHw8XzZKXk+lTFSlOKM8QHsRaDDLjHdkBHu41
	 ajfrN8fZq+VBFdKFnnc2ZBSKLsmDuTt1l5QaD8AQSQQu//HvIh0c40XSDT14arisjP
	 QCP/KLUj9I6vZxpG9PL+fBnbyPxHsGbMmok5aJuk=
Message-ID: <79b70687-54c5-43e9-bbea-1e801aaeaa07@linux.microsoft.com>
Date: Thu, 17 Dec 2026 23:31:22 -0800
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
Cc: Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>,
 Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
 easwar.hariharan@linux.microsoft.com, tgopinath@linux.microsoft.com,
 mhklinux@outlook.com, wei.huang2@amd.com, nathan.lynch@amd.com,
 linux-hyperv@vger.kernel.org, linux-kernel@vger.kernel.org,
 iommu@lists.linux.dev, Haiyang Zhang <haiyangz@microsoft.com>
Subject: Re: [PATCH RFC 0/3] Hyper-V: Add SVA support for Linux guests
To: "Joerg Roedel (AMD)" <joro@8bytes.org>, jacob.pan@linux.microsoft.com,
 zhangyu1@linux.microsoft.com
References: <20261218-hyperv-pviommu-gsva-v1-0-4e3501505ea1@linux.microsoft.com>
From: Easwar Hariharan <easwar.hariharan@linux.microsoft.com>
Content-Language: en-US
In-Reply-To: <20261218-hyperv-pviommu-gsva-v1-0-4e3501505ea1@linux.microsoft.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/17/2026 23:20, Easwar Hariharan wrote:
> Linux guests on Hyper-V can use assigned PCI devices for DMA, but the
> guest IOMMU driver cannot bind those devices to a userspace address
> space. As a result, a device cannot use the same virtual addresses as
> the process that submits its work.
> 
> This patch series adds Shared Virtual Addressing (SVA) support for
> PASID-capable PCI devices assigned to a Hyper-V guest. Using the guest
> process's CPU page tables for stage-1 I/O translation, the device can
> DMA directly to and from userspace buffers using the process's virtual
> addresses.
> 
> Patch series structure:
> * Patch 1 defines the Hyper-V PASID hypercall interface.
> 
> * Patch 2 share the x86 Hyper-V guest virtual address list helper with
> the IOMMU driver.
> 
> * Patch 3 is the meat of this series and uses the hypercalls to manage
> PASID bindings and forwards range-selective and PASID-selective
> IOTLB invalidations from the guest's MMU notifiers to Hyper-V, which
> owns the hardware IOMMU.
> 
> Testing:
> * This series has been validated with the following devices:
>   - Intel DSA devices assigned to the child partition
>   - SDXI VF devices assigned to the child partition on AMD platforms. This
>     was based on v2 of the SDXI kernel driver[1] combined with an
>     LLM-assisted implementation of userspace character device access.
> 
> [1]
> https://lore.kernel.org/all/20260511-sdxi-base-v2-0-889cfed17e3f@amd.com/
> 
> Future work:
> - Page Request Interface (PRI) is not supported, so workloads must not
>   rely on device page requests to fault in missing mappings. This will
>   be addressed in subsequent updates.
> 
> - Only userspace SVA is supported. Both kernel-mode SVA as used by Intel
>   DSA and gIOVA with Pasid is not currently supported. Work on this is
>   in progress.

- Also work in progress is hitless replacement/attach-on-attach binding
of page tables to Pasids without transitioning through a DMA blocked
state.

Thanks,
Easwar (he/him)
