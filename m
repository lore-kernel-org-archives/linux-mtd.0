Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 922F0606A31A
	for <linux-mtd@archiver.kernel.org>; Sat, 26 Dec 2026 14:46:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w3kivdUz;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=V8jbYaEa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Subject:Cc:To:From:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=+nvtAwAJ9uYd2cVrPiuMXDt9AQ8cC3NwWH2lP0OeBdE=; b=w3kivdUzeI3rhkDqUIltfsp9OM
	Gd5cjMCybCzE/Kq6y/r+qquZJZAo7SaCphemIdr4Ub52bUWJs/spOr5adp8X4tsUQCyjMGuurtQiZ
	zJ4/M9gIS7hN1/EZDSI+DjnrZbYvh+9or/gXf//2FvdXP9cX/k7gyZXiHT2nniFCPqn61ndUf+WvJ
	6dfj1s47cxUYKu3A8N87+OUlu1jtSLf1GTJ/lWpB56GPthXy+SlugIamt6Rk9Zz8svxkvPvlWBxLT
	6vY2/qaOOQ9TjTug2Bm5GGiB7w5QDgn/sohArNcCX4IzGmmm/K27MVinSG1iwIRcfxxR7yG/pBT2B
	mx9SsEig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhT27-0000000HWHp-1aa2;
	Sat, 26 Dec 2026 14:46:07 +0000
Received: from out203-205-221-249.mail.qq.com ([203.205.221.249])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhT20-0000000HWGx-2v80
	for linux-mtd@lists.infradead.org;
	Sat, 26 Dec 2026 14:46:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1798296351;
	bh=SoqTybcNNmz7yZqfJOJJ598qhxo24c+qMmm04mlncYA=;
	h=From:To:Cc:Subject:Date;
	b=V8jbYaEaIOIhpngU+iHnRs9glHL8+pGxsh8IVDEP4cBAaO51ezWTGQwDLinrtqfef
	 mrkr4qiSuu2cnGm3NZLSpyPj0JYJA2yo1NU85eVc6KlCpRTFxFl/StfeMrtABXKmwp
	 mmV5mvQ6LYinMQYx1qEBhTHN9dZtbZ0R3IFmI2zc=
Received: from BROOKSLI-MC5.tencent.com ([2409:8a55:4e3a:fa20:b1d7:5f93:3cf3:418c])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id B711FEBD; Sat, 26 Dec 2026 22:45:49 +0800
X-QQ-mid: xmsmtpt1798296349tw7hfqd53
Message-ID: <tencent_AEAA056FA51F5BCE4D8905E56C121E0AEF08@qq.com>
X-QQ-XMAILINFO: NMiAo2azIaDAtrPc+w+MzYFRzuBuR5rO8hdqwKh8r1bN8Qy0j/cjL9FGNcymrn
	 EQkuAbtl8HlWYN+YNI9ZewMgi1Q8SfiKA1E7igWAD2RTfFDPUpJivk9TDoswCl3jOQvCDbiaCdsK
	 k+Gi0goD6pbPiXjIX6MRJY3dSkQwuiYgjllQO3eGpfy1xumcWyvy2PK6VeUo9eothwmKTmKrpOqz
	 sDPGO2GElFPjWwtVhAETyVAIdMD2BwqctDo4Hy1MGHGPZpeTc2sO01laQTZs4fqWz45Gn6zl8ncI
	 4LyDnM4KOcXHXhyEU6b5kPMbW9OGrOcCyyw5eK2HNIV81n5RXWV6Yfjq4EJw7dhSX/ag2LtscjMt
	 AiwvezO1+XMp5W5WNnV5h9fHnhGY1IyMIEtO5pMONPxkpFqpdIBidoZJuaJBOPffdehid+IHuaa/
	 yyxuyjc0ESfFCrtcIwcE6LaZcXLNpXhmzMkGDi/8aaXFJB6KeFWqAXXFgFKFUI15X6coeAzEbSKL
	 7/StpaRG2Mwz+5yL3uGZGPnaU9u9afoIwNHIa9SaUxpvWPAFQGBTkU+vljKMrSDTJWdW/QEYNWcw
	 XlLfqRaa0YX3vnlAF+VOGpcbu9mrGfUlelhLcrfwSK1KlcLAUPZf/lwSnh7Dap67mW0IrP9rL3HJ
	 sN5cftCxo8z84Lp7y7I5WEN+/G7Fwfvz22oskjKjtp0t6jeN2sdTGwGJGFqqjrByx4IqbpOQiR37
	 6wltXiWZf6wUPSi1Fe3ue/o/1Jscp1uK8duOKGZEC82oKr1YVgRiX28Smjj/hrxpFqPwII6mVh/m
	 QNzpSoWpj1CoT/8OZA38YJrB1HYG7qGSeaUe7zsq5PGjZ60pvA9q9qwr0Uh6yVtAsIt9DKgW/3Pg
	 Nd1oVvm/izksylYLMTxx0MoFrljopmlp7JYwjuvpMPy0Dp+AzwIUhaBnrCrpr7NvasceKP855Xm5
	 uCAnlwoh/SHSa8Jv+ET5UuHFBMyAad5OIsG+0MgOepWQ5xx+OqO8eehq85C4uO5gpUww58S0/OE1
	 1Vyz0fkQkY02X8J96srJzWPLgkxEAUKeYe9bEwITuGJ89YTiCg55VK6A8gPavFHBuQQfG/83ToeL
	 PTmrwAqKbcWGsKS+/RPOZAOF16aSPO8FvSAnpfHIHvkEkTjV4=
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
X-QQ-USESPAMBG: true
From: conleylee@foxmail.com
To: linux-mtd@lists.infradead.org,
	miquel.raynal@bootlin.com,
	vigneshr@ti.com
