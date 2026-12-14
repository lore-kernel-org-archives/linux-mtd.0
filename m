Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1301A60A2612
	for <linux-mtd@archiver.kernel.org>; Mon, 14 Dec 2026 10:15:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=14zAeeiD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cCYLsahS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fx28GmofOI3vLUK2qdGp9GAmxbcdb8zq6SD2pIuvtlQ=; b=14zAeeiDit4vv420mKqkSw8urm
	tDGQ3KDYU/l34LYSGyYwW2MS41F6ozq+SItcMxapvtPtR7j1RsDITxOkkLtwuu3zBjJuQ3ckexmgx
	8AR/lBaHGLMB3bTkhobStSbNbElKko7H13Rgrg81Z7VeTrv8LQUqN7RsPVKfpDDZQq3N6ytxRFj37
	5ry7PNYIWtCVGWbtn2e0s8l+M8eEXd0/ou0QdfXsCgIx41VuZO9FtTU9A2as0YeTBpaAdELP8mLXS
	lnfsmuepD06Xzjzp6cjtgaAkpB0JfzbJkzULGYFQ6XYbLlcECWqoHpEfwVhZFXFfxCVZQDWBXLP7Y
	7354/dGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd35C-000000074Vt-2uvq;
	Mon, 14 Dec 2026 10:15:02 +0000
Received: from mail-ot1-x32f.google.com ([2607:f8b0:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd359-000000074Rw-1frk
	for linux-mtd@lists.infradead.org;
	Mon, 14 Dec 2026 10:15:00 +0000
Received: by mail-ot1-x32f.google.com with SMTP id 46e09a7af769-864199c81d2so1734282a34.0
        for <linux-mtd@lists.infradead.org>; Mon, 14 Dec 2026 02:14:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797243298; x=1797848098; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y4qaFZ/aaOI63ak0SRsMrju3L4yLb77qt7eNX4fBqlk=;
        b=cCYLsahStZAA/vBZnAW5m55adPnLkXDE5mQwkj6QaMDzPMpNw+NC3Gcj/XC1N6FLOk
         rqEKPWkXnoBtW/vdRwNt7vkF4kaST339nFLypd9zb+e+K0RlCiV9nWN7Wjl3bfa0obbK
         pRbq+yB5wJwaIR3cv1bVbIDkk9Q+v8ZRb9HLUytfYmS+4mhJe69sreRJ6bI6ZVzbS6FI
         jzuDK6rYPrS10mRY+6jzQoqrDxpZihj4NbfF8Yhupa0Gajq4NMTQ0yeprwssd2/8MBU8
         Yv9jBp4bG4iV6Dp04syHr6G0uHOoeuOSKZHucmP2hDUpUT/SoQ2QIt08OJnlysJWnrBH
         K/gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797243298; x=1797848098;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y4qaFZ/aaOI63ak0SRsMrju3L4yLb77qt7eNX4fBqlk=;
        b=jQdQo5YuXDFb0CIw+FS899ppGmtWgxW9Ae8qNqzvQ0xnoy2iHO/l+reMedQgEg/VOB
         bSefb3Qng6slKumE0GzJlzvwNYwfBlME1AWEBeZ3Msj3ImDFUK+rb3pkZnJkYGIovVsv
         mg/x8EeThpAjgO00fzIQvs/KW0WWoxqj5Hd93PZ6vw198i4JZe0aGwEudKUFNUJa5um8
         jHRBgRBOxTpGCfM18EMQTpYmYgSHuSmEM4k84RGtcZhNsuSe94R+i7U9iqrIi/AKRS6v
         q4jPsIy9qKM943VsVngmk1bigHDJdiYQflVY6TYV/86oI6CSEh2XR24fx5Zwsc55QLKl
         c4kg==
X-Forwarded-Encrypted: i=1; AL+hErEvi/S0vnmy28TdzYyoRYzxAKyYd8vKzVX6q4fI+csxA9zbqCtfC/XHgfSKgK808JnKheYtly0x4VE=@lists.infradead.org
X-Gm-Message-State: APuU4Z+LQiUeS5pLPuhXZs0kEvHCdvANGpFY54GKBmgmz1353Q87BQVC
	Q9aK2NvgfHozoNFMqUIbcL70CiP4MXJrBbB1yLBdi0cjLxw+1fRyfz3G
X-Gm-Gg: AZFdTZdXjO1SC2lqvwSX0NIHeWrY5lT8RwCL7HR6ZxgsI0Y9AirCz/q+vorl2d5njAr
	1nUkL9EongAZQS1Wq0i5fqyq5hvB0nEzFsERyG1pvNDnLtLM77YMHXLYBxu3lSLCm9niiXge7nK
	9ZN6VnSCVEhl1qbOm/9QQ7JclUPdIVnQ+Ycp+hLHk764AxiKQa8vs2j23T21axhyJJYWg+hs6+6
	7Ko2t/7Ln9tAu8rbmFA4dMfTMr1QpBkKDNgI9Ef/02IPkt3sP3xXZPuCseTr60qJ001bpYNBOaa
	8YU4PU9c2ATe5jSI9v7dwCFoTFI5ujKfs0x77cNPvV6GrFHJ96Gt5eZDqWgK84JSY4WZjSEyPlM
	3T3bvC2TVyi03rVfTRYPRaXByv7/+c795c58qdGF6396ZhbtjCIGWYTY9wg8LxvIdwO/6hvTFBd
	nC0mGL7FLC8/He6awyuAvYQcB9vM5M1PSvVWnvWqkI+hrGRfUFvv0Hcke3g5qmTvREzYVYuovCF
	xaC7nVAqvh1J6OowMuiOaSIS/Bc3u5T3fO2ZCEtnkl5uYm7MK0l7PcrpoEI+GxUmdZajYnvxfgt
	ItNNp35MRIKP5pyixOkjRcVEdSsW9msdUUeOqTFBm/L9szgLeEkMvQSkJbthnSXl4YzMX5+ht9D
	cMacFH3IpDPCyXor8Om+hiuOHnrQLJAl8P+UaEDC1WcAGtDwVhdnJZ/GTmkS9o+IM3Q/njDwgCo
	hqvbvvKSyVed02FMDblINN+rhrXCaFyNMQIsAcnje3JUCAwfmMMaGKv9mL0XiuefPI8btjfZrBm
	KDj
X-Received: by 2002:a05:6830:4ac5:b0:864:4f17:868b with SMTP id 46e09a7af769-86474e5d2c5mr6633585a34.1.1797243298325;
        Mon, 14 Dec 2026 02:14:58 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd383bbsm4999495a34.11.2026.12.14.02.14.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:14:57 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 03:14:49 -0700
Subject: [PATCH v6 2/7] nvmem: core: bound sysfs reads to the cell contents
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261214-submit-nvmem-provider-lifetime-v1-v6-2-6d0b64fc971f@gmail.com>
References: <20261214-submit-nvmem-provider-lifetime-v1-v6-0-6d0b64fc971f@gmail.com>
In-Reply-To: <20261214-submit-nvmem-provider-lifetime-v1-v6-0-6d0b64fc971f@gmail.com>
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
X-CRM114-CacheID: sfid-20261214_021459_454739_30B6BBEA 
X-CRM114-Status: GOOD (  13.19  )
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
