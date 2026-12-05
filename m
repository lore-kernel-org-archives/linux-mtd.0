Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BEE1606A32D
	for <linux-mtd@archiver.kernel.org>; Sat,  5 Dec 2026 05:49:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oQkPvq8k;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lv7vg3HP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qpXvU1BWplNTEeEqxefYC6h4FSjoBIzJKq7bVMpG5q0=; b=oQkPvq8k+6+0ONeGGigCCfhLFW
	IWv+emJ4KkwViOCSm4XdTvvfFF42wEcN55LsURof39h64hp+rQyie2vJ4brjAXlqYB6RGNTcOM3uH
	KsnpZnST7Pcx/ZX9HhLDvQ9xwxYBfyLOdAUoIohpHKC11POlRSb4e2qKkwBqbGSTTJg4e6i8Divta
	Fpj3nItBYZTflU6RlN+U8OnQejh2YoIi/tZSuURSlsEXlmHQBaOGoLT6VNbHsD8DpgAJZbaPYKyBV
	P/U5McQltNQTxqoS4DnS/Aj31MqADEsHLKTNqiUqc1scCAekBiWqSk9Tfa+R/jHKYJxpI7RxsUepP
	pnk93cOw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZiec-000000022w3-1ugw;
	Sat, 05 Dec 2026 05:49:50 +0000
