Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 174AF606A334
	for <linux-mtd@archiver.kernel.org>; Tue,  8 Dec 2026 11:19:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3iUV8bvl;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=dRTAR/TD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=jyXpnzzg0eHzmrd4Zy/Sx2I/IpZz9P7cl/xuEBrthVA=; b=3iUV8bvlnpITXTOEpkhdqXC/aP
	h+nCIvEmaZPybexuNUwMZdJ24qRblkTrILjgkxgEZbA0A9hHAMXHIVHRHVPGr1/vrKsYAQ1C8VTQ4
	FqSDdoMP4JfoMmgiHWnn3Zj7CEpVzu5NsPTCm/xo/ie066qAqUlEQ3zTQUZtcH+aQ3sl7cAziwi6N
	OFpySiGVPMGj/TfjoZvHV3xfwDpGjiucTTntSGXBepkjzUddRqC1Q85CIhUKb0n7zr1KsLVXIDx+4
	IL8GQiTmD/sCAWMDQBPTYbCDqVwJG9CSHkPQ23nbxRt1GAW9fk2sTlf49qnAHjH8lW5Tq4foZRqZf
	gGO+YADA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xatEH-00000008qrE-2wu7;
	Tue, 08 Dec 2026 11:19:29 +0000
Received: from mail-m155101.qiye.163.com ([101.71.155.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xatEE-00000008qqY-3BE0
	for linux-mtd@lists.infradead.org;
	Tue, 08 Dec 2026 11:19:28 +0000
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70287511a;
	Tue, 8 Dec 2026 19:19:20 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: miquel.raynal@bootlin.com,
	richard@nod.at,
	vigneshr@ti.com
Cc: rafal@milecki.pl,
	linux-mtd@lists.infradead.org
Subject: [PATCH] mtd: partitions: Skip OF child population on partition parse errors
Date: Tue,  8 Dec 2026 19:19:20 +0800
Message-Id: <20261208111920.2430379-1-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-HM-Tid: 0aa255612a3003a2kunm7eafa6cbfa
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaSk0dVhgeThhLGBlJGRgfGFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlLVUtVS1VLWQ
	Y+
DKIM-Signature: a=rsa-sha256;
	b=dRTAR/TDNIv6n+ttFjolkFA2n51I2A6pu1RuTGCHgHOUbPSuhXqGzQjZejaDEjRXdpI1KiqT0gbNAKQsqEgnfWAmNBTICI3q5YtTbDR4iM5zlfdlkPGlD5XI/Z9DWKWiBKVYnYaQQc2r8qWkiyBZHIldv2b0sM0QmYNSqniOx58=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=u6dDRs80UHhm9/cI/p0K9fuKESK6k/CeRSmWvQw8c+Y=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_031927_064960_6D335D25 
X-CRM114-Status: UNSURE (   9.82  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FROM_LOCAL_DIGITS,FROM_LOCAL_HEX,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mtd_part_of_parse() populates child devices before trying the fallback
parser. If parsing ultimately fails, subpartition setup can unwind and
remove the MTD partition while its platform children remain registered.

Populate the children once the OF parse result is known. Keep populating
on a zero result so nodes served by platform drivers still get devices
even when no MTD partitions were found.

This issue was found by our static analysis tool under development.

Fixes: bcdf0315a61a ("mtd: call of_platform_populate() for MTD partitions")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/mtd/mtdpart.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/drivers/mtd/mtdpart.c b/drivers/mtd/mtdpart.c
index 2876501a7814..9ad398e2a01a 100644
--- a/drivers/mtd/mtdpart.c
+++ b/drivers/mtd/mtdpart.c
@@ -617,17 +617,12 @@ static int mtd_part_of_parse(struct mtd_info *master,
 		if (!parser)
 			continue;
 		ret = mtd_part_do_parse(parser, master, pparts, NULL);
-		if (ret > 0) {
-			of_platform_populate(np, NULL, NULL, dev);
-			of_node_put(np);
-			return ret;
-		}
+		if (ret > 0)
+			goto out;
 		mtd_part_parser_put(parser);
 		if (ret < 0 && !err)
 			err = ret;
 	}
-	of_platform_populate(np, NULL, NULL, dev);
-	of_node_put(np);
 
 	/*
 	 * For backward compatibility we have to try the "fixed-partitions"
@@ -641,13 +636,19 @@ static int mtd_part_of_parse(struct mtd_info *master,
 	if (parser) {
 		ret = mtd_part_do_parse(parser, master, pparts, NULL);
 		if (ret > 0)
-			return ret;
+			goto out;
 		mtd_part_parser_put(parser);
 		if (ret < 0 && !err)
 			err = ret;
 	}
 
-	return err;
+	ret = err;
+out:
+	if (ret >= 0)
+		of_platform_populate(np, NULL, NULL, dev);
+	of_node_put(np);
+
+	return ret;
 }
 
 /**

base-commit: e7aa57247700733e52a8e2e4dee6a52c2a76de02

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