Cc: richard@nod.at,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Conley Lee <conleylee@foxmail.com>
Subject: [PATCH] mtd: rawnand: micron: Enable scrambling for MT29F64G08CBABA
Date: Sat, 26 Dec 2026 22:45:49 +0800
X-OQ-MSGID: <20261226144549.74490-1-conleylee@foxmail.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_064601_244669_8D9DF2D3 
X-CRM114-Status: UNSURE (   9.26  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Conley Lee <conleylee@foxmail.com>

Micron MT29F64G08CBABA is an 8GiB, 3.3V, 8-bit MLC NAND with an 8KiB
page, 744B OOB, 2MiB eraseblock and a 40-bit/1KiB ECC requirement. It
is ONFI 2.3 compliant, so its geometry and ECC requirements are parsed
from the ONFI parameter page. However, the ONFI parameter page does not
advertise that this chip requires data randomization (scrambling) to
limit program disturb on uniform data patterns.

Set NAND_NEED_SCRAMBLING in micron_nand_init() when the ONFI model
matches "MT29F64G08CBABA". This enables the controller's hardware
randomizer (e.g. the Allwinner sunxi NFC randomizer) without duplicating
geometry in nand_ids.c. The suffix "WP" on the tested part
(MT29F64G08CBABAWP) is only a package/lead-free code and is not part of
the ONFI model string.

Without scrambling, writing uniform 0xFF pages (as done by UBIFS padding
nodes or when flashing sparse images) results in severe program disturb
and uncorrectable ECC errors; uniform 0x00 pages also show elevated
bitflips. With scrambling enabled, all patterns read back cleanly.

Verified on HAOYU MarsBoard A20 (sun7i, sunxi_nand.c, BCH 40-bit/1KiB),
test region 0xC0000000..0xC1000000 (16MiB, 8 eraseblocks), comparing the
same board/NAND with scrambling disabled vs. enabled by this change:

  Pattern / test                   scrambling OFF        scrambling ON
  ---------------------------------------------------------------------
  write 16MiB of 0x00, read x3     MATCH, ~4000 bit      MATCH, ~4680 bit
                                   corrected per read    corrected per read
                                   0 ECC failures        0 ECC failures
  write 16MiB of 0xFF, read x3     8/8 blocks MISMATCH    MATCH, ~4310 bit
                                   +16384 ECC failures   corrected per read
                                   per read              0 ECC failures
  nandtest 3 passes x 2 reads      PASS (on clean         PASS
  (pseudo-random data)             erased NAND)          0 ECC failures

Both kernels were booted from SD card with the same DTB. With scrambling
disabled, writing 0xFF produced repeated pseudo-random data on readback
(e.g. b1 41 9d 05 ...) and 100% ECC step failures; with scrambling
enabled, all patterns read back cleanly with zero uncorrectable ECC
failures.

Signed-off-by: Conley Lee <conleylee@foxmail.com>
---
 drivers/mtd/nand/raw/nand_micron.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/mtd/nand/raw/nand_micron.c b/drivers/mtd/nand/raw/nand_micron.c
index 8807b8aade41..476fcc0a5c6a 100644
--- a/drivers/mtd/nand/raw/nand_micron.c
+++ b/drivers/mtd/nand/raw/nand_micron.c
@@ -499,6 +499,11 @@ static int micron_nand_init(struct nand_chip *chip)
 	if (mtd->writesize == 2048)
 		chip->options |= NAND_BBM_SECONDPAGE;
 
+	if (chip->parameters.model &&
+	    !strncmp(chip->parameters.model, "MT29F64G08CBABA",
+		     sizeof("MT29F64G08CBABA") - 1))
+		chip->options |= NAND_NEED_SCRAMBLING;
+
 	ondie = micron_supports_on_die_ecc(chip);
 
 	if (ondie == MICRON_ON_DIE_MANDATORY &&
-- 
2.43.7


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
