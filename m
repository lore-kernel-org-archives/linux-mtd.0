Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F3EF606A682
	for <linux-mtd@archiver.kernel.org>; Wed,  2 Dec 2026 20:41:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=USH0ut/Y;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=om/xSLbc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lwcQHehNFjOoEk/dDjUGfNCOGmwffwK4uVfhnWaeAgo=; b=USH0ut/YDF3BIkMtFhXo3a7ghU
	Mk8soF2hdF3ksF6BXxev38lJjZzGMsjDESFcuEzBO3OhF3bbOguWh4P1NK/xtMvQ3sfMvUpHaRfFc
	TC3i3d8uE3gRbKeP5eGnSgqw1kzWsYcMinaVYbu9aMA31NB3DPAk88AJdeyrrnoTqEASG092/nLhv
	7qJ+Xw4ihLhxQpCg4t0eZCzFjJl6hXm+xIS4WubsC/RlUhWVvFwPa7X09CZ8tGjg0Js9kJzTCc5/X
	1kgPKVuVxtmYKubcRtqgSoLDsqZOwlyTc1ZtNLCtBbdOl74zZDsVjaGFpTiI0vvw/vU55VHh9XFPO
	yF5DhbxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYr8V-0000000Cl8s-2g17;
	Wed, 02 Dec 2026 20:41:07 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYr8R-0000000Cl1l-1iJY
	for linux-mtd@lists.infradead.org;
	Wed, 02 Dec 2026 20:41:04 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so112007675e9.1
        for <linux-mtd@lists.infradead.org>; Wed, 02 Dec 2026 12:41:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796244061; x=1796848861; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kY8BmLVqyTagEjC/Ox5c/+62NgTWaN+7n1iEb8wHR/M=;
        b=om/xSLbc/ipBw4CIKtkBpSybGEipNvzPMjMWrsJCMcRxWFtExL8t+x808dUldbokdX
         mIsMAahv2jUvDgaM+o5ttxsj8WA9OT4uSt3cZv0AVDSLGZr/kZHcCVXvnhKZcQkNdVgq
         cvbZYGykdiW0qOB4q7pWXBSOi7wIdAmTp+UDM9XstRP9Hfb7QU5jzhpC00N/O2HKUpj9
         ZpuZ3UTdRDuAplpzh3LfhT0BO+5PZhEAl/i5rhgbwo0a4De0RWuR0A05MXpsnAlXZ5CC
         t11g7sUp+zPxLmOsM2QMPwW4iZ6ONRD2jjouh+o9fXDrEOZEgN4oDma21Gbwg+o3RoC0
         eI3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796244061; x=1796848861;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kY8BmLVqyTagEjC/Ox5c/+62NgTWaN+7n1iEb8wHR/M=;
        b=TTe+P+NJlmkOPuVCVJGFOjWb7QnvT61cryrdEmWuDgxtJ94I8kUvO7qc+XhtyPsJLR
         W3leQYS/Kz7gkxMQyjbFj5HDjPs6GI0pOZzUmYV3PRVssgGJRfyhKOvef6y41yzZYX51
         MN2qaN15sDHLGDDEiLIFjW6eP2ofbORykxvl3w68R+gHOLCWXfOyK4Nz4QbvkSFn4W9J
         X/2o/Kugqn28hxoOTynohmDVgsYoWTno0tGX/6JcAPhRhDsqMhobHVx3eesdXp8EJbaD
         WoN45ayYM6hUx8wI8w7FEbDz27ZNc/hc9GOY7Jc/aqy+hm4nynctewnZ13HiqNsloo35
         1F7A==
X-Forwarded-Encrypted: i=1; AL+hErF1EkFg21NJlXEyny464x5nouYKPcSb66lVTW8/y+ICNEUwO7oUgqGZT07326K8vOHmhQmuHmTNVJ8=@lists.infradead.org
X-Gm-Message-State: APuU4Z/JLVixa/RW/f5TF8rhFjxc7ZGqNaPgBvUg+re8i8JqG0DUckfP
	GBQ8/HZoU7Glk6Cgx2fFtbFKrm3Bf6vkgvb228vQmXdfcsJf2rbwuHoO
