Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 967DC606A68C
	for <linux-mtd@archiver.kernel.org>; Wed, 16 Dec 2026 00:50:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uUFi8eiP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EEsohX/U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=akS5eA8cs3UY4iAGj+gEn/lLFY2QkD3GWtnx0msyssY=; b=uUFi8eiPH1LqyQq5N17t8XeQZN
	BAxVt/27uWUtD63jPAZIayOpMlbGETaaaSQZljxfl87pHl9MYZzF1oy4N/wmAJL24lxG/0bR7rsBl
	BRf6+S5euJcln7428BD3blpWWW2yXx+7BZ2HBgJz5NtVre5jcVacpxnD+n0SaY7N0eQuB6LEiCknn
	E3r81GvalK3MAkg9GVmZe2d9tUuwUS02mrr6cRKDwNfBGReZcNz/oSGT0szfv1cI3+ZfOUJP6J90x
	zxd4Hi+vv4K5MCLtUgL+DLA6AbJVSrQw+7jt2Zkvm7KnbpPy/ttnpZ56jSdDFm42mK2hEgdHQRY/D
	l+7wT+Ig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddDi-0000000ByJF-3VsV;
	Wed, 16 Dec 2026 00:50:14 +0000
Received: from mail-oa1-x36.google.com ([2001:4860:4864:20::36])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddDf-0000000ByH3-2HZH
	for linux-mtd@lists.infradead.org;
	Wed, 16 Dec 2026 00:50:12 +0000
Received: by mail-oa1-x36.google.com with SMTP id 586e51a60fabf-4932b13c4ccso896952fac.3
        for <linux-mtd@lists.infradead.org>; Tue, 15 Dec 2026 16:50:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797382210; x=1797987010; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4x8HLdPfdPXEtxqLWRdgng3u74MfcmROOQqCJhV5u6A=;
        b=EEsohX/U+mFLIiV7o9QqkFf4g6hZER8tyG2z1/ZdXejh/plo2u3vDRg/uC/0QLVGXc
         EC+0GwTwvVOR2Vj+bwa7HN5POGmmGEUMT2RVLh4wjx+pPbZqfWsW0YvoA48QS2HlSc++
         xFXsu7OK3mifNkVeQVXYPEsa5InU9HDJjZ6KXBUgRwbA+jN7w1ZljICOl2p/u6ZJghod
         pBapN3WOJCkRkGkQwao1pl7ZGnOHo8RF9DI19LCCfZ70oYPbJ/udw+NdWIh71jwv9SDd
         Yfd9YyUkhq3bJ/Ajz+GAzwy1SeavcGEBKxdaE8RDMelEirydbZ4zenrkmN5DKsJ8O/ka
         A05g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797382210; x=1797987010;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4x8HLdPfdPXEtxqLWRdgng3u74MfcmROOQqCJhV5u6A=;
        b=CqY+USkxzu7yaJXjCMKrRIzFcVAun7bugrTwZ86Oze0aeoltIcBpvzWysJFt5FIlIO
         pIIHUmJ1IbsdppVn7EzkCnGE8/f+glpXRTmwXuOXI48VSq7UvGyP6BePHX5X10kmjVwH
         wbl8J5+JRDMntR898dGi64Cfiq0oTX46hV3jgCupZR8LzfrFXY6TdzH6ZLbalFR3zLAA
         EXYl+FYfw6ASWOWzXIFK6js2lRcHDCs6d81GsmAZquTJu9G8OtzDL50pO4VuoWkwSS4b
         1vwi9l/zZVfWSOBVt74eI0n5ZUj2q+9NcnoKroNGGLJDAS2NYeFy6s5a/7bGPNHxu61a
         dK4Q==
X-Forwarded-Encrypted: i=1; AL+hErGvwLtBFFphCMjJv6Wi0CDRxJRy+A+9pX1Wff6hGhzikZrHfG0swqtgvJkNsGsHEEyu1ISu4hGtGNc=@lists.infradead.org
X-Gm-Message-State: AB4q+uEOeh7R7WqupgvLKdvJBd8YbWYsurIX/o1ZbmPUsiEYGKW6VmAh
	C9c0d/KXu9juqKnCy9zpv9zIeptqTPovwcd+jjVqm7w8iDFFUeoHDtni
