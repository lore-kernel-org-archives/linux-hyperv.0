Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006514;
	b=FvHcJGzLK51M7vCl9zMjJ0ukuGzRfrGuKF6sE0rJF1ZOCnLLSBNp76YBUbQYQb0w6cY2
	 MMuNUCICbtHmVmZ9Xvlqo1pu1C+vhoYEsfDWpOBmlxtYXuQeoeK6way/eQdfeKLgphtnQ
	 PQ1rDFNRspkx2wxqAn4PeXYHOFnZMBWtO4Va24Y+1RCcpvYiBV8G+98ucoB6EdfjeG0EB
	 7QgMeQFI9ACzP5gj33IE4HsCKnyjxE0JL5AQxpSxwRJMObZXRCZEEuAY4GBs89fSx7To4
	 EwcdCO1qq0i88YZ1ifua/NnXOfb5lpePSN0feP440KPcy2QBZrswBi+iQxwnlIgtILQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006514;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=8EDBwn6rJIKqMJgWqcOJ2si0wZ21gL3BRPQMlDXJt1U=;
	b=TfIX1JSyh1lpkeLWSPwfL4+MCPihvkSooMFrUIIg9smEzGTygggtYRQVkbDMewsq0onJ
	 5JX6uqV9OMZ/lRtTlpj499pQGACIeO1evu4kExaicpF7yjseRqs2ECEUGkQYMSzMVKUtT
	 oNfqBBzoZXMrwKlIsK7oc/7hOC1cgJ+bgcSACspWmNyKH5DxkvKJazpfO0p+EWPaj0XFR
	 DQ+ppIThSChbO+qLf8DCTRxisVR8XWAO5lJrgEQvUiUrNMrLCMkTHZ8KsixsWO8WWOZSG
	 X4bmaMzZt5SNfJ93G1koIPn9hCww1OfDVvSRPLkBlUGX0iEXX9E8DphFNSKoMbw52Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A3SfWnTf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91B67606A32F;
	Fri, 11 Dec 2026 16:28:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A3SfWnTf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 919D81F01563;
	Fri, 11 Dec 2026 16:28:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797006514;
	bh=8EDBwn6rJIKqMJgWqcOJ2si0wZ21gL3BRPQMlDXJt1U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A3SfWnTfXMqIJoYd7dkgUjooY9MNqwtdZsJ2p4Ged96JnffJ2oOd+7uTBgAFRwhFs
	 ba1I/YdVJIoK66PkfYHy+yrewJd/Rkww5lbRU9Ie0pRJnKs2OQ4RmnTnzS0wdnQHaV
	 XWOsLj5DxN08+RifFKETnrveIKEBTzl+IVy0lSng0VXUzEECTuhlmjc3538cl25duK
	 zb5VlW1SFRx8xJGYJOmTq9RuD4a338X7b2mMgupRvujgeLp7YDhsQwQNThDW0LZu4Y
	 i8OfMVUzwYQqs5ZJyIjaEJW+J5aWnpRt2707FyGWGaBrlBMz0+G+1fpVg1fKxzJB7v
	 9A3jk86PnP8Tw==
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
	Sunil Muthuswamy <sunilmut@microsoft.com>,
	Michael Kelley <mhklinux@outlook.com>,
	Marc Zyngier <maz@kernel.org>,
	linux-hyperv@vger.kernel.org,
	linux-pci@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 05/12] PCI: hv: Pass hwirq to hv_pci_vec_irq_free() and unwind parent IRQ on error
Date: Fri, 11 Dec 2026 16:26:14 +0000
Message-ID: <20261211162734.32596-6-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211162734.32596-1-lee@kernel.org>
References: <20261211162734.32596-1-lee@kernel.org>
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
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/pci/controller/pci-hyperv.c | 23 +++++++++++++++--------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/drivers/pci/controller/pci-hyperv.c b/drivers/pci/controller/pci-hyperv.c
index f6e885d97533..8f019e981b3b 100644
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

