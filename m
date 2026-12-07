Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0523660A262E
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 22:11:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hMm+Xs9T;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OXCMCEEu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MTIFywYteI+soEPeeXadxhB9bTY//uNMp76wdaqzRkw=; b=hMm+Xs9TOTXzJV5D80sThe8VOI
	tq2s+zrv+vKePpEWlWNL807B/vQ2gs4hN6KhwaxoxUDw5GQWmP576lelM6hfHOKpTSt94IPBtvOMS
	bSln4Vjq4ojs+QC3pBn8wS41sXeJ9zT1BEOfcBWy0jymGo+ycECzJfMM7Vmt+fRZnFkgiMeODI6gG
	jVw6epdBZRfYqFHmndp933fDtqb4/0xduEUEmjoYTpqokVBFCgY7/mNZAZEfuuzliY5qEoUVroLLX
	vo/eGyNBqQQ9b5Wi6wV0rnS+L9X8/twflzht5V1xz3Zi17KAew0jnPTxoCe2jO8a3eG9IXGFr1389
	T/wM5/aA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagvW-00000007bQA-34X6;
	Mon, 07 Dec 2026 22:11:18 +0000
Received: from mail-oo1-xc33.google.com ([2607:f8b0:4864:20::c33])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagvT-00000007bOn-2k9x
	for linux-mtd@lists.infradead.org;
	Mon, 07 Dec 2026 22:11:17 +0000
Received: by mail-oo1-xc33.google.com with SMTP id 006d021491bc7-71b0d330acfso225245eaf.1
        for <linux-mtd@lists.infradead.org>; Mon, 07 Dec 2026 14:11:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796681474; x=1797286274; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rhFvTBqjQkUOjTe1lgwDA0Z3St8WuxDOAv3MyNnHKVg=;
        b=OXCMCEEudjBAET7vR327t0GndGhJwIJ6foYe9s/IiVxcXzm/ETtd02cFCvT07WYZdh
         HAU8EQ32jr7ctbiuUYEP0oycL7326ipUuMXnLp44h9HYBINo7ODNZp4Oyyx+z4T8hgG+
         lZuDWZUcHhh8LjyfpeF4IXqWHOHkGuylV0z+EPwujKJLU03aHhEObJIxYKYY58JDdniB
         33RSggUpFlOPKVeX/x9fgTs6ub6UyWKaij7B5Gl9HobF/cr7d9QP4oR/1ausRngPPkbW
         4G4OAdp1/7PftBuRLi9FIYQzvRdiy36vXsCmtSm9gVtjXLfdYOdJuSSclruidDEDtrcf
         zzrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681474; x=1797286274;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rhFvTBqjQkUOjTe1lgwDA0Z3St8WuxDOAv3MyNnHKVg=;
        b=zkM8/rEQM9C4rDghGkWFNaKV/ay5WHnx0YXpiAQMz2hqWctY9v1xach0tDwK7eiQM8
         R0Oj+bou2atJTBFMS1rLcf8Ha7i9baK6m6UEjl75HA41NCfAK63gC+B46/eS7WBaJTDT
         YVAyGRvvUe6oDVZmtDH550MFIp4+p96EICRdYw96Ata6pN5vfKK6HnoyFYpAQS+BX0p1
         8H5yhGz+ATvsvAatG0n6vANMlz29Utowx2BfE+K9OZX8FHo6m38h1sHfidyUaWG4xUfh
         DWk3x1aH7GWUFzt9/jVE0VomPSF7mQ8ykbyGCfbFePcKR7Ii7kNyt23fPU9CYnZOMEuF
         mTOw==
