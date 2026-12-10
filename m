Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796932164;
	b=QfP7BqWntJqlJICZexKeIeJdrhdM+rIBIjfhK0wecFSsZN0w2ZiD1IIRHwe1AubdjiMa
	 tPwWpSmYtVlGInGuZYWFLYfsMrWH2y6s2kSYZb65U/I45PudOIZ7NM6iI3SPLQN8tVySv
	 kU+qWpaHqm72Ndr+6yBzZ7T/kgpL2EgWMx1ToiGEm18l4s08L+s20GOfOp75JKGQHcj68
	 Pj5Ijb3vxbPl9Bbwxnbb5Wy/HcQgB5HrjHw9C/qoCRbgwe6KLo9+dd5zKgU4fH62aOe/S
	 PqvVC2D0I5KLlYXs4cXgnvQuC3zdExucEx+1Y84ik8YwOr/kbKtTgiplN+YiOJAuDjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932164;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=gKncYcmElH7WmfGHoe1PZZLPra6qyUlk2aqMNMWr0R4=;
	b=WWddlLNA/wkjOexOqJmCBH87Ofct1zFTWtlwUx77U6IEIW/37GV4WzFRqK+kbuDDYG5q
	 8skAYPJMydMqJ9uwvfy5UBHwTdpOqDHeTwNyKRg1e82ncRkKVXhTt1MUi2a/Sag4Dc1vp
	 RUGEc/Xak4jHvQSAJmp2PWvF/xPhEpemX5kaW3XfcQbSVYMZH7mVCLCP499ve8yik17II
	 uRQ4PD9LIVKztLv5mo/cjAYkk1OpPGlhbPQ/hzEL1+eFnhBbhLgC3xs2nbPpK+muL/xDM
	 JCoiv2wFbaycMC0EVatKo4kl79ArnriC04HrW91ZADGyI+taoOHuFvSsH3mwc1dpG0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=U7iav8WF;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EA368606A31A;
	Thu, 10 Dec 2026 19:49:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA368606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=U7iav8WF
Received: from [192.168.0.88] (192-184-212-33.fiber.dynamic.sonic.net [192.184.212.33])
	by linux.microsoft.com (Postfix) with ESMTPSA id 2156520B7167;
	Thu, 10 Dec 2026 11:49:19 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 2156520B7167
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796932159;
	bh=gKncYcmElH7WmfGHoe1PZZLPra6qyUlk2aqMNMWr0R4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=U7iav8WFQUmrdPTjFejrILGkfgFp2Hb1/UDnVSGuNYYNGbQLG2VQgHhWNxqdE5QbH
	 ao441AL/jgZ+lL9WMU9sV3DWh8TI0o96G8zd8fVDvieBM+FmNYHtvRWThiPV9DVbi0
	 EDN64JHdmef5q4Utq5k0bX+Ea9hLZOd2KW/dMyyI=
Message-ID: <a936c296-edb3-631b-2299-825610fe3709@linux.microsoft.com>
Date: Thu, 10 Dec 2026 11:49:22 -0800
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.13.1
Subject: Re: [PATCH V1] mshv: Do not map mmio in map user memory ioctl
Content-Language: en-US
To: Michael Kelley <mhklinux@outlook.com>,
 "linux-hyperv@vger.kernel.org" <linux-hyperv@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Cc: "haiyangz@microsoft.com" <haiyangz@microsoft.com>,
 "wei.liu@kernel.org" <wei.liu@kernel.org>,
 "decui@microsoft.com" <decui@microsoft.com>
References: <20261209023818.427268-1-mrathor@linux.microsoft.com>
 <MN2PR02MB686394EBF7360D5DFA476FB2D4542@MN2PR02MB6863.namprd02.prod.outlook.com>
From: Mukesh R <mrathor@linux.microsoft.com>
In-Reply-To: <MN2PR02MB686394EBF7360D5DFA476FB2D4542@MN2PR02MB6863.namprd02.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/10/26 10:52, Michael Kelley wrote:
> From: Mukesh R <mrathor@linux.microsoft.com> Sent: Tuesday, December 8, 2026 6:38 PM
>>
>> Currently, mshv_map_user_memory() snoops into vma to get the mmio pfn
>> via vm_pgoff. This is not ok as no driver is allowed to snoop into the
>> vm_pgoff outside VFIO, and moreover, VFIO doesn't store the pfn there
>> anymore. So, if a malicous VMM calls this ioctl after somehow mapping
>> the PCI bars, system will crash. This code accidentally got checked in
>> during the big initial checkin. Remove it. Upcoming patches to add pci
>> passthru support on mshv using iommufd will add support for mmio mappings
>> on demand, so leave the create region logic in place.
>>
>> Fixes: 621191d709b1 ("Drivers: hv: Introduce mshv_root module to expose /dev/mshv to VMMs")
>> Signed-off-by: Mukesh R <mrathor@linux.microsoft.com>
> 
> Sashiko seems to have a valid point about unhandled GPA intercepts.

