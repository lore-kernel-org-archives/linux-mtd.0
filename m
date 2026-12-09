Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F7AC606A333
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 04:41:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q8OsCKYn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JFY2u4EQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QCJjrbspQeLztzOX72yiCUJfP8fxHSAoSdPPYY7wyh0=; b=Q8OsCKYnpPKc+tJrovU2yHvuAL
	R9SGISjmtP7dANIQ3r0sYBgD27XVtFMfiiwJdnse5iDg/wCdJi/xKLSL5YH/YgUljLC+FgVVJYh9Q
	zfBZY0WlLQqbJb57FKKb1/4hMS22fav766KvDv++kMpdtbxP/uMlzXuoKD81yTDe8awMJZExQtMS7
	TU8qwl8P0MKAZMZ5RKjZpxHJGLG3m8QIsHFeBq6jYAlxFk0wJwqVkLpfjV2yK7ZstcffDMSIdFxZw
	hQ2GhPL6Z9Yw84hqqTeULvu4EAdyCozbp6+gBAGSOIz9b4wz/4Vqh3dXNYZ6N0BIGOBQ67SeJbqXn
	MDyXNVqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb9UX-0000000AqKT-1f4l;
	Wed, 09 Dec 2026 04:41:21 +0000
Received: from mail-oo1-xc2d.google.com ([2607:f8b0:4864:20::c2d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb9UP-0000000AqFg-0Bza
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 04:41:19 +0000
Received: by mail-oo1-xc2d.google.com with SMTP id 006d021491bc7-6d290b10a35so199677eaf.2
        for <linux-mtd@lists.infradead.org>; Tue, 08 Dec 2026 20:41:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796791272; x=1797396072; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3DTNKVOj9qQz5hbN8+ILFRH3l40LHSiYrFAEmyr7C6A=;
        b=JFY2u4EQAoaJ9MKgPdjxSJuH3+zrzX6A+BgXFFpJpiN3Cx8XBVo08Nn9t4Xp1zBwot
         Q5MJQPRvg2D+RQDvNCn2buluAK6wS3BxImMKeNUZ3WkaIM9B19UE3OUdbVn4IxFCo4YD
         xcbjMdV7oiI8NsnbjIwB90ZI1OdEsxxkdKzVHo2LenDCJh1YF8a87IZm+PBfJF/6QeJX
         JwDiqZK98AS5sRygxBPj7SqIe6+i+WV9moftb0wj+1XwvMykq0MPq3RaqYPpdxwCrGZ2
         YX03apShKoA+MD7Fx2N6iHRu2RcG2K06f8aBvCgMJ/NnF21gbSNtGZfXAbc4VF/rqmi0
         b4GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791272; x=1797396072;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3DTNKVOj9qQz5hbN8+ILFRH3l40LHSiYrFAEmyr7C6A=;
        b=uClDMef2i4KGbG8q0giLOfGHiIFzhykWob1aQ8aQZrkHXxhEHA3o+/JC5kjJnvO8gP
         8x1haMsq5Tg9weDW3rQV9RdscWF7ZOgcbEPnu4eksONW4sqqBEdozbvGv7eEtJqPfTTn
         3RT1vjIHmxtd6V+ocKJhksOBHQqEbwC6UCWMSXdVfkvuYF8t8RDIbQZqLJ7OxVuJgHYl
         7BkXwSAsuWAPtpPxFBaUWJmxxHp9BG7q2qPLLUNo3BOeIVZ9sIF8bGwbuOOMrduu9eV/
         xU4lay2WSTeKtdU7TfIv+Ow9Q7O245JghXYRQtwvlk0WccR9DXg+qYnFpQImaqWz6I+x
         yT4A==
X-Forwarded-Encrypted: i=1; AL+hErFPOmulEZV3K27ICMrqIloFsLJM8/9JTSrJ4h3LGxtE+rxu7dh5IYbuEvJPwFKFwSOCCjXQ6eIo6eY=@lists.infradead.org
X-Gm-Message-State: APuU4Z9IVSITc5Sr0+0IKAKV0kgz6TE02BU4icE41X84uM+7S1m7jQpS
	42YwEUcEG+nbY36xkzig8VGEn9lvEyGkh2JZCB71qnEeWKePrcm9agaA
X-Gm-Gg: AZFdTZfB4nHZ+j6hd0jfNhslePZDHpeAMH9Oj1ohhkAkXOZaaYkFICLajj1w9IPlA4w
	RA/3z1pmkasoewkmDWfJ51SbaZ6yIaybP0LFoItbGwg+JWqVW6wx1ElStbkDwo3Nk4JPXb8aVkL
	4NTnAyNkD+auH9ua+I4GADAfNLpD6fTcjBSpa5G9oBWZUIKBppwhN6TEtodmIcFvvXTtjJZCllq
	0JymnII6tBiBkSmERZBaCtZHCGnDbvO1sggScTZQx3ZrA8J4J51NYFwNV91ETnATJ6lALD6W76c
	uzjqNfMJdqPGNSaRteYKCW5Ya2pAyZfQU+eupCOb3nmUThBOXqhSp45heHHSsmDPeRh91wU+0MT
	TxN0Vt6PPSq7FeuSb5Yazk+YSz/6uwYhaOJdCqo+n5Entl36cRRCUS9EiYvd6CIryfiEWAfbBw4
	6wYojlQhnGzLXMcH5uNxa42l/g7+twg7f2PnLyjmtivtUHmQd4RxtdI0bKor0iZBLLTpLfrR5wO
	/vjBAP37lJnqdlwJUlnDYulpcxwoNzodEc75RXaZ37bc/Pk16DaFDCrX8GG04EE5rV/0ewZubkC
	82lMJFr50gFupHic1b+O7sBvKKQ8v16d2uvLbZqr04aBxs+lQem8g/+7Jm1EWxwPH+R33L5ts6/
	w5uo5pzwYAZFyY+hdwKbDCnEq+2PYfLDxm63q7uMS+7AJpVxNniy8FSKwNnYSY0vuJMyhRk1iE5
	wsY292Iqf8EsB8f20Fwe7Fcr6cIJa5FCqTVtE3mhl801TzbFfqPu2YRBY=
X-Received: by 2002:a05:6820:2204:b0:71b:7b70:6716 with SMTP id 006d021491bc7-71c29b7d947mr1253327eaf.69.1796791271904;
        Tue, 08 Dec 2026 20:41:11 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c230c5cdsm1303798fac.17.2026.12.08.20.41.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 20:41:11 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 08 Dec 2026 21:41:01 -0700
Subject: [PATCH v4 3/3] mtd: virt_concat: initialize the master state of
 the concatenated device
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261208-submit-mtd-partition-publication-v1-v4-3-75c711c0a746@gmail.com>
References: <20261208-submit-mtd-partition-publication-v1-v4-0-75c711c0a746@gmail.com>
In-Reply-To: <20261208-submit-mtd-partition-publication-v1-v4-0-75c711c0a746@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>
Cc: Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Yuqiang Sun <izaiahsun@gmail.com>, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_204114_316343_2748069C 
X-CRM114-Status: GOOD (  14.58  )
X-Spam-Score: -1.8 (-)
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

Every ioctl on a virtual concat device locks the device's chrdev_lock,
which is never initialized. With lock debugging enabled, the first such
ioctl reports the uninitialized mutex and turns off lock debugging,
including lockdep, for the rest of the boot.

mtd_virt_concat_create_join() registers the concatenated device with
add_mtd_device() directly. The device never goes through
mtd_device_parse_register(), which is where a master's partition list
and locks are initialized.

Initialize them with mtd_init_master() before registering the device.

Fixes: 43db6366fc2d ("mtd: Add driver for concatenating devices")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtd_virt_concat.c | 1 +
 drivers/mtd/mtdcore.c         | 2 +-
 drivers/mtd/mtdcore.h         | 1 +
 3 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/mtd/mtd_virt_concat.c b/drivers/mtd/mtd_virt_concat.c
index 40b300021dda..7c2580563388 100644
--- a/drivers/mtd/mtd_virt_concat.c
+++ b/drivers/mtd/mtd_virt_concat.c
@@ -337,6 +337,7 @@ int mtd_virt_concat_create_join(void)
 			/* Arbitrary set the first device as parent */
 			concat->mtd.dev.parent = concat->subdev[0]->dev.parent;
 			concat->mtd.dev = concat->subdev[0]->dev;
+			mtd_init_master(&concat->mtd);
 
 			/* Add the mtd device */
 			ret = add_mtd_device(&concat->mtd);
diff --git a/drivers/mtd/mtdcore.c b/drivers/mtd/mtdcore.c
index 2070dc80d943..1b08c8cf6684 100644
--- a/drivers/mtd/mtdcore.c
+++ b/drivers/mtd/mtdcore.c
@@ -923,7 +923,7 @@ static void mtd_set_dev_defaults(struct mtd_info *mtd)
  * Partitions use the locks of their master, so this must run before the
  * master is registered.
  */
-static void mtd_init_master(struct mtd_info *mtd)
+void mtd_init_master(struct mtd_info *mtd)
 {
 	INIT_LIST_HEAD(&mtd->partitions);
 	mutex_init(&mtd->master.partitions_lock);
diff --git a/drivers/mtd/mtdcore.h b/drivers/mtd/mtdcore.h
index b014861a06a6..55467bfb5f46 100644
--- a/drivers/mtd/mtdcore.h
+++ b/drivers/mtd/mtdcore.h
@@ -10,6 +10,7 @@ extern struct backing_dev_info *mtd_bdi;
 struct mtd_info *__mtd_next_device(int i);
 int __must_check add_mtd_device(struct mtd_info *mtd);
 int del_mtd_device(struct mtd_info *mtd);
+void mtd_init_master(struct mtd_info *mtd);
 int add_mtd_partitions(struct mtd_info *, const struct mtd_partition *, int);
 int del_mtd_partitions(struct mtd_info *);
 void release_mtd_partition(struct mtd_info *mtd);

-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
