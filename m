Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D567E606A32F
	for <linux-mtd@archiver.kernel.org>; Mon, 14 Dec 2026 10:15:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mxrAXFfD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ud0WW7oh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TN7Pg+bH7C8a/VWDjiS93i+CZ0eu49lZuujmmklbsPg=; b=mxrAXFfDilhKPL5F+m9l4rxF+x
	KsLQ1prRAMmKeJAMP3nb1LJs7jWZD8HQizL7v04rZHAo4yP7HdFHOAAh+WYENl8krVskry4ED/rgk
	beUN2gm+/dyNTKfMH2WVeQIozRI6RpZ9kp9vx3S0LC8fo6bOyhJmG+TMdMewlZPv19SUUS32/GrYp
	zqBlVF0GC9ppsWkXRle+r2WXKNyK19pErKXDvONOxo8lN54fZIzXMNubLVgr7OSkmDL8jcbiv6tHO
	f+bdsITiGcq1tVuIUlrgjy0NVB1rHpR8iwTG+XfnWnxL3pRX22SOf8XHbkLfsozunJdS7FdP8Ouhc
	ImPnXOtA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd35A-000000074TH-1gb3;
	Mon, 14 Dec 2026 10:15:00 +0000
Received: from mail-ot1-x32a.google.com ([2607:f8b0:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd358-000000074Qd-0EyD
	for linux-mtd@lists.infradead.org;
	Mon, 14 Dec 2026 10:14:59 +0000
Received: by mail-ot1-x32a.google.com with SMTP id 46e09a7af769-862b98b2e47so1387096a34.2
        for <linux-mtd@lists.infradead.org>; Mon, 14 Dec 2026 02:14:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797243297; x=1797848097; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xansr4tZ8rlEqAgY5GAjFteiMVrDZ0w/XPUKY57mhek=;
        b=Ud0WW7ohEcYY3Ph8aAuffBkhGKGvbzFVBui6Qs1OAoKiaW4dFEkOWpz8Ed0YIp++EL
         6YIKKGrP4clzDmg0vT0qQtF0MAHVm+ACOtISiIniQlV0+J12OieeLtDzIMxRhjWR8dnE
         a2MeApc0IQNxVGWAw4kIjRHAvizLD37GeGm5CwTVJq/rKWbEuE4dO1eBNZE7ZWw4zlar
         R3u25Sbg2D4rwM+BwJytAFFbec2Mk2UjP625jTapDH/y4JKD9TyzOXyFf/2znyOC+FrK
         /y04F7H8jJkR779tcLtKiy1Nc+FXENq2Aq7A6KoV4fV5aCC+/FTDtcfL/qjaBtjhuMpw
         HTCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797243297; x=1797848097;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xansr4tZ8rlEqAgY5GAjFteiMVrDZ0w/XPUKY57mhek=;
        b=yu3V5c+OlcY/tO3k9JEmebbRWh72qMLTSFH4mx0Caui9Mr4SQEkMink946eBf50mGy
         t0oUQGHgN35RnF0pZ9rFjtpnxMKFGKC9SEUwYAYmfzhgJ28Ilb63Yl7OEAemgih4YYmt
         LtIx7RAKJstjRTN+tSsqBSd2Bsej2NO8qUvE0QqFZoRmv30jIk1m5BH0fy9KLOmy78oF
         eI5zV28V6LFE+lOFPlO5pZdMkSfbTrrRbIl5dYBOl9qzKgMtrn9DN3W8BzH46skbJ8bA
         OVREjKTzEMxTICy7KkcQ4QJSs5Lwj9eblWs4OszREcV5R0IhgvoKtw1VeZbg0/QZqk1h
         gRJA==
X-Forwarded-Encrypted: i=1; AL+hErFa2NYlRz47/MWhuqATdne6tEPh9wNvfsX81k1ja12O3JBT8nf3L12pNdQsgCKHVvk/xzcEMk8lqhQ=@lists.infradead.org
X-Gm-Message-State: APuU4Z+48CKfsP/+DmlHphOv0YXqZl/eojagTS8j81dGQFR2/rXeU+ZT
	MpwWrn093MrdUiSnvfo76YNXvd3ykbPOhdj5belE486oyxuv4pbIsTxr
X-Gm-Gg: AZFdTZck+wJgTx56yjAxUTh2TRPNKQ7KforIUJ26Y1M8Za/zLgoJSjTMqJupt+IWVHm
	jKT+GdLcsGdcp5Kc8PYXH/YUa2HyW7qgGYynrM/uI4hASVsvIyteFvonatk+ExRtFudaVAjEKNU
	CPFixCE9+kGsLm7eno0VqtaxIIhy2rDxdppT4coew9XdDV6jmCCy0DC/e5gTNWtt8A8N4ADPln8
	ewSawU0F8yXy97gCGOF4M5uNv3dE3lql+4fDpySEiPSxlA9d2RnutCZuM/BI8Rj9Y6w2NVjCm3v
	jno2wrMDPE2GBRPGli9kKerV89htMBpUNnOV88WEpfMY3Mt0/7BTfFurJHONhwtw4kdDirBuJzW
	Pfgk7FUOX3WVYXKX3MvKeyfLaxab2NdmY63919obM37k5vxZpKviHOV0rAJWeTQDXPtCV2Jt5TL
	0vKn7OSP7CHDK8Tq7PiaENJFvpOR6kYTtVuVjkoBhN2VaJ8+wxGZGwQokAQbAitrQ/quE1ZF7yJ
	d0ktzlcWUw8eNQ8IesDoRp7A/HrdXBDD9t5m9pWt+ce6m8wZQujGrxChkUotiVOzg0DPDVpo/92
	QY9Sl9RIMvS2hby7yBW/pqcjMZJsK0FYjPCVnJK2l01iv65k+AkQ9sDQzwZC3NzpHWgR9IHQ83S
	OOM3SndDDfKJnX4cNit7knfl4Xy/3l+MvJrVs4un0tyAFFiGQyZLlrkVvkAzjUa/DvUw2L3pkir
	KpTyztJLrrVv0vQEk5TjbXiIfjokkRKueP0eD4DLKXZolPiPuvkh+gkNrA5II6bcTyoMLdAj/nI
	buT
X-Received: by 2002:a05:6830:254a:b0:864:4f11:4e35 with SMTP id 46e09a7af769-8646f72d15cmr8837384a34.14.1797243297008;
        Mon, 14 Dec 2026 02:14:57 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd383bbsm4999495a34.11.2026.12.14.02.14.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:14:56 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 03:14:48 -0700
Subject: [PATCH v6 1/7] nvmem: disconnect published devices before
 registration rollback
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261214-submit-nvmem-provider-lifetime-v1-v6-1-6d0b64fc971f@gmail.com>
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
X-CRM114-CacheID: sfid-20261214_021458_106405_59138E8F 
X-CRM114-Status: GOOD (  16.04  )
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
index 1b09f5ee27ca..0ac27a13b43e 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -26,6 +26,7 @@
 #define to_nvmem_device(d) container_of(d, struct nvmem_device, dev)
 
 #define FLAG_COMPAT		BIT(0)
+#define FLAG_REGISTERED		BIT(1)
 struct nvmem_cell_entry {
 	const char		*name;
 	int			offset;
@@ -1096,7 +1097,7 @@ struct nvmem_device *nvmem_register(const struct nvmem_config *config)
 
 	rval = nvmem_populate_layout(nvmem);
 	if (rval)
-		goto err_remove_dev;
+		goto err_unregister;
 
 	/* If the device has WP GPIO, default to read-only */
 	if (nvmem->wp_gpio)
@@ -1105,19 +1106,17 @@ struct nvmem_device *nvmem_register(const struct nvmem_config *config)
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
@@ -1132,6 +1131,9 @@ EXPORT_SYMBOL_GPL(nvmem_register);
  * nvmem_unregister() - Unregister previously registered nvmem device
  *
  * @nvmem: Pointer to previously registered nvmem device.
+ *
+ * Disconnect the provider and wait for in-flight I/O, including cell
+ * post-processing, to finish before tearing down the layout.
  */
 void nvmem_unregister(struct nvmem_device *nvmem)
 {
@@ -1139,7 +1141,8 @@ void nvmem_unregister(struct nvmem_device *nvmem)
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