Received: from mail-ot1-x335.google.com ([2607:f8b0:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZieT-000000022si-328E
	for linux-mtd@lists.infradead.org;
	Sat, 05 Dec 2026 05:49:45 +0000
Received: by mail-ot1-x335.google.com with SMTP id 46e09a7af769-863fb92df84so637950a34.0
        for <linux-mtd@lists.infradead.org>; Fri, 04 Dec 2026 21:49:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796449780; x=1797054580; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rdhQJWcKwwOiTasn4ld0tCnGb2Gmb3QZZECYfJKL+4c=;
        b=lv7vg3HPb1DdCIbPFRhYGfLRam3xk/TsHMDa41GK15OPUCgplptdPahD5uviNOF2IB
         uSkmyKXLj8K7hEpJL/si1fq5MYlEST88cz5e/F4XqMJaEbdWjlmJWDie7kPjwWgzAcvS
         jghtJJgVBLu6pc9K6li8mFxbW5q/xANGHYwLrLravj5BzXFeZM0hcmN65BUAOgC+NKOs
         UIlhTPmfO6f6X71qkE0kRn9i3uUnto0j6o8uty4u09yvZOatZt4ZEH1Jt8wIFcg4wi+l
         OWUyw/FMpPqRPS4dKz0+yu92Bzsm6xhIkll59tPcE6PqqT8shXMI8sv/gC0kROstf0vJ
         BROw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796449780; x=1797054580;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rdhQJWcKwwOiTasn4ld0tCnGb2Gmb3QZZECYfJKL+4c=;
        b=XShfamtsNkFgFs2N4K+wwXdCjQJVfnXdBGQhSBX2FVHOI1HK/rTrutRA7jSfI+H1Sx
         ghAosPzVb4ngpBjWFECpkkm9U7SxJ4AjyK2N1hOoP4XeNZFaw30JxyWB58uX8EpLwIFN
         CfLR3Jv1+0XHdmpYvBzMbDvBDl7ly9TgYIXLfTrMHz+GTJBgWalBL8+wbS1p7hJ6HL1l
         IId2bCdrRyLdTzbxrjItSDPxFXdIWBO+vepp0C3GYdbdwouZ4DKcofRpW9Dr7YFeM3QJ
         AdmkO0PNXSNhzVtCg6H+oPaIq00zdA4zcjQzVUMkhZPJAQa4sang18jlrflb3jbold0m
         FgIQ==
X-Gm-Message-State: APuU4Z/LdtH5C4mCjn9i9/Eel75MLwYJNPiqfDPGL1+FpLulO7R9Md8j
	rzfp0paU0NpkZRJkdDhMLrxfxeUirloJVOiaAX9+8b3kKrD0xGZz6ekG
X-Gm-Gg: AZFdTZcImK6REfiPaL/9Iktj70Kj+iWYm60Tjciq6U9OwWKLqbUomCMST2pw5FLv0os
	0ealDmQ+KGJrcGd2mgzCu6+oAi0pWEZQ1J/sqheH2ofUtpTxKl4Mjpb+xaviNzsmP0pgbXjk+4S
	ECTdktybTT6lnLwwVwJAOZoEaRI7e5Don/52n9t2bNTmW7aWImB7pn2L2ZlR5vfs1+JR1NyAji2
	MlkFj1+NGLi3Z4VGpzRSOxUx7s5Z2kD1WFZeevqemJPSsz6ut+ZFrjf/rBVz5wBReaCwKlHd1g5
	8AfDD+WGhNsgj6fqKr3u1SYlYou/91JWPlTahrTWGAzP9jenWvlXjlhBmF5upEeyW/5maVGhPTX
	+tvNDsEJ0kynjd4BiZFjsQP9hFj6OIqWgMYTu/QPyVKxHB6XL4aihk6bQ1RANWyW594KTGIbeSm
	s7+2UXV3pM3OnJhe3fp0q1JH2AOa+MPaUz5AJAl19o8JQheduz4y8nTJYbsjNtQGA8I38amAbV5
	KjhgIdjbk1nH7fP/tLwI5fo1DMqbuB6l6vmTzCECLW6oAHd2sUu35c9RaianyMn2fjlqvViDxHj
	ihqZ6MCXCaMXntYUNyuOphvS47sX3GuaZYkrfg2SePdAPEhCa/4R1zhTe4bdNIjZZaXlYL0IHNE
	cSn+jaIyupsSBKi9m2UdfB+B9y2maEMisFwTwlFAUPpbPf0qJQLnOeSb7PBWz2J8KLdh9KzVq0/
	Uc9u1NsThhgSE8MVkFxanbarphoDnX6fPIm04MhuY2AQ5PbovA4/T815Q=
X-Received: by 2002:a05:6830:2e11:b0:862:b4c2:d173 with SMTP id 46e09a7af769-863f8a1762cmr5401128a34.31.1796449780559;
        Fri, 04 Dec 2026 21:49:40 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8331d0csm3931160a34.21.2026.12.04.21.49.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 21:49:40 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 22:49:31 -0700
Subject: [PATCH 5/5] mtd: docg3: report the maximum bitflip count across
 read pages
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-submit-docg3-oob-fixes-v1-v1-5-ea0bf6c535ca@gmail.com>
References: <20261204-submit-docg3-oob-fixes-v1-v1-0-ea0bf6c535ca@gmail.com>
In-Reply-To: <20261204-submit-docg3-oob-fixes-v1-v1-0-ea0bf6c535ca@gmail.com>
To: Robert Jarzmik <robert.jarzmik@free.fr>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Ivan Djelic <ivan.djelic@parrot.com>, 
 David Woodhouse <David.Woodhouse@intel.com>, 
 Mike Dunn <mikedunn@newsguy.com>, 
 Brian Norris <computersforpeace@gmail.com>, 
 Artem Bityutskiy <artem.bityutskiy@linux.intel.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_214943_301401_4B1316DC 
X-CRM114-Status: GOOD (  15.32  )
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

A clean last page can hide earlier bitflips in a multi-page read.
doc_read_oob() tracks the maximum number of bitflips in any page, but
sets its return value to zero each time it starts checking another page.
An MTD caller can therefore miss the indication that the read crossed
the device's bitflip threshold.

Return the maximum after the last successful page. Also record it in
the request statistics so a later failing page does not erase it.

Fixes: edbc4540e02c ("mtd: driver _read() returns max_bitflips; mtd_read() returns -EUCLEAN")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/devices/docg3.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/mtd/devices/docg3.c b/drivers/mtd/devices/docg3.c
index c00693aba84a..051c6f56d59a 100644
--- a/drivers/mtd/devices/docg3.c
+++ b/drivers/mtd/devices/docg3.c
@@ -861,13 +861,13 @@ static bool doc_oob_mode_valid(unsigned int mode)
 /**
  * doc_read_oob - Read out of band bytes from flash
  * @mtd: the device
- * @from: the offset from first block and first page, in bytes, aligned on page
- *        size
+ * @from: byte offset in the device
  * @ops: the mtd oob structure
  *
  * Reads flash memory OOB area of pages.
  *
- * Returns 0 if read successful, of -EIO, -EINVAL if an error occurred
+ * Return: The maximum number of bitflips in any page read, or a negative
+ * error code.
  */
 static int doc_read_oob(struct mtd_info *mtd, loff_t from,
 			struct mtd_oob_ops *ops)
@@ -960,7 +960,6 @@ static int doc_read_oob(struct mtd_info *mtd, loff_t from,
 			if (ret > 0) {
 				mtd->ecc_stats.corrected += ret;
 				max_bitflips = max(max_bitflips, ret);
-				ret = max_bitflips;
 			}
 		}
 
@@ -989,6 +988,8 @@ static int doc_read_oob(struct mtd_info *mtd, loff_t from,
 		from += DOC_LAYOUT_PAGE_SIZE;
 		skip = 0;
 	}
+	if (ret >= 0)
+		ret = max_bitflips;
 
 out:
 	if (ops->stats) {
@@ -996,6 +997,7 @@ static int doc_read_oob(struct mtd_info *mtd, loff_t from,
 			mtd->ecc_stats.failed - old_stats.failed;
 		ops->stats->corrected_bitflips +=
 			mtd->ecc_stats.corrected - old_stats.corrected;
+		ops->stats->max_bitflips = max_bitflips;
 	}
 	mutex_unlock(&docg3->cascade->lock);
 	return ret;

-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