X-Gm-Gg: AZFdTZeG99ItgdZGH0ZO9KnG49rT2pNo70qbEOSYaHUucEs+9uHAWEj8OqmiUriu2dv
	DUBdGDuVefh1/ofe9/OVZUnVq/6qIqNCiU0xiiZi3M4izTTx0O/6nBeqq7tu9JkePEQ96dlOgmj
	VS/1FzOKdSAdtXyKb8Dd8FanXL+I6kKoWMEpZ+BQ++FDNy9khs12SYMGQgnM75Q1bXg+gVBWH4w
	v68sXss5igv7cDwnpGb88oqZbdz8AKhwrFf/PWr14huu0nkFCDycptHMdZoIwZL3H+Ac3Mut18g
	VKk67VzoiuM3U6Q5G2tWZVF2KjByKHb/eyoKEaZ4BsqkfXXf7N/NC1t+lcgCRfh+dY9+5y37etU
	yd9p620AksIpv3ZD5iIWiLXMxo7DXeY4hYoOi4tgQEB2bw11YeC4+f2wkwtguAZy/ny4XQk2xoI
	ROaaj9Lslh0pxR/WH1mTFYXIoaI7asIIPBgHufhW/Ca8LulVrI4pkmkx+EfLRgt+G5mfFVuhrfw
	t/bafuHuyFrb9J3Eq3QeUEb6LNN6PVqr2jZi2YgUmaEMs+Yn3Bx6cBUiMNshhPV9ftyQ77BstYs
	zrgpXkaC4yCOtdDqMxQeHMRru6r0fHwBgL3h7eJ24ZOCPFh0bIsZ2NKovDEgfaWU3nrxNxkkpq9
	OLol1qA6x5UtcJOJa9px7usCOgPQhXYf04JqYnK+P9ZL3oWfJRz3rmbcVFrrRULipTXdijuqwQM
	QbZV59IV//0v1bLr0hyLcN+zv2f14BvfVdu5hY76Nj6K3f6AipMNZdGjZS9JWSW8lSpRO2mp+Bz
	NHY
X-Received: by 2002:a05:6870:288f:b0:4d3:723b:72e4 with SMTP id 586e51a60fabf-50925e83181mr783627fac.62.1797382210472;
        Tue, 15 Dec 2026 16:50:10 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506bc013686sm3045723fac.11.2026.12.15.16.50.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:50:09 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:50:02 -0700
Subject: [PATCH v7 1/6] nvmem: disconnect published devices before
 registration rollback
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261215-submit-nvmem-provider-lifetime-v1-v7-1-091482ce6831@gmail.com>
References: <20261215-submit-nvmem-provider-lifetime-v1-v7-0-091482ce6831@gmail.com>
In-Reply-To: <20261215-submit-nvmem-provider-lifetime-v1-v7-0-091482ce6831@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, 
 Michael Walle <mwalle@kernel.org>, 
 =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>, 
 Michael Walle <michael@walle.cc>, Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Paul Cercueil <paul@crapouillou.net>, linux-kernel@vger.kernel.org, 
 linux-mtd@lists.infradead.org, James Hilliard <james.hilliard1@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_165011_645631_205806AD 
X-CRM114-Status: GOOD (  16.28  )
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

A consumer can acquire an NVMEM device as soon as device_add()
succeeds. If sysfs setup then fails, registration can tear down the
layout while a cell read is still running its post-processing callback.
Normal unregister disconnects the provider and drains I/O first.

Use the unregister path if layout or sysfs setup fails after the device
has been published. Clear the layout pointer if adding the layout
device failed, and send a removal notification only if registration
sent the matching add event.

Draining I/O protects callbacks in progress. It does not pin the layout
device for a consumer that releases a retained cell after unbind.

