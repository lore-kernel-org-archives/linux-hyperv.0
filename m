Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179251;
	b=FpcAD9OzGY2iifelyjnhEWLOfClylUUEtvV5XsmNzytYvjrrXhIQn6vhVEDJEHt7yiAI
	 rfIInpaXsUBp+8Asvmjh2MudiwqSGsWGphxC6QPZpayhRWfVNPJtQaHwhb+ZyUDHfb5yF
	 PtitICPD30QvxkPL4MPUReeqaafP6KnfVJVEn5TG0f7gTkeB9wALZYsGNh04C2Qe731cg
	 XTtBcQ0wPtqwxnipbK48Oa2slmAZc6wgTmN0QZhdXc+EjSVZrViG67DwnVPCbtr2ZIQXc
	 qtuVxggOUc8E85/PbxGFbzZIobVFKUPrff6toftWQPrf+zpaUJ2wnLgfYvic1tzlfDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179251;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=gBZwA9B2iD6UgkTR24QcQo6IKuctjZA1c8pEQ2mstQc=;
	b=QuTZR4RH8vaNcemxl/Z1Wm9UN6Bga753F+q/neks/pQD6KuNtIk6L9TY8yZGW16muhBW
	 TCiu912TkHiWuTFTud/Zs2ApDYug/erwxsMZCCOCeRMf0V/2wsO8Yg8MBcrXp4SDhDExb
	 yCdciWDrk9MwTxbBiyjwQJZwV/XE4YDZyxvizrGfGpfFvzxf4ZjgJSkj7W2iVzqDjzjRt
	 FJZxwdWhx0/C/3tKYXBwRAt7wrLMzKJpQl2XcdaDKuJS1jxvwlBowzng3oYJJa68RcDXK
	 jSy4YeuPfP5IVcVnEFfniIiVB3aZLcH9NnZRdLRVyNNGIfUbdSqNBFLijzwv7KlilCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mowJvEgE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 205D5606A31D;
	Sun, 13 Dec 2026 16:27:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mowJvEgE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08A541F01562;
	Sun, 13 Dec 2026 16:27:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797179250;
	bh=gBZwA9B2iD6UgkTR24QcQo6IKuctjZA1c8pEQ2mstQc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mowJvEgE1j74n6RaWE6k5MqSfEm6k4iE5AJ3isXEhvgKNDHVKAwsLj8ypnnxSDXcr
	 XhOwDs2tQNjsN4rXeel8Vh4EHYIL3dbPq9fc61ESbUUCeapuAVcaxG4KfKXBOl8Vea
	 G6JwYQLwR8MtI3gBjcKLh+NSwNuyuJtw591Tl4MyjiMN/yN7VtkG6cKK7LEVgR5vA4
	 oS4577iNuEFEX4DaII2qhMChyJVSmtAwTcvIb/szOO7ItbC4cDCf13BBqGKBxr038k
	 7akiVdJXLvXFCH40teK4bOvIl0JKBKsdM7BlPxb7fVyjoao/YIJ7zabYWEPUAY5vZh
	 iFGr1Bq7vmLsw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Jake Oshins <jakeo@microsoft.com>,
	Marc Zyngier <maz@kernel.org>,
	Michael Kelley <mhklinux@outlook.com>,
	Sunil Muthuswamy <sunilmut@microsoft.com>,
	linux-hyperv@vger.kernel.org,
	linux-pci@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 05/11] PCI: hv: Pass hwirq to hv_pci_vec_irq_free() and unwind parent IRQ on error
Date: Sun, 13 Dec 2026 16:25:01 +0000
Message-ID: <20261213162627.3282537-6-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261213162627.3282537-1-lee@kernel.org>
References: <20261213162627.3282537-1-lee@kernel.org>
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

When hv_pci_vec_irq_gic_domain_alloc() fails on the first vector
(i == 0), irq_domain_set_hwirq_and_chip() has not yet populated
d->hwirq, so hv_pci_vec_irq_free() computes a negative bitmap offset
(0 - HV_PCI_MSI_SPI_START) and writes out of bounds in
bitmap_release_region().  Additionally, if irq_set_type() fails inside
hv_pci_vec_irq_gic_domain_alloc(), the parent domain IRQ allocated for
that vector is leaked.

