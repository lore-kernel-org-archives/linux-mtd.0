Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17B1E606A682
	for <linux-mtd@archiver.kernel.org>; Sun,  6 Dec 2026 07:10:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=C+4c/U5s;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hgKMMA/6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ucXv6hUCRYNsGtNHbjh9yIUOUElKQpcaum+CPa8Ql6M=; b=C+4c/U5sUYyrQSr0z40yazurZg
	f6zUlW1Y6sGf2GVRcUZ4HJPUjXmdm24LeayiBriU7f2WEIRc1OyWYmcUDaUcEIUBG6gzF7h+E5UkU
	uSXOYUUE0TxeAekrCTr937LUhjoI4kkuGf4H0/tWFNIlgqfb9WZM8nACEpnNTAxFN7UPB9nYRZ0vg
	lP04bqrfy1c2I6kjhutdhKrwRzdnkGwygCIWsbzK0X4+4JQIp3UNyh8MlOnkQe3JR7pGJazl8ujf1
	x+gnZJsOe3jRooC3f16RLBKP2hOUAUw1SqcZZGH4gdm2XFEkI4oW/OSFc9LHqtDyYNVeS3ky7CvtF
	A9c/TAzw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa6Oc-00000003M6x-3Q6b;
	Sun, 06 Dec 2026 07:10:54 +0000
Received: from mail-oo1-xc2d.google.com ([2607:f8b0:4864:20::c2d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa6OZ-00000003M3c-3AB2
	for linux-mtd@lists.infradead.org;
	Sun, 06 Dec 2026 07:10:52 +0000
Received: by mail-oo1-xc2d.google.com with SMTP id 006d021491bc7-70059e4dab6so1232672eaf.3
        for <linux-mtd@lists.infradead.org>; Sat, 05 Dec 2026 23:10:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796541051; x=1797145851; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rWT71xjvGxewsWLAKfPuEN+E2TaI6tkjfVbWEtnGXwQ=;
        b=hgKMMA/6ODZ2vIyeTJTfIH2bnGZNDdGI51bimf/cLK2Wk/AJMM9qT/yNnKxAgyb35Q
         2sFloSkfhex6Kc//JU9cJ8WiDdeSmgR5qIQ9zInAOmRV/oVLPQmWU2oyLcb1vPVfhvpe
         l96yKFgNzi7AKR6Xv1Cv/d2sPBdzbQ2G5Rd1eB7ZbLr0fP4fTh8c+WjsOZVNrXvkZmc0
         XekgUx9yJ+90ucIIPeYwyVGLSOGOCZ/LVikKkxhMo/DgIAh8TPK0mQj5tCiSiJ5iC8pB
         Xpcr0plVvFXQcYDPHauEjdO87BtRPNWGRkIHmY+J1RCzrb58TyYO4QnoeSkpdh+m6bl1
         M4IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796541051; x=1797145851;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rWT71xjvGxewsWLAKfPuEN+E2TaI6tkjfVbWEtnGXwQ=;
        b=dDgyxnM0IBvprvrB3u1oJI3UeXbhyVEowkzvM5yGjh6Br+OUPIEqhouY5p3/LZNLOK
         im2Fka24cACJUyDIe5RVVL4j11Ipu/0u1mjeLuowNsqnHcL1LgHhRp4H13YyJ83grO1p
         B/6N/Sqxwk4nHGVhuQ8EGmXpjl6pT6y2hW0g0l6VpLyFBcOvdV3O6kd2ozahJcwKTx1Y
         Qb736GLRjGY7C58Gf10T1CQACfG6KGqTe8R7zh18lpvnMbz9zH3MvG2oH4Pi+SEXo3+x
         i2uF9/5a33aB7CTxRBnKXKo7um22184mkEb2TckB0aF/WrbL8n9Uci1+1yPy6ZP4OJsR
         W/LQ==
X-Gm-Message-State: APuU4Z+buuBk2/xxXJ8WHVtuRMbSslzXBagNkgLp6fpEOahpoehna//v
	vLgV05deNNubfkzxtyYJegQpyBw4DBX5W81Sy/reEehBGgShxVT7p9jf
X-Gm-Gg: AZFdTZeIychJPgjO0cymgmUlDnLdm8s5cw0IvwZ813zvfISvXWI2GRw6C6vXCAauQHN
	842+ZHKxe6WHLJGpgvMJO6JiUykN1M+78UUZnMc6C9JzdrUb0FguKDsDglSAErcNfUx/8SzDQG4
	TdR3Up9SFJT4v/jMX2wFsyH7xcSDsyLDM1TeT1pp9796Ql7kuM7zhvFxa0AnQ/I+gnYv7cODHlS
	MDn04O44yy3HDE+N/V2R6EtfKbGgyUH/WddUXvkjwr1zN+7J4GXxMk8dgyQQdTPr/H8rp1R9bRe
	U2HXw4BQdx7wbbM2NxRjLj548zRYkcO3T7lfZqQm4C/e8jiSnRNefIdOux0m3v+tud2tvh+TGud
	Vm3SZcL9YolOT4AAfDNt8NaT7lEsIVBtYFOdf1plkyNu5ycxqn26vgEtmztj0nPUfM7+1C8LadX
	q+lu4Yp5nkie3egdqUVIs8juAfEHPaisavx5owO7pBk2971D44rRX4QZXU5HSMllHny/FzDjuow
	IiXgDfBaGeotCwERMTnXhvTdSHjX7+o7ajF655aY/XKAjaPE3Uj6hAltEhhxfhv2FyESu4B3M4c
	zA+iaDJ+0gFPrRffZsqY53ijvCwr9uZJ1bRu7dEWMkdZTtY3zZBFJjYzwp61XCzL6qPEyfTfvc0
	kpN48H/1roPOT4uoh8A1nnfuaQMFAZSoTo35LMaw2Qafd979W929ZrwD7lmQ0I565JdS2JJObs4
	XhUzpJ0ma/ct+liu8VDMXX7UNfQpOPWzqExCnfEgwJFzNo1Ph5dIMlrW4=
X-Received: by 2002:a05:6820:1518:b0:716:c04a:4771 with SMTP id 006d021491bc7-71bf203da86mr5905492eaf.24.1796541050740;
        Sat, 05 Dec 2026 23:10:50 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313082sm7217226a34.16.2026.12.05.23.10.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 23:10:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 00:10:38 -0700
Subject: [PATCH v2 5/5] mtd: docg3: report the maximum bitflip count across
 read pages
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261206-submit-docg3-oob-fixes-v1-v2-5-3b0c523d750c@gmail.com>
References: <20261206-submit-docg3-oob-fixes-v1-v2-0-3b0c523d750c@gmail.com>
In-Reply-To: <20261206-submit-docg3-oob-fixes-v1-v2-0-3b0c523d750c@gmail.com>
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
X-CRM114-CacheID: sfid-20261205_231051_811686_A029970A 
X-CRM114-Status: GOOD (  14.90  )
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
index aa43f4b9862b..4b2d635616ec 100644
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
