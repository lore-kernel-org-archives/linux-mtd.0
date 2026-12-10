Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C487606A69B
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 10:37:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VSh9xZIA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tBx4SOQ5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fx28GmofOI3vLUK2qdGp9GAmxbcdb8zq6SD2pIuvtlQ=; b=VSh9xZIArzK4D44dEeIQHoaEuF
	mOZOAbcL5kOp4zXePibuPBKcNNliVcCa4f78ljkXPO9oRafm/Ty057cgfm7C08tIPBYYUUety4Caw
	P7DL5SYxHPyOErSixGmEZoQyhYBL2nR7Mxe879fZVTbNUl0kmO0WWtr1z2wV3PzOwkYARiX/hHfCi
	dI96Pe0uGEDApZ7UczAkNJc+YY3irDpo7gM1cLPyQXX6rDhK9M2OhpTOCKVAR1xALcnyjHnwfEIai
	KMw2p3+VaxTw6zqjZEY83asddFC0jnQdHQbhHFKhEIWtdsPAkm6nvVkDuwSZ9YFgNGtEko1RtFD1w
	MqUhZi5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbX3-0000000EaZc-3C7n;
	Thu, 10 Dec 2026 10:37:49 +0000
Received: from mail-ot1-x329.google.com ([2607:f8b0:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbWz-0000000EaWc-1wQP
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 10:37:47 +0000
Received: by mail-ot1-x329.google.com with SMTP id 46e09a7af769-86443cedf93so681162a34.0
        for <linux-mtd@lists.infradead.org>; Thu, 10 Dec 2026 02:37:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796899064; x=1797503864; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y4qaFZ/aaOI63ak0SRsMrju3L4yLb77qt7eNX4fBqlk=;
        b=tBx4SOQ504VewwRXvUvKK2L3/z4wJ53ySK32ezWWr7c5nWXanh+m+eiS8uPetod/dK
         u1phL7/TATIycc92pukbpec8GOJ4sqgiSsU5gOFvRGZiUTWT8jF7sOHArxb36RC8+AN3
         XXcCwzsFB3AQdVjO0HFqKoy34KOKjeucn9M1Q8B3kD1DIbD5Rrx2UPhFCsZVMAuZFCyq
         7bfsE5QlG1lHoxw7FnB60RHmUTfZyAnqR4UJTHounlEUDMq0Ft7Q9W0t2bRnm31dUChG
         jXh28nJ9SUx25raD/yZiJI6aQexQlRFe7O0v9f73MEIMLfsVplLC5NLXmeD/scDOAS5X
         bNwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796899064; x=1797503864;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y4qaFZ/aaOI63ak0SRsMrju3L4yLb77qt7eNX4fBqlk=;
        b=AN+9OQjIMILf7k5XPsONUFaa5gmTLDu3Ak6BO7n7pCNFgDimzWf80/z8nTk6w28vb8
         qZbA/deHvpQt3udwkMdLkWntrvZ4VnjKyi4e0IYTKzOSl5YZzlhTyP+1SU/3D7TgqHz2
         iWdecHtJb6HXWtAKk0vbQ0T4RrBdsSrltF/rRFWA34owIckaG4e/UIEPhc43WQLxiPUe
         fzBJvtQneGvcLYa2pA42NXwA/Y/9uVLlBLibaaWsZfQm5yp0Md3hjfJ8dy1rrPEyogrn
         lCkPmynyd6NJjPEcUhKLQtmYK3FVivzXBqU0LJbZkQSjHGsWRvti80rVJK5JsZVA0CQd
         5H1A==
X-Forwarded-Encrypted: i=1; AL+hErEXsdPbLtfea2ewfV5AWKihxU6Ila6l6f6rEscYpdJvZoFCXyN6s90+Wf826ITgFAqMRMhTWTvF1W8=@lists.infradead.org
X-Gm-Message-State: APuU4Z9eZhf/PY/bWhLs6nz+ke0RJPYKzWJ5aRaaRoCjkerIOq0yNQXG
	+8jfTUov1FNXjswItWBXbtYVoG58HH6whIDH7eEBfq2g1usqAbTayQkV
X-Gm-Gg: AZFdTZfxBDkr/kz9Q2Sn0YyIgvvHKr04gISql0LQDKgylJuCPZ+dKnr3hOqPcww9vik
	AGcJyxZ1Audb1j8bCIqiz8qsOPsl2R0IWG457oj0LgnrjaGptiyOMx8Ofcojezw3+qvu/IZJkpI
	kt1f9B0og5V6p1EArl2gWZEdAoXBbw+ZscYuPE0DYGlUm2z4twOKlZ8aLEGPgnMGW5y2rMWECiR
	RdVSKUlyL4OdRiBoeI+Yoc10Qzr8AHpwsfS2r/Dgb4bX034oJO6ClJyPlJDxpO1JcK0juV65bkU
	Qz0i/bwdoBjMoBHNj7C1eLNHzh/HWfiqg2PfLaBH4coaZCq8TXYTsb4Cz3B00TsXm9Hbvgvoq4b
	mJm3DR18G+qaWua6zUW0acgRrzYryVYfjXS+hz0V63cDCiJdRWdmEEs0hP0MgoyoZKZEyJnWj2D
	xo65Phmsfi8BC9D0fCMUVbx2pQi3N1Rt3dEEGOjpHJfUkSP45HRRrQ9tAuCIX/fe0U7KgVQ6KtO
	DyupTKQoAD6I6tRwJLhS8IN6yhV8xgf1QReO2GjB5Q33Q3BLyRBmiaXr3OZktal0P9mtQUiHPGY
	GxQvLR0TZQbTXQt5dkjDQvLHgVaFTmwM3j40xUVteBJDBoSTKa4ajchtMZUXxrUhmjd/ufv0LUB
	BnmiaQaFgy0iGWRX4OjyfhRPOIQ7rQviIgj2ut1MXTMCrQ44mfyX4XcZfzzwiA/raiSTh3Z5aoW
	ZGDdz+0NcMIudFwMR8eV6ILK4gfsGrMFZqyYqt1fpEg5bq2+h50ZWMuUf1swzQVQWQMPGA60Fk8
	hY=
X-Received: by 2002:a05:6830:2644:b0:863:a0e2:399b with SMTP id 46e09a7af769-8643c1c11d0mr4540358a34.8.1796899064383;
        Thu, 10 Dec 2026 02:37:44 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86450c4c6cesm1270269a34.6.2026.12.10.02.37.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:37:43 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 03:37:36 -0700
Subject: [PATCH v5 2/7] nvmem: core: bound sysfs reads to the cell contents
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261210-submit-nvmem-provider-lifetime-v1-v5-2-6cf034d74f35@gmail.com>
References: <20261210-submit-nvmem-provider-lifetime-v1-v5-0-6cf034d74f35@gmail.com>
In-Reply-To: <20261210-submit-nvmem-provider-lifetime-v1-v5-0-6cf034d74f35@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, 
 Michael Walle <mwalle@kernel.org>, 
 =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>, 
 Michael Walle <michael@walle.cc>, Linus Walleij <linusw@kernel.org>, 
 Khouloud Touil <ktouil@baylibre.com>, Bartosz Golaszewski <brgl@kernel.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Paul Cercueil <paul@crapouillou.net>, linux-kernel@vger.kernel.org, 
 linux-mtd@lists.infradead.org, James Hilliard <james.hilliard1@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_023745_509282_486A162E 
X-CRM114-Status: GOOD (  13.18  )
X-Spam-Score: -1.9 (-)
X-BeenThere: linux-mtd@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux MTD discussion mailing list <linux-mtd.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mtd/>
List-Post: <mailto:linux-mtd@lists.infradead.org>
List-Help: <mailto:linux-mtd-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mtd>,
 <mailto:linux-mtd-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A U-Boot environment variable with an empty value can expose a
zero-length NVMEM cell. For a binary attribute with size zero, sysfs
leaves the read bounds to the driver. At a nonzero offset the cell
reader subtracts the offset from zero and can copy beyond the buffer
instead of returning EOF.

Use memory_read_from_buffer() to check the offset before subtracting it
and limit each read to the remaining bytes. Return EOF for an empty
cell without reading the provider.

Fixes: 0331c611949f ("nvmem: core: Expose cells through sysfs")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/nvmem/core.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index 0ac27a13b43e..df1dbfc6d08c 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -20,6 +20,7 @@
 #include <linux/gpio/consumer.h>
 #include <linux/of.h>
 #include <linux/slab.h>
+#include <linux/string.h>
 
 #include "internals.h"
 
@@ -369,8 +370,12 @@ static ssize_t nvmem_cell_attr_read(struct file *filp, struct kobject *kobj,
 {
 	struct nvmem_cell_entry *entry;
 	struct nvmem_cell *cell = NULL;
-	size_t cell_sz, read_len;
+	size_t cell_sz;
 	void *content;
+	ssize_t ret;
+
+	if (!attr->size)
+		return 0;
 
 	entry = attr->private;
 	cell = nvmem_create_cell(entry, entry->name, 0);
@@ -382,19 +387,18 @@ static ssize_t nvmem_cell_attr_read(struct file *filp, struct kobject *kobj,
 
 	content = nvmem_cell_read(cell, &cell_sz);
 	if (IS_ERR(content)) {
-		read_len = PTR_ERR(content);
+		ret = PTR_ERR(content);
 		goto destroy_cell;
 	}
 
-	read_len = min_t(unsigned int, cell_sz - pos, count);
-	memcpy(buf, content + pos, read_len);
+	ret = memory_read_from_buffer(buf, count, &pos, content, cell_sz);
 	kfree(content);
 
 destroy_cell:
 	kfree_const(cell->id);
 	kfree(cell);
 
-	return read_len;
+	return ret;
 }
 
 /* default read/write permissions */

-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