X-Gm-Gg: AZFdTZffGUdBhKsyWpexQsFshVGzJE3ZxzD+CMXiWzdkoL80PnsqiKHPdxJADDSPKoO
	J4F/19pMQr0E+8CKEoi4Npmsby150H5xHKzAVFGnHakA6uM8W7uJ2rf1a7SZ0hD5rB7IgkJSlJe
	keGbMN1wtBVZXHBCRdtU0m8Ejz0JWG4OIpwKj7Qo8N6zaEB2vlhBAGUmxmOH+xsDUItF7V3cLtJ
	wLZF8ytR78/FPUjcrTkhGlEtCE6NTyWBVk1+9z9KD0fO/NaP/0Iq0e2dbshzOL8Oa5mLIN0yxfE
	2t7LlCQ8h+k24W6WVZr+yGHzC++GOLdvcOu6F3Nn9SvCQRn+i/vq1tDANI4SRh/wUcjjXTvXH42
	4G9NrrVKHRPn2uk163L4lbeORymY5jlKn8quo8X/B9Uo6So3VHicZULN85Xqxr2cuxT+7ykO1kZ
	H21gbW7N1h433jbU7SPWbma/GSZ/sxNYa9Oa4pJzvzeN48l6deDBrHA5Owyw5Vc4GEpw2WVmouH
	o2/B/+2JvJFzTOas2Vga5glan4mSpvj4zeZKvZlFcIgtM/dxTqb5n9AzneTtc2cljMyex7UuPdu
	meE+uDCA1VzNiRKo3vztFfOKE8W6OOQM4r9rlq5jup5eYr4LAoEaB2czYjhC
X-Received: by 2002:a05:600c:a317:b0:4bb:a5f1:fb56 with SMTP id 5b1f17b1804b1-4bba5f20897mr456714625e9.26.1796244061491;
        Wed, 02 Dec 2026 12:41:01 -0800 (PST)
Received: from [192.168.0.253] (3EC96E3B.catv.pool.telekom.hu. [62.201.110.59])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb90655f5asm803940625e9.1.2026.12.02.12.41.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 12:41:01 -0800 (PST)
From: Gabor Juhos <j4g8y7@gmail.com>
Date: Wed, 02 Dec 2026 21:40:42 +0100
Subject: [PATCH v2 7/7] spi: spi-qpic-snand: use the common
 'qcom_nandc_read_stats' structure
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261202-qpic-snand-use-common-functions-v2-7-5dab26aeb815@gmail.com>
References: <20261202-qpic-snand-use-common-functions-v2-0-5dab26aeb815@gmail.com>
In-Reply-To: <20261202-qpic-snand-use-common-functions-v2-0-5dab26aeb815@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Md Sadre Alam <md.alam@oss.qualcomm.com>, 
 Sricharan Ramabadhran <quic_srichara@quicinc.com>, 
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>, 
 linux-spi@vger.kernel.org, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Gabor Juhos <j4g8y7@gmail.com>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_124103_476834_02CC51CD 
X-CRM114-Status: GOOD (  13.41  )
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The 'qcom_nandc_read_stats' structure defined in the 'nand-qpic-common.h'
header and the locally defined 'snandc_read_status' structure are
identical type wise and both are serving the same purpose.

Drop the local structure and use the global one instead to reduce
duplication.

No functional changes.

Signed-off-by: Gabor Juhos <j4g8y7@gmail.com>
---
Changes in v2:
- No change.
---
 drivers/spi/spi-qpic-snand.c | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/drivers/spi/spi-qpic-snand.c b/drivers/spi/spi-qpic-snand.c
index 12a0f0bdcfdf6..36bbcf30313c7 100644
--- a/drivers/spi/spi-qpic-snand.c
+++ b/drivers/spi/spi-qpic-snand.c
@@ -64,12 +64,6 @@
 #define BAD_BLOCK_MARKER_SIZE		0x2
 #define OOB_BUF_SIZE			128
 
-struct snandc_read_status {
-	__le32 snandc_flash;
-	__le32 snandc_buffer;
-	__le32 snandc_erased_cw;
-};
-
 /*
  * ECC state struct
  * @corrected:		ECC corrected
@@ -621,7 +615,7 @@ static int qcom_spi_read_last_cw(struct qcom_nand_controller *snandc,
 
 static int qcom_spi_check_error(struct qcom_nand_controller *snandc)
 {
-	struct snandc_read_status *buf;
+	struct qcom_nandc_read_stats *buf;
 	struct qpic_ecc *ecc_cfg = snandc->qspi->ecc;
 	int i, num_cw = snandc->qspi->num_cw;
 	bool flash_op_err = false, erased;
@@ -632,14 +626,14 @@ static int qcom_spi_check_error(struct qcom_nand_controller *snandc)
 	snandc->qspi->ecc_stats.corrected = 0;
 
 	qcom_nandc_dev_to_mem(snandc, true);
-	buf = (struct snandc_read_status *)snandc->reg_read_buf;
+	buf = (struct qcom_nandc_read_stats *)snandc->reg_read_buf;
 
 	for (i = 0; i < num_cw; i++, buf++) {
 		u32 flash, buffer, erased_cw;
 
-		flash = le32_to_cpu(buf->snandc_flash);
-		buffer = le32_to_cpu(buf->snandc_buffer);
-		erased_cw = le32_to_cpu(buf->snandc_erased_cw);
+		flash = le32_to_cpu(buf->flash);
+		buffer = le32_to_cpu(buf->buffer);
+		erased_cw = le32_to_cpu(buf->erased_cw);
 
 		if ((flash & FS_OP_ERR) && (buffer & BS_UNCORRECTABLE_BIT)) {
 			if (ecc_cfg->bch_enabled)

-- 
2.56.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
