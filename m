Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40C12606A322
	for <linux-mtd@archiver.kernel.org>; Sat,  5 Dec 2026 07:16:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hXaVcnSR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FDGbvrYQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=PTlp6cGyMMUHo9fK5YXDYjiqPqF4aO9F2KzDtEGnAHg=; b=hXaVcnSRQ3A7Sbd79s2YS4NUxV
	zxGNeFwxQfOxty01XLk+5JPbGx7csAOQOSG3m/VNV6ki7fZLgnEzuTf0Ea1oTy7HM9tRZOYHSuyaf
	y/PAtWfbwVwKn8Fg82fXPMRRC8nmW+j0gSG8nJFTDIXKXTebSE00QvjOv00rciXaT+dgXsSacHJN+
	rxPjFyl3U5NmXdcNMzabMWY12/B/51t6fG1yOTVAKJ6z+8EloK0BznR94prijpX7QQqfl7xMdRSNm
	dggpDDS+fakWxWeJaQePIkaaGpwo7JdhDiJEepY3ljvPjJy40rNJ6PoWxdqgIT7xPgbxoneLQgNR0
	9j9bNTFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZk0l-000000026by-35TQ;
	Sat, 05 Dec 2026 07:16:47 +0000
Received: from mail-ot1-x334.google.com ([2607:f8b0:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZk0i-000000026bd-2eIF
	for linux-mtd@lists.infradead.org;
	Sat, 05 Dec 2026 07:16:46 +0000
Received: by mail-ot1-x334.google.com with SMTP id 46e09a7af769-8631e07b756so1046364a34.3
        for <linux-mtd@lists.infradead.org>; Fri, 04 Dec 2026 23:16:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796455003; x=1797059803; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=izV3OCpqrghLbi4LXCfcbgA4SaDwOFNGiwOtRLKIO/s=;
        b=FDGbvrYQqUyEPE16/B9O/d4UTJpvMUFvHtFJped8KEiWZsx8vNSLHMVq6E446vJhgY
         Pf6fplxpkPCIhVTblZdGba1HOLCV9NLEWcJF5p4Znc/Ec2ZnjIzQydfpp6q62VVPvrYZ
         3zB14De628vmAcvMoYI363Lvk3c4FAj/tmk4y06/eY7erYHQh4cacMICddi1Ur4obdyc
         SkhCyycMIeBHRD0vEqetyJ7FJtaOlcJoedNReJy4DCaTvpfCGvAtDyS8/4mfGn9wBKa/
         wp6x9Bfkm+4E1gLbInUV+Er8tbcpneWiFkyE4oBCu27BEfa6MlRYn7NpKUBYno9Dg6Gj
         3rBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796455003; x=1797059803;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=izV3OCpqrghLbi4LXCfcbgA4SaDwOFNGiwOtRLKIO/s=;
        b=s7hLfRIbzKn4WjcjlbIk1GdPyKPu1rGNJXe7Ub7j7yvI/gHOduHdQGv4H2h4APaWx/
         6dMWG32pkOicpIvII1V53TGEWa07M1VJcBGBhicL9dcR7/tJssjwKvle8Ey6hJ/bttyM
         5hYyLEWj2KN7uMmmTTaYGT0sKmWbyPIcbvU+9fVMVUaGBLyd3WCHZaLFKPWVKe4AFZ2x
         eDS5dmp5uWgZvJuTo3i6Gfq08mcT96NwSsU661lKmlVSuYi64mxzDJdqWAPq9JjRwEkP
         DlaTuNcnV/EOcmOW6k/2kJRV/1IR2zcakbppdRIkyKG4cOeD2D8P/dY2GphIrLdDi22u
         hFzQ==
X-Gm-Message-State: APuU4Z/ZqeNFwxOO1E2fcotSWaVKmWJ6UEHm8hF3tgkERrmAqOh0f34H
	y26GAnthyztXzZcNZhJCrIlpBZPyQDMk4f3xCYbW3HMEwgxQ0pez3E8Y
X-Gm-Gg: AZFdTZdodhkwN6vwRequwAAULTVC+g91Rm87YMOlLLHiRL98QVz63Xlo4PejFFJiacj
	Ge4RpY+Nl4ZcwLOIN+Px7DRqZOMPhE3ZHVkbcnooQTGRM8sZA4WlXt6WAvc/t5AxXM4LN554+kN
	IvxUgFQt1vlDmNxBJ4iVK5WPGV4SNMZtd5EzfLk8DX+jDRnZlo40Y3QdxFK+MZkYfIlpOwnOY31
	j+8PvX3NZwYQMgQ56sHX73rUiBkfHuy48Ixn37zzC45O3x7mkL0wugYIGpEPmM4Q+vOYcI1rMTg
	0iawbh7PZXyCHwFOgdUqGuVoUsZ89ILjk88vE9Q78AHO6fMHZAJ7YtfqPdWFGgD0rMJzZoVdqs/
	+Cq3Tv8+RMDXlNnZyXF1PBdecIjORwdEfp9RyBZryW82iu3mi7nWf0cX/gvGxNqdJ5SjiT7dp62
	ZAVvawEpSuzM8/1ysu0ArrP9ORgGBokzeQIzipJA+EyF1MkZPS/OesHkORCOMudo72dN/6xxwyL
	8ZOfu5g/DVutVgppbhQa9fZ9uaI9IVZz7dvIDLwv295AslaH6mAaoFhMVolUDHJmU8/qrPtQ4Wo
	fUwAiXERnZqpOl0/3RKVc1bKrp6wLApFpFFxSJOmh7bGVsC1SGFKzFCOXeh+JkMopuaukBAwii3
	oTqZ7Kv05BrV6Y8gJyF6YjzfuWYXdivxLV/XSwvTpQzbQ7npZS0l4QWCg88pkWlLLyvugh6BUH7
	ziXaBZAlw4tR5dZeOs7FQMvnEMtCLlDSpkqWwOUmfMFTtBTVL94plojg==
X-Received: by 2002:a05:6808:1a18:b0:4d6:9293:9b54 with SMTP id 5614622812f47-57f208a8aabmr4135091b6e.60.1796455003207;
        Fri, 04 Dec 2026 23:16:43 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f65febbsm3033056b6e.6.2026.12.04.23.16.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 23:16:42 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 05 Dec 2026 00:16:37 -0700
Subject: [PATCH] mtd: onenand: report OOB write progress after programming
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261205-submit-onenand-oob-write-progress-v1-v1-1-dca24721ddf6@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWNwQqDMBBEf0X23KVJqEL7K6WHJK66BTeSRCuI/
 96kPczhDcObAxJFpgSP5oBIGycOUkBfGvCTlZGQ+8JglOm0UTdMq5s5YxASKz2G4PATORMuMYy
 RUsJNo7mrTg9e6da0UFRLpIH3383z9efieZPP1V0XziZCF634qVZz7q81QnuG8/wCj2vhiacAA
 AA=
X-Change-ID: 20261204-submit-onenand-oob-write-progress-v1-29061fc01525
To: Kyungmin Park <kyungmin.park@samsung.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_231644_706756_027F8B22 
X-CRM114-Status: GOOD (  13.53  )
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a page program fails, a combined data and OOB write can report
spare bytes as written even though they were only staged in BufferRAM.
With pipelined writes the count can include the next page, for which
no program command was issued.

Advance the OOB count at the same point as the data count. In the
pipelined path, use the count saved before staging the next page.

Fixes: 9ce969082e49 ("[MTD] [OneNAND] Add write-while-program support")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/onenand/onenand_base.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/mtd/nand/onenand/onenand_base.c b/drivers/mtd/nand/onenand/onenand_base.c
index bca5a3bebd41..c79e2351bdfc 100644
--- a/drivers/mtd/nand/onenand/onenand_base.c
+++ b/drivers/mtd/nand/onenand/onenand_base.c
@@ -1832,6 +1832,9 @@ static int onenand_write_ops_nolock(struct mtd_info *mtd, loff_t to,
 
 	/* Loop until all data write */
 	while (1) {
+		/* Staging the next page advances oobwritten before we wait. */
+		size_t prev_oobwritten = oobwritten;
+
 		if (written < len) {
 			u_char *wbuf = (u_char *) buf;
 
@@ -1890,6 +1893,7 @@ static int onenand_write_ops_nolock(struct mtd_info *mtd, loff_t to,
 					__func__, ret);
 				break;
 			}
+			ops->oobretlen = prev_oobwritten;
 
 			if (written == len) {
 				/* Only check verify write turn on */
@@ -1940,6 +1944,7 @@ static int onenand_write_ops_nolock(struct mtd_info *mtd, loff_t to,
 			}
 
 			written += thislen;
+			ops->oobretlen = oobwritten;
 
 			if (written == len)
 				break;
@@ -1961,7 +1966,6 @@ static int onenand_write_ops_nolock(struct mtd_info *mtd, loff_t to,
 		onenand_invalidate_bufferram(mtd, 0, -1);
 
 	ops->retlen = written;
-	ops->oobretlen = oobwritten;
 
 	return ret;
 }

---
base-commit: 4e5457fcbc14d21e7c004c3159e78fc63838029e
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git mtd/next
change-id: 20261204-submit-onenand-oob-write-progress-v1-29061fc01525

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
