Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F298606A698
	for <linux-mtd@archiver.kernel.org>; Sat, 19 Dec 2026 22:54:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rXboTzkv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IVqmSRMe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tvhEMX1tIFtvw/XNGoa3opAV97JFg6siORUyIjHCkaY=; b=rXboTzkvuP6M7vS3TxqCdntwXL
	FgoBcjuMfysS7CVskT4ss/5AevWmRQcwZ9elVt8gPkXsnQaTp/wO6FGNCafKv6O988MqetlBhN6OB
	CdjZow7CN1v5fUxeSXzAyhmWDrCM+bJ7nqw9q3gX+Zk3hQsb7qfjcw/rvoweIeiOdBIusngXGM1i3
	E0ZHOm7jia/j0Z3GWupZzB8QyvuOnYZSBCH9hbTS1jQfEdylUJa6ASFdgFYUpUigLG1ewEDmvnqHz
	ft5KsTeXlhOKeJ8xl5lKAsBdMiJKZTwnrlk3Rs/ohu/T3L9kixkNT/EQLMxTlFFVcPBreOvaLzhMA
	Ux1qF9Pw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf3KI-00000005PTz-46Qc;
	Sat, 19 Dec 2026 22:54:54 +0000
Received: from mail-ot1-x336.google.com ([2607:f8b0:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf3KF-00000005PSm-0TT3
	for linux-mtd@lists.infradead.org;
	Sat, 19 Dec 2026 22:54:52 +0000
Received: by mail-ot1-x336.google.com with SMTP id 46e09a7af769-86448194350so1919497a34.0
        for <linux-mtd@lists.infradead.org>; Sat, 19 Dec 2026 14:54:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720890; x=1798325690; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IdB1RY7XsoqutlzZ3O9OCPu/r6jwtPUoHNVXeo9Hbnk=;
        b=IVqmSRMeFWktgx2mCqzPPD8+V13oFVH/PX0pq4CGPlVmW01ivymAJMZInRCwgOQf/v
         TrwXt3Je+wtgX1mC5CLbrSZhDIQTCqw9At7iuKESCz8bjJwhymEcMMXoE97Qe4XvP2of
         fBScNLxI/1d4ceY5ie4o2i0x/M9e8+uwGcr+e1XHocHkrkFJgCV43f4PzZqxhlwUG5M+
         Dvo/q/GOLf21oybzoSQ+gs59Xd8vZqqh6cNn2swdus9f/od6PTz/s/ucNHSCevlSzrkf
         XIRiyLQHIZ9hxo4J2rf+M7oGvOTRrwyZmxojUyBXDy8cqwE34cGDMc9IrvJPBnelLLOh
         Irkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720890; x=1798325690;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IdB1RY7XsoqutlzZ3O9OCPu/r6jwtPUoHNVXeo9Hbnk=;
        b=jtQdD2ux6MGE4EIoVAxwq5SwerpKkx8bc4kmZoppGNiB/LUxB8NhXGZWOtDSfVkHu+
         nnGT6IAyGDCDuwBBl16Vn3iSURdQZlF/dfMVcW4u7YXPoQwV5Hv44dXQjCIiGdyemP/D
         IoGNLTAqCfu+NHho15JyKhVWbTA//jzwuCQpm0Tk7Lk64SaSThqiSMst6/Wu/fgCNzxF
         YVuF3n5O7utp0HkVIRTHAuTlXLhaKNxmQep4DH2z+fx6DJ/tzqWJJ8IdEARaxqJcAtwn
         eZQhkIB5pANER552P9Yll/pRG/Buv3KYk5V40BrIMQJnc5TCK5BduBSKyRj3SfSGxx5I
         QEXQ==
X-Forwarded-Encrypted: i=1; AL+hErE+1oFU3zOyRGMwpPqRuKwNnDuWKOFSq8FFLs3WNMT60WY9yu1u09wosfQptoA1PROkihsc5fH6njU=@lists.infradead.org
X-Gm-Message-State: AB4q+uEZkoYFYl/4gdJaCsmsskacnbp/ELO8+BA50CXQ/2zmtg3KVSZ4
	Zq4xqjDQIV3zpFRVit/dOUkl2EzjMK5gP/QAEBFsqksnaxaGWHUYDIHc
X-Gm-Gg: AZFdTZf9uaZqPDbx301sa+04pxkuYXGYIutlU93dcl9bgRP7wIZGWi9rQn9aZWCDp+2
	9fhSvvRjMUxy4MO8giUh14bAIrTd49/tNDiwJvLvqstsFUNymjQoytSUouE9x/YZU0oxgTgYVrW
	60KiPsvFPrQFMS5CM1v02i560PHX65IID3yAE7y9MauvEZYZbFI0VzBczqWCs9wqEEQOORJxfRR
	XaO9tDvnYBJQP6k9JHlotcLHJthxXYQ8/kadnDGwqJqqJSaHOAfk19zrZm2CaID5JgP1c+lHWIP
	85Z/K9kr2OwE1zA/2L/V/JMIOfreGlL+fjeW0sXUOslPmNaTRMt6P9lRMXYBF6+izS+Wak44YGJ
	VSzPZ3lVuzeDiltJ/w9Ph5g0iruL8QeQHsWfiFAL716TV91DDoqkBfKG8fukDHVIKd488bDqieo
	bBXgcW8oRNVCtr6CoRzyCr959VkDUIvPzZ5ePoa5+MChCitKhbB38tAspbayL/LcJi6F2GuigES
	lJchGnWoPc2unGI0in5IN3O3k4bTAgp/Avc6Q2fAP/O9TQ05KNz1/7ykax2QenV6Rqau0HqV+qI
	3FLdJZJ3Zs732Lw5kVNyeghxd/0Qv0MhLbDrCa6dpMiZBu3yrFOMxaWR2h8D9u878tkv14dmKyU
	uKPI4OUO7x595R6vRhSssCq4lI1sS/WgDguUjm+c2yMp+4A6LYEvNm6j3HxSxiHhBycbxR/BBq6
	csQPEj0tTOND+vfkxoBBKtTUxiTrHEx5nifHuLvO8O/fJLYyR9CFVHUFtq7aAI174jDYK2Zu9sE
	4Q=
X-Received: by 2002:a05:6830:640d:b0:862:c9e8:5776 with SMTP id 46e09a7af769-8664ba69edbmr2341922a34.9.1797720890043;
        Sat, 19 Dec 2026 14:54:50 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664cfffe76sm3278501a34.3.2026.12.19.14.54.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:54:49 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:54:41 -0700
Subject: [PATCH v8 1/6] nvmem: disconnect published devices before
 registration rollback
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261219-submit-nvmem-provider-lifetime-v1-v8-1-fefead5f6833@gmail.com>
References: <20261219-submit-nvmem-provider-lifetime-v1-v8-0-fefead5f6833@gmail.com>
In-Reply-To: <20261219-submit-nvmem-provider-lifetime-v1-v8-0-fefead5f6833@gmail.com>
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
X-CRM114-CacheID: sfid-20261219_145451_167161_64818D77 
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
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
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