Pass hwirq explicitly to hv_pci_vec_irq_free(), skip
irq_domain_free_irqs_parent() when nr_dom_irqs is zero, and free the
parent IRQ if irq_set_type() fails.

Fixes: d9932b469156 ("PCI: hv: Add arm64 Hyper-V vPCI support")
Closes: https://sashiko.dev/#/bug/linux-e7b00021-4b71-4531-869b-f635766fca8a
Cc: stable@vger.kernel.org
Reviewed-by: Michael Kelley <mhklinux@outlook.com>
Tested-by: Michael Kelley <mhklinux@outlook.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Fold Reviewed-by and Tested-by from Michael Kelley
 - Rebase onto latest linux-next

 drivers/pci/controller/pci-hyperv.c | 23 +++++++++++++++--------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/drivers/pci/controller/pci-hyperv.c b/drivers/pci/controller/pci-hyperv.c
index f3567c81fcfb..e899dc1ba322 100644
--- a/drivers/pci/controller/pci-hyperv.c
+++ b/drivers/pci/controller/pci-hyperv.c
@@ -769,12 +769,13 @@ static unsigned int hv_msi_get_int_vector(struct irq_data *irqd)
  */
 static void hv_pci_vec_irq_free(struct irq_domain *domain,
 				unsigned int virq,
+				irq_hw_number_t hwirq,
 				unsigned int nr_bm_irqs,
 				unsigned int nr_dom_irqs)
 {
 	struct hv_pci_chip_data *chip_data = domain->host_data;
-	struct irq_data *d = irq_domain_get_irq_data(domain, virq);
-	int first = d->hwirq - HV_PCI_MSI_SPI_START;
+	int first = hwirq - HV_PCI_MSI_SPI_START;
+	struct irq_data *d;
 	int i;
 
 	mutex_lock(&chip_data->map_lock);
@@ -783,19 +784,21 @@ static void hv_pci_vec_irq_free(struct irq_domain *domain,
 			      get_count_order(nr_bm_irqs));
 	mutex_unlock(&chip_data->map_lock);
 	for (i = 0; i < nr_dom_irqs; i++) {
-		if (i)
-			d = irq_domain_get_irq_data(domain, virq + i);
+		d = irq_domain_get_irq_data(domain, virq + i);
 		irq_domain_reset_irq_data(d);
 	}
 
-	irq_domain_free_irqs_parent(domain, virq, nr_dom_irqs);
+	if (nr_dom_irqs)
+		irq_domain_free_irqs_parent(domain, virq, nr_dom_irqs);
 }
 
 static void hv_pci_vec_irq_domain_free(struct irq_domain *domain,
 				       unsigned int virq,
 				       unsigned int nr_irqs)
 {
-	hv_pci_vec_irq_free(domain, virq, nr_irqs, nr_irqs);
+	struct irq_data *d = irq_domain_get_irq_data(domain, virq);
+
+	hv_pci_vec_irq_free(domain, virq, d->hwirq, nr_irqs, nr_irqs);
 }
 
 static int hv_pci_vec_alloc_device_irq(struct irq_domain *domain,
@@ -851,7 +854,11 @@ static int hv_pci_vec_irq_gic_domain_alloc(struct irq_domain *domain,
 	 */
 	d = irq_domain_get_irq_data(domain->parent, virq);
 
-	return d->chip->irq_set_type(d, IRQ_TYPE_EDGE_RISING);
+	ret = d->chip->irq_set_type(d, IRQ_TYPE_EDGE_RISING);
+	if (ret)
+		irq_domain_free_irqs_parent(domain, virq, 1);
+
+	return ret;
 }
 
 static int hv_pci_vec_irq_domain_alloc(struct irq_domain *domain,
@@ -870,7 +877,7 @@ static int hv_pci_vec_irq_domain_alloc(struct irq_domain *domain,
 		ret = hv_pci_vec_irq_gic_domain_alloc(domain, virq + i,
 						      hwirq + i);
 		if (ret) {
-			hv_pci_vec_irq_free(domain, virq, nr_irqs, i);
+			hv_pci_vec_irq_free(domain, virq, hwirq, nr_irqs, i);
 			return ret;
 		}
 
-- 
2.56.1.987.g2ec0ab4260-goog