Actually it won't get that far because there is no guest passthru
support currently, so VMM will not be able to map any pci bars to
even then map mmio space and boot guest with device attached. So
we are good. But guest passthru support will be coming..

Thanks,
-Mukesh

> Other than that,
> 
> Reviewed-by: Michael Kelley <mhklinux@outlook.com>
> 
>> ---
>>
>> V1:
>>   - Reword commit log message, and add Fixes: tag.
>>   - Remove unused mmio_spa parameter from hv_do_map_gpa_hcall()
>>   - Nit code changes.
>>
>>   drivers/hv/mshv_root.h         |  1 -
>>   drivers/hv/mshv_root_hv_call.c | 26 +++-----------------------
>>   drivers/hv/mshv_root_main.c    | 27 ++++++++++-----------------
>>   3 files changed, 13 insertions(+), 41 deletions(-)
>>
>> diff --git a/drivers/hv/mshv_root.h b/drivers/hv/mshv_root.h
>> index 1f086dcb7aa1..6a5e7339f804 100644
>> --- a/drivers/hv/mshv_root.h
>> +++ b/drivers/hv/mshv_root.h
>> @@ -281,7 +281,6 @@ int hv_call_create_partition(u64 flags,
>>   int hv_call_initialize_partition(u64 partition_id);
>>   int hv_call_finalize_partition(u64 partition_id);
>>   int hv_call_delete_partition(u64 partition_id);
>> -int hv_call_map_mmio_pages(u64 partition_id, u64 gfn, u64 mmio_spa, u64 numpgs);
>>   int hv_call_map_gpa_pages(u64 partition_id, u64 gpa_target, u64 page_count,
>>   			  u32 flags, struct page **pages);
>>   int hv_call_unmap_gpa_pages(u64 partition_id, u64 gpa_target, u64 page_count,
>> diff --git a/drivers/hv/mshv_root_hv_call.c b/drivers/hv/mshv_root_hv_call.c
>> index e761addda50e..f627011c632b 100644
>> --- a/drivers/hv/mshv_root_hv_call.c
>> +++ b/drivers/hv/mshv_root_hv_call.c
>> @@ -183,7 +183,7 @@ int hv_call_delete_partition(u64 partition_id)
>>
>>   /* Ask the hypervisor to map guest ram pages or the guest mmio space */
>>   static int hv_do_map_gpa_hcall(u64 partition_id, u64 gfn, u64 page_struct_count,
>> -			       u32 flags, struct page **pages, u64 mmio_spa)
>> +			       u32 flags, struct page **pages)
>>   {
>>   	struct hv_input_map_gpa_pages *input_page;
>>   	u64 status, *pfnlist;
>> @@ -191,13 +191,10 @@ static int hv_do_map_gpa_hcall(u64 partition_id, u64 gfn,
>> u64 page_struct_count,
>>   	int ret = 0, done = 0;
>>   	u64 page_count = page_struct_count;
>>
>> -	if (page_count == 0 || (pages && mmio_spa))
>> +	if (page_count == 0)
>>   		return -EINVAL;
>>
>>   	if (flags & HV_MAP_GPA_LARGE_PAGE) {
>> -		if (mmio_spa)
>> -			return -EINVAL;
>> -
>>   		if (!HV_PAGE_COUNT_2M_ALIGNED(page_count))
>>   			return -EINVAL;
>>
>> @@ -228,8 +225,6 @@ static int hv_do_map_gpa_hcall(u64 partition_id, u64 gfn, u64
>> page_struct_count,
>>   					break;
>>   				}
>>   				pfnlist[i] = page_to_pfn(pages[index]);
>> -			} else {
>> -				pfnlist[i] = mmio_spa + done + i;
>>   			}
>>   		if (ret)
>>   			break;
>> @@ -269,22 +264,7 @@ int hv_call_map_gpa_pages(u64 partition_id, u64 gpa_target,
>> u64 page_count,
>>   			  u32 flags, struct page **pages)
>>   {
>>   	return hv_do_map_gpa_hcall(partition_id, gpa_target, page_count,
>> -				   flags, pages, 0);
>> -}
>> -
>> -/* Ask the hypervisor to map guest mmio space */
>> -int hv_call_map_mmio_pages(u64 partition_id, u64 gfn, u64 mmio_spa, u64 numpgs)
>> -{
>> -	int i;
>> -	u32 flags = HV_MAP_GPA_READABLE | HV_MAP_GPA_WRITABLE |
>> -		    HV_MAP_GPA_NOT_CACHED;
>> -
>> -	for (i = 0; i < numpgs; i++)
>> -		if (page_is_ram(mmio_spa + i))
>> -			return -EINVAL;
>> -
>> -	return hv_do_map_gpa_hcall(partition_id, gfn, numpgs, flags, NULL,
>> -				   mmio_spa);
>> +				   flags, pages);
>>   }
>>
>>   int hv_call_unmap_gpa_pages(u64 partition_id, u64 gfn, u64 page_count_4k,
>> diff --git a/drivers/hv/mshv_root_main.c b/drivers/hv/mshv_root_main.c
>> index cc2cfce2aefd..f2ecf8aa9341 100644
>> --- a/drivers/hv/mshv_root_main.c
>> +++ b/drivers/hv/mshv_root_main.c
>> @@ -1345,16 +1345,8 @@ static int mshv_prepare_pinned_region(struct
>> mshv_mem_region *region)
>>   }
>>
>>   /*
>> - * This maps two things: guest RAM and for pci passthru mmio space.
>> - *
>> - * mmio:
>> - *  - vfio overloads vm_pgoff to store the mmio start pfn/spa.
>> - *  - Two things need to happen for mapping mmio range:
>> - *	1. mapped in the uaddr so VMM can access it.
>> - *	2. mapped in the hwpt (gfn <-> mmio phys addr) so guest can access it.
>> - *
>> - *   This function takes care of the second. The first one is managed by vfio,
>> - *   and hence is taken care of via vfio_pci_mmap_fault().
>> + * This is called for both user ram and mmio space. The mmio space is not
>> + * mapped here, that should happen later during intercept on demand.
>>    */
>>   static long
>>   mshv_map_user_memory(struct mshv_partition *partition,
>> @@ -1363,7 +1355,7 @@ mshv_map_user_memory(struct mshv_partition *partition,
>>   	struct mshv_mem_region *region;
>>   	struct vm_area_struct *vma;
>>   	bool is_mmio;
>> -	ulong mmio_pfn;
>> +	size_t vma_sz;
>>   	long ret;
>>
>>   	if (mem->flags & BIT(MSHV_SET_MEM_BIT_UNMAP) ||
>> @@ -1372,13 +1364,18 @@ mshv_map_user_memory(struct mshv_partition
>> *partition,
>>
>>   	mmap_read_lock(current->mm);
>>   	vma = vma_lookup(current->mm, mem->userspace_addr);
>> -	is_mmio = vma ? !!(vma->vm_flags & (VM_IO | VM_PFNMAP)) : 0;
>> -	mmio_pfn = is_mmio ? vma->vm_pgoff : 0;
>> +	is_mmio = vma ? !!(vma->vm_flags & (VM_IO | VM_PFNMAP)) : false;
>> +	if (is_mmio)
>> +		vma_sz = vma->vm_end - mem->userspace_addr;
>>   	mmap_read_unlock(current->mm);
>>
>>   	if (!vma)
>>   		return -EINVAL;
>>
>> +	/* Upon mmio intercept, entire region will be mapped */
>> +	if (is_mmio && mem->size > vma_sz)
>> +		return -EPERM;
>> +
>>   	ret = mshv_partition_create_region(partition, mem, &region,
>>   					   is_mmio);
>>   	if (ret)
>> @@ -1400,10 +1397,6 @@ mshv_map_user_memory(struct mshv_partition *partition,
>>   					    HV_MAP_GPA_NO_ACCESS, NULL);
>>   		break;
>>   	case MSHV_REGION_TYPE_MMIO:
>> -		ret = hv_call_map_mmio_pages(partition->pt_id,
>> -					     region->start_gfn,
>> -					     mmio_pfn,
>> -					     region->nr_pages);
>>   		break;
>>   	}
>>
>> --
>> 2.51.2.vfs.0.1