Fixes: fc29fd821d9a ("nvmem: core: Rework layouts to become regular devices")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/nvmem/core.c           | 21 ++++++++++++---------
 drivers/nvmem/layouts.c        |  1 +
 include/linux/nvmem-provider.h |  3 +++
 3 files changed, 16 insertions(+), 9 deletions(-)

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index 0da4c509ad40..a6b558f22231 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -26,6 +26,7 @@
 #define to_nvmem_device(d) container_of(d, struct nvmem_device, dev)
 
 #define FLAG_COMPAT		BIT(0)
+#define FLAG_REGISTERED		BIT(1)
 struct nvmem_cell_entry {
 	const char		*name;
 	int			offset;
@@ -1100,7 +1101,7 @@ struct nvmem_device *nvmem_register(const struct nvmem_config *config)
 
 	rval = nvmem_populate_layout(nvmem);
 	if (rval)
-		goto err_remove_dev;
+		goto err_unregister;
 
 	/* If the device has WP GPIO, default to read-only */
 	if (nvmem->wp_gpio)
@@ -1109,19 +1110,17 @@ struct nvmem_device *nvmem_register(const struct nvmem_config *config)
 #ifdef CONFIG_NVMEM_SYSFS
 	rval = nvmem_populate_sysfs_cells(nvmem);
 	if (rval)
-		goto err_destroy_layout;
+		goto err_unregister;
 #endif
 
+	nvmem->flags |= FLAG_REGISTERED;
 	srcu_notifier_call_chain(&nvmem_notifier, NVMEM_ADD, nvmem);
 
 	return nvmem;
 
-#ifdef CONFIG_NVMEM_SYSFS
-err_destroy_layout:
-	nvmem_destroy_layout(nvmem);
-#endif
-err_remove_dev:
-	device_del(&nvmem->dev);
+err_unregister:
+	nvmem_unregister(nvmem);
+	return ERR_PTR(rval);
 err_remove_compat:
 	nvmem_sysfs_remove_compat(nvmem);
 err_put_device:
@@ -1136,6 +1135,9 @@ EXPORT_SYMBOL_GPL(nvmem_register);
  * nvmem_unregister() - Unregister previously registered nvmem device
  *
  * @nvmem: Pointer to previously registered nvmem device.
+ *
+ * Disconnect the provider and wait for in-flight I/O, including cell
+ * post-processing, to finish before tearing down the layout.
  */
 void nvmem_unregister(struct nvmem_device *nvmem)
 {
@@ -1143,7 +1145,8 @@ void nvmem_unregister(struct nvmem_device *nvmem)
 		return;
 
 	nvmem_disconnect(nvmem);
-	srcu_notifier_call_chain(&nvmem_notifier, NVMEM_REMOVE, nvmem);
+	if (nvmem->flags & FLAG_REGISTERED)
+		srcu_notifier_call_chain(&nvmem_notifier, NVMEM_REMOVE, nvmem);
 
 	nvmem_sysfs_remove_compat(nvmem);
 	nvmem_destroy_layout(nvmem);
diff --git a/drivers/nvmem/layouts.c b/drivers/nvmem/layouts.c
index 409909e3244f..74cb4e59760d 100644
--- a/drivers/nvmem/layouts.c
+++ b/drivers/nvmem/layouts.c
@@ -118,6 +118,7 @@ static int nvmem_layout_create_device(struct nvmem_device *nvmem,
 
 	ret = device_add(dev);
 	if (ret) {
+		nvmem->layout = NULL;
 		put_device(dev);
 		return ret;
 	}
diff --git a/include/linux/nvmem-provider.h b/include/linux/nvmem-provider.h
index 6063fe5b7784..dcf4c52b62c6 100644
--- a/include/linux/nvmem-provider.h
+++ b/include/linux/nvmem-provider.h
@@ -107,6 +107,9 @@ struct nvmem_cell_info {
  *
  * Note: Specifying name and setting id to -1 implies a unique device
  * whose name is provided as-is (kept unaltered).
+ *
+ * Provider callbacks and @priv must remain valid until nvmem_unregister()
+ * returns, or until a failed nvmem_register() returns.
  */
 struct nvmem_config {
 	struct device		*dev;

-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