X-Forwarded-Encrypted: i=1; AL+hErE97V6rw1Us3DTZfkmE0nuAMMZx94x4qEf/Ox9f0VC1eDzMSG5veT9S0De6NOZQJhQnNcIwEcGIVKI=@lists.infradead.org
X-Gm-Message-State: APuU4Z/vIoiomcBmyKZH0PwkbWDXD4/YTlkij2kpwRchY1KM3VSfR8Tc
	EASwozI03MtYs0xtHHKIkE6XqGtU1WKn8+51g52I6L8XD+Vk85tgRJP3
X-Gm-Gg: AZFdTZcbHNTIOV03g3WPvGUR/HM9jUA++B2IY3Gw3vVXe47to/EftPUIwt1GXMDngi8
	h0aWO2Fp4pmKBQPKDqFyFF5AoNFfe9RNY6duO1GDBBoTu4ostO+Ro/8b2j89kyr81sW1/sUIoJR
	svEyn22SZTAapHBNI09EFeuulEad8J4sAczNwKbIZr6oMfWM097r/7vuMLE0vI296R2nb2XgVSe
	QMu4m/pI3vUKm7HZ88P+vSBQ5cIGGB8f6x3KPC2/24VP2tjRq4yyLP7UxXMoayOWhRnED3P1Rbt
	ao6IX3KzZiGT3ZUu+8EgG/q3vZjKfWZkpobcLcflSnUgpJ1dleBAfAUTVRMf0FsWIdA+LOmWikH
	zTpKvJg+V/uMaYGdDCjHvazO9LQbDs1YHcZ0wSl3Vdeiii0eqRZtB2i3gKDTiR0aIn4ZgzxJEiv
	dgV7s/XB5QDNU8EV/NvP1xrvrkfHcwD/IW6YzR2gaPH3UT88ofDZ+fTTX/jbTq2U5wK7i/KL8+j
	MkwqcPcK3rvnx12sGrmykQSYGX/3qbfenFsTG05fOhlY+cvJGU0vjtNP/D+a1/8yxSVgi1nVHZv
	2lefNX3fbkLd/9vP6SFSC7ngTYX3BC7qoaBP6hq+U4XS8iiGhx3RDQqu/C9xg4w/Eenww+gBXSd
	i/jtwU87X5Y4j1B8QIRvWBy366tVTSR2JMFiHYc3S5fAgjAt/UyrUsnLkFd1vHnRp+p94Cx/C1a
	MHl4aV/0nKnzzN4q9/ygKjIeM+GUTMc/J64ZS0ptzFWGapa8X8RmRoZs0=
X-Received: by 2002:a05:6820:4b13:b0:71a:f676:6153 with SMTP id 006d021491bc7-71c1afa297cmr679385eaf.13.1796681474187;
        Mon, 07 Dec 2026 14:11:14 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313e75sm11751763a34.18.2026.12.07.14.11.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:11:13 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 07 Dec 2026 15:11:01 -0700
Subject: [PATCH v4 1/7] nvmem: disconnect published devices before
 registration rollback
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261207-submit-nvmem-provider-lifetime-v1-v4-1-97f75ffaee6d@gmail.com>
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
X-CRM114-CacheID: sfid-20261207_141115_735422_0B353439 
X-CRM114-Status: GOOD (  15.04  )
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
succeeds. If layout or sysfs setup subsequently fails, registration
tears down the layout while consumers can still enter its callbacks.
Normal unregister disconnects and drains those accesses first.

Use the same teardown for late registration failures. Clear the layout
pointer if the layout device itself could not be added, and send a
removal notification only if registration sent the matching add event.

Fixes: fc29fd821d9a ("nvmem: core: Rework layouts to become regular devices")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/nvmem/core.c           | 21 ++++++++++++---------
 drivers/nvmem/layouts.c        |  1 +
 include/linux/nvmem-provider.h |  3 +++
 3 files changed, 16 insertions(+), 9 deletions(-)

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index 1b09f5ee27ca..6f51805deced 100644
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
+ * Stop and drain provider callbacks before returning. Existing consumers keep
+ * their core-owned metadata, but further access returns -ENODEV.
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
