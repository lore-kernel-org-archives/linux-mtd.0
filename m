Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0070360A262C
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 22:11:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YptLdUM4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R0VnWbld
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8mjvsdk76g3mdRem1pcCW0Gp+5bGLMEpzaBT/jyoYUM=; b=YptLdUM4UAa+1NAEzKsMRcg1Ku
	KbXW9rwRc6woLpkRrcXxJf6DCigQn7o2zUYU6HQwWwF/TfIR+dVGE8W4gsNIZ+oRYtC8hOZUPDLvK
	9IiQSHDWQh67prHF/gnyH+aetH8fKHdlfS5Uw7XVr5NDeD8RM4K3aOQeq9Nja1fEo8V96iuE3VFnh
	lIaUk0OdvlmZhlCfT0a2r5toC7WB5+yhn655MuAe7Jzl2G0M349XrClEaXQuq+fUthu14Tqkej/Kt
	ntkrU2gNdq9Z2CcnXSf83SJ7K06LrZ96TCh5BqvKvaCq+W56qssTYcQWxV1g5QrZwn37Vmu4v58tp
	u4o2+PnQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagvW-00000007bQd-3vhF;
	Mon, 07 Dec 2026 22:11:18 +0000
Received: from mail-oo1-xc33.google.com ([2607:f8b0:4864:20::c33])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagvT-00000007bP0-3kMJ
	for linux-mtd@lists.infradead.org;
	Mon, 07 Dec 2026 22:11:17 +0000
Received: by mail-oo1-xc33.google.com with SMTP id 006d021491bc7-71ae5389c00so2380964eaf.2
        for <linux-mtd@lists.infradead.org>; Mon, 07 Dec 2026 14:11:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796681475; x=1797286275; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tk8fnKhGlk6CwHJzxlr29axS5Jxgu0Mrc1+RKqyS+2k=;
        b=R0VnWbldER/svcVm5xVL1SOl6fbFG9llPvKrjckkwz6jkKFf5NjvxhtPsMkSJ8g9cR
         t3cNA/zPvPxvxIVchP3t6QglxEebQWvBuDAGjujWycpMEZFVJ3A7sNx/sGM3wj8hUESD
         dCddIpjZJVQeiXqjBsUqCnZCi9MZPTgGlqLj3nkaf+Qc92zhlfbiHz4MHHR7qhBWNa2/
         1o6RD2w4OLhyb4d8gAjjDtJSm9aAE2TMVbjzL1xhPzBAwnTLiRkWsa5PxLI+9am5HvVD
         c4PXO028Cs3PgAIZ9AoJYo/hPB5Bl2NdA9AcIzW5aPHmaiwmOIjC2cmzmQm8m9546Hxw
         AG+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681475; x=1797286275;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tk8fnKhGlk6CwHJzxlr29axS5Jxgu0Mrc1+RKqyS+2k=;
        b=qurBI+CTNLIUMYajBRIPHWaaYqk77pB/9ZNvV+M3uUZBs2q9S5hSi4Z2CjI8Q6TXS+
         rdPic42zAfaMRsGZR3uNjS35S4aRTTV3zAw+c0N1W3mKDT2i4r30QX8JZCXM9nxRNi2M
         glzjjgaBNHarWGyApvp+wPj4WKqd7SVlZFqCJxOc3NQ36dbaqMz77Fangv7Tk9LGD438
         l6nvG6nH7+nsITZRKKag3uFMX1jt6nCJPcfbzypyH49TR/F9vbbCrskhL39KcI0Rjc2B
         JQgCv4jWCu1ZMbfd4KFt8AjVb65SrgFhcfNGKsKB1wtjoMp9710wEhMHmp/+PQSTfeWL
         VlZg==
X-Forwarded-Encrypted: i=1; AL+hErE7Xn9B6KCiy0non3079coF3yc9E3pzOrU3EwhKxWrVvX8F49TOz3Sw8Evj97M1meiPgKVGXNLi20Q=@lists.infradead.org
X-Gm-Message-State: APuU4Z/E1LemvBfkt/wexSgDIvllO4QQTfT65grYiUpHaS6+8Barxu+v
	JpafsCs/2eskJNSKHTRolIf1bMjYliLQPc2thjXX5t181JOMbUNmg63A
X-Gm-Gg: AZFdTZd8vGQXAJfT32Oh02uIx7UcCHF9EeQjSK5IYW0mrzeH1mzu5P/ahAKs+81S/i6
	JUnXfNVlo6/nTM0LVQAtOiOJh8PredAfCQ2qyy+SfHFku09eCPp015DCWXx7rWEfyZs/FUOPUYX
	Htq8muFFYQGrybHZX1EKHkDXD30Wtw0ZGzng+xmG/w/wqr1Vom5mWhpd9EiKX7I3etdcXqSQ0JO
	tjy3gFJxyotdGhwgJGyrs1f7plnXT54UeOw97gjGa/r3m3Vj4nCyQbrAylc4uHT6l0+mIKm6xlG
	szS5XH3OnJHD6deIUS5pi7fjPyDot+f/2ni1+5+PjizqpQZrdS0X21/76P+OgDUz71Cu8Cow7Ca
	gzt5gNN9WDIit8WnFUpISvoCsROKJ2ymwdI3FEC107jxfV7ST6HsXAg3XK9wt/A6nlNRywwyHNY
	qkWHzQADq1AAvnxtN4ymbK+JuF2V7MAe43wrsxgIsJ4QMoUXLhLq0BPaIg/IJbQ+Y2J2cf9DHPe
	tJzgGGnh0SFoI+btVO7+akBkxllnZEeiqVL9/XURsLe801vC84l/qDrAxNiItpmEraA1ba4+v0I
	wJ6DpNm5Clndq4JmZJ+cUoqb0BFqFM+B4ugHUjUabgcWvt6Vb2243607xgb07HBXGsmPHs5qDdw
	fCzo2HsB9eIAzbavT/LYJ9+6AQ+4Z7rHxue9n9jed1JULvB1nJuPYQfy90waYkShxmiFq+eyRou
	OZhUg0O95rPF8PlFEbZKqr70HtxmMP959Fgs0Bw5loqi8grJCQuA7K1wU=
X-Received: by 2002:a05:6820:f003:b0:71b:cd75:ea0b with SMTP id 006d021491bc7-71bf1acf6bdmr9714598eaf.5.1796681475157;
        Mon, 07 Dec 2026 14:11:15 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313e75sm11751763a34.18.2026.12.07.14.11.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:11:14 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 07 Dec 2026 15:11:02 -0700
Subject: [PATCH v4 2/7] nvmem: core: bound sysfs reads to the cell contents
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261207-submit-nvmem-provider-lifetime-v1-v4-2-97f75ffaee6d@gmail.com>
References: <20261207-submit-nvmem-provider-lifetime-v1-v4-0-97f75ffaee6d@gmail.com>
In-Reply-To: <20261207-submit-nvmem-provider-lifetime-v1-v4-0-97f75ffaee6d@gmail.com>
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
X-CRM114-CacheID: sfid-20261207_141115_947041_C862E1EE 
X-CRM114-Status: GOOD (  13.35  )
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
index 6f51805deced..fa00a03f6534 100644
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
