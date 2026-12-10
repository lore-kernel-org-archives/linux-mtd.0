Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D64AF606A699
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 10:37:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l5c/km02;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hayF3vnB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TN7Pg+bH7C8a/VWDjiS93i+CZ0eu49lZuujmmklbsPg=; b=l5c/km02qvQKfpxB9Yfh+JZaaA
	VRtzG43+HsDPvu/HdMtP0DSj675MFk1L8pOxDhgdzWgZ64FkUUF+bFO51ISyvwsaK/Cyb4UUR5LJd
	n9E0+IsN7V4BPzbv5moZOVrv3CCOLQEZuAvYB4UfERQvAiiDHFXzN+VfOvHm7+8vfaKUaQlTNYoHo
	vbaIQfHJqyQX+HUkJDQPXHSmskztBKhu0eN9H9qUD9RY4FU2JnVsjiqYG9OPmdbwlL/t3GuGcMscu
	dniBjc3din6n9qw4+76etvgJNkfZth6PADn/e5qWoUSNRLcywVvHudn8V8lJPpMpINAcKzMlInjLn
	n+yBU/9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbX3-0000000EaZM-2Nvz;
	Thu, 10 Dec 2026 10:37:49 +0000
Received: from mail-ot1-x32e.google.com ([2607:f8b0:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbWy-0000000EaW5-1Wvr
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 10:37:45 +0000
Received: by mail-ot1-x32e.google.com with SMTP id 46e09a7af769-8451a619da7so327187a34.1
        for <linux-mtd@lists.infradead.org>; Thu, 10 Dec 2026 02:37:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796899063; x=1797503863; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xansr4tZ8rlEqAgY5GAjFteiMVrDZ0w/XPUKY57mhek=;
        b=hayF3vnBRaeRc228sSXLGZQwy3njlqJZ6gKrQmXQga2CGIHfmmcwI4X84xqCenC+ql
         +q8GONxGmr7zAJFQM7MHj/3DxxbOEAn/hhemQGRk1D55K5BmDWmVEn1ovzH/EBaaWotj
         tMAPdSe0/PENLyC1iqFBiJEIRy7XDBnuwNlGdqOmJVPoa6Q3UESO69U+XP3jTlqUAow9
         MzBUyMdj2Z0Op1xnUm3dlJi85+5nCSU0MjnSVsGmfh+7J1TfJ/BrFiZE6dETGmQA+j1g
         FBhyqhVFW9JXCCXYUvG4UhbidNBIr1gFp1YS6ShtkzbGW4EHxI28L770wG4zDBCyhDA7
         CmbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796899063; x=1797503863;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xansr4tZ8rlEqAgY5GAjFteiMVrDZ0w/XPUKY57mhek=;
        b=kZXHdoUPC5u+X82Fazu1iNWd4x+1tMOoZ1r/1WaskXo6qUZOhfTL+XK1Nyqzk8D1Mn
         m3cFO4zknkEmn1p7VZdLxAdNCGODaABmAF4uPCUveAQZ7KijtDrsc6TF4DFdLOFD4ef3
         bMVJ4he5B9VlJXSqqnMzi1XlrezGlmZiewmNnASLF8+Xos/iKJCLtGyxdnEc8yVKAnz6
         qZkvrkzj5nNwS+a3BOzZUT7uUoCQKaTZy+zBlGrwJH4z3zpFip2AayaT9CYzzL/ifuJZ
         GO0zY2Kx06bNq0y2Y7PfMqhzgUSPfubZGHCib40gR6disByfhIyuJKkeeZY72o40dH8l
         jEiA==
X-Forwarded-Encrypted: i=1; AL+hErEgg3snt73vxOTDCJHt8Of1tP9iXbDttW1HwZpNdyn2Hs9XN5DFgKldk3FV0PNATBkMFlUoSX6gMj4=@lists.infradead.org
X-Gm-Message-State: APuU4Z99YLIJlaaqNbuwk0nr13+2+H2Em7FwS53bliVcvNf/BMjXY0x0
	4u8tPwtpSZRpcHKUbdliNK6fLUN7Y2gzf1mlRA2yjwTYL+w9T8dEZFp4An1f24mm
X-Gm-Gg: AZFdTZeUvr+3LAD965HV+OMLBAbtaK+ONL4te/InRakEtgfH8UFut4U+5WScQCyFeXk
	v86g7l+/EV2ASir0A7Z3XbbWPFmFlOb84TB++We7GgmfJEUpPaKHXRu4mq+ZqVNJwflIRpPVy51
	f5cDjJ31BnNtcm/BZIy+x9k2phmrnPYbzuy6l7UGyCqng1b1dBbiL9ABgdWWONL0W9nzbBu7AjY
	0b2I+upH6URqjSw0QGdz7zIp0wxV+tRfWp7C+8rjAcFDNNm/hWpHK6QjkuSUFEn2ALfUKEZlJ7I
	DgK2YcYHMZOxBXnNaKFWdIl7xR1Awrn3F9KsJRVeV5HU0SFnD5ewgvGD7zAyCp26a+fBuG3hOZL
	JC4XJXwnIv9v8E3/Pc69f3lYEigN/FbU6KwEalUxQ7jozyAG0X9n/P8R+T9+3isrONHM+RUoyV5
	4m/aJL7Po1/bkIXVJJNGBBLH2FbFYg4DMul6YqQ5U1qLBrPRq8kehuItI+B3B9UN40oBjolQgsP
	EmVN/lf1O0YtkhMYDGYBARdJTqMEqb0+KTghig2O/OtU3JjvauCmgzit4SbEqtptcdjD83cUsTR
	01gmgGVNR32CZfeRk4j9D4E25j2DPeSDELZy26inMbZomYx/SBoBkUxr4sa3DUePLW3CWAOah6D
	p4BVVmsE5tQlSEebFzSrH4y7Jq/Ro0YEattzEyAkrnw6AZD/YqjyHnZB86NK0QEWIfSD8Ah8V5P
	y5go1vpqGYfhWnrO8orbl+Fpo6xI+gm/S/k8slpncONGYNqvtE33xYf54hl0k9YRkVCvweHxR2H
	WyTaUFwTiJB7fZesM8ghQZD
X-Received: by 2002:a05:6830:3149:b0:864:5334:70e7 with SMTP id 46e09a7af769-864533474bcmr762936a34.21.1796899063305;
        Thu, 10 Dec 2026 02:37:43 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86450c4c6cesm1270269a34.6.2026.12.10.02.37.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:37:42 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 03:37:35 -0700
Subject: [PATCH v5 1/7] nvmem: disconnect published devices before
 registration rollback
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261210-submit-nvmem-provider-lifetime-v1-v5-1-6cf034d74f35@gmail.com>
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
X-CRM114-CacheID: sfid-20261210_023744_419304_EF1529C2 
X-CRM114-Status: GOOD (  16.03  )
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
