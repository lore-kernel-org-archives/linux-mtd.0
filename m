Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AB7B606A322
	for <linux-mtd@archiver.kernel.org>; Thu,  3 Dec 2026 01:41:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z1/g5bDy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vP20hc6P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=lxa2+tUA1jIY43Y1ue/WpaMi3rgYQe90El5tDyaQLQc=; b=z1/g5bDyT0D0ha+DDzqcUYmMCA
	wo2Bl1XMgq6ZRozbpA9KSBJr0gaWjs2ry8Vf5mCqvmHWqjCDlEMzCcrhCOZY1xmeAG7KC8/QnZhRo
	ZonwlqWK0ZPk6ekPSdsDmbvOMuojR+XH3P9viN85lcplL70f0TknIbAOBr78+0yDEXXbA7jN3MRx1
	Ab9p1rYaqPqcQ1V6uhxMp4irmeVCwQol5l+rOhPo2xMzxmZHIZJ2Q5TLBWt8axiv1r8431bxoqePp
	5gFRBWTtBBRjlft426MPwLr+mmGaxGT3RyZ260nSJVWV7OGiDL0ANLIJb+rAhgAL7HlN28TliHp++
	pwvbTExw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYvpF-0000000D9VZ-3Ph4;
	Thu, 03 Dec 2026 01:41:33 +0000
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYvpD-0000000D9Ul-0DjN
	for linux-mtd@lists.infradead.org;
	Thu, 03 Dec 2026 01:41:32 +0000
Received: by mail-pf1-x42d.google.com with SMTP id d2e1a72fcca58-8b5c3288e6cso5495703b3a.3
        for <linux-mtd@lists.infradead.org>; Wed, 02 Dec 2026 17:41:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796262089; x=1796866889; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=V0tHf3zico7xpQ0mLfy2n8l2oSYK1SjDXNwDjEz8O6E=;
        b=vP20hc6PsWLb6iXsce2azKQeFMfnIYAduvdOvUudEZEkmveEV4fu/Xs0kWnzYh+t9d
         yoAlaxt9mFEKOH8rYC1MTETXmx8s1KpJM42bHDXguJjOp5KEQEcVWIobHBiqP01H2hnI
         jyTIOypfYPxT6OIKoMZBc+xJMSUbQBBT0FXT+zs1CSd274vbDWqcdMqGyYPKzXFbOkcN
         mGhM24alG9JC/3Q9E6Soc+lHS8zxRaWJwQXSAiLfbq1ApKF/oHqfc5nU+t1rgY8gqEl5
         5uwJdD0HuTAkfApbjy0tSeBb+kkfdw0Zzc3o5p7TG5H5CbR9kBIXMKCufTNA3E/aXGkO
         2mvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796262089; x=1796866889;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V0tHf3zico7xpQ0mLfy2n8l2oSYK1SjDXNwDjEz8O6E=;
        b=Vdpw4MgK5VFzQVXCyLxECOnZrJrghFt6MH20zWdbof7H88jfhKy6o8Yj7GO2jvicMF
         2eyiokxzHhKUDWYelaYHOH9P8vLqqlz6BCLqIxymGh1gY16gL2uXg1EvJY4IYrX1Og7q
         AU+TMTxXg+xs/RZTH7Fdo1TDmyxT4ye/AgYJVOK0S94xcWpYhHSqv1UQhhfYcqzKi9Np
         dy+8wpMLyMXyXGzQaTlZg6xR60xFXCpisK/bvLu493M/AoY36Ez3Y0HIhf435xr2uBVq
         jojQtsROL/iNZbkXyHjsVpftB37DSZAO235Z8bBTEkDZpBBycvP9qHQQiRNkTNbcPQ1V
         MVcQ==
X-Forwarded-Encrypted: i=1; AL+hErFz91IsKmPw69J958TrNo/u24rEvz7eu0orLvQDMflQZtPxKKudlJ3VNO24ztrvZddcBzpPUpbkoOI=@lists.infradead.org
X-Gm-Message-State: APuU4Z9necga0x1vIVXDJxVCciu+ptSPw6QrpVSRN9vUpb2rENHrSfwO
	Yt+oMqEPOy2x+UKjJpO3Bio2RLeh17LuSUOnMlO3CeqQB8ZRb49MEVO0
X-Gm-Gg: AZFdTZcCBVxUgpYquH2TvDwR3Zhct2sPfDW9yc3nHSpb7qn8eH5xmfkB321AEyPZlDW
	bJuHgpVv7zFi4T7MRiIbACskUi+a08nQ86PXYQdOdj8lcTYmswKNNKzgZ/AkkvMbkQh1O2GRj+s
	k4hbWVXaVBkl/mLqymyJCbOuYzVglUBeKx4AMA2NpozyBzZ+qXn+AfEWuI83QLkI8NElDo3Shhd
	Qs9aMd/B8bM2H/ud7kojAUiCP9b7JyRO1y3EtkMm7D8QMq48MtPL1/gB2zw1hwCc2qYv/jwQaCR
	ORNoM1kBihoxA8Sn7TvszbKBceeSCmR6SOCTBIJQbBkYvCyaDgH2ltmU5ne8CfaGM3wUswBQHag
	zFZIXjdkOUAV0v/chVZP8pYAO6cxM8eABeHFLc6ygS0pOVVnqg942NlqCTN9j1nE2dIzlSuwJFT
	KFr50cejdYjzOLdZHRxMY3I5A6rOseFTjOZUbdGsUdwFICt08WlzsuWJmAsFTXrAWcHxPjuHb7Y
	6x9pN82uZBMajkV3WQyl3HBQdu+qR0ae0EZfc/OyC/dRa3LWNf2nMbJlmtgdMXsHdxoYJIJ0p8/
	cC5UcHwcK0IL5L4irSxLn5PBafpHsrpjeZ0vP5XvJGiul1liFNbw1Q9yrzF3M6LehbGaO+tDaAH
	Q79o+lpzr62JAr6I=
X-Received: by 2002:a05:6a00:c346:20b0:8dc:aeb3:6802 with SMTP id d2e1a72fcca58-8dcaeb36965mr532067b3a.3.1796262088492;
        Wed, 02 Dec 2026 17:41:28 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285c05fsm22963089b3a.17.2026.12.02.17.41.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 17:41:28 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: Pratyush Yadav <pratyush@kernel.org>,
	Michael Walle <mwalle@kernel.org>
Cc: Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] mtd: spi-nor: sfdp: check the length of the Sector Map Parameter Table
Date: Thu,  3 Dec 2026 09:40:46 +0800
Message-ID: <20261203014046.3154332-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_174131_094147_ED7DCC63 
X-CRM114-Status: GOOD (  18.37  )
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The spi_nor_parse_smpt() sizes its buffer from the table length the
flash reports in the SFDP parameter header, and
spi_nor_get_map_in_use() then walks the table with indices that come
from the table itself. Two of those reads are not bounded by the length.

A configuration detection command descriptor is two DWORDs, the
command and its address. If the last DWORD of the table is a command
descriptor, the address is read from one DWORD past the end of the
buffer.

The matching configuration map is returned without checking that the
region DWORDs following its header are inside the table. The
spi_nor_init_non_uniform_erase_map() then reads SMPT_MAP_REGION_COUNT()
of them, up to 256 DWORDs after the header, and builds the erase map
from whatever it finds there.

Reject a table that is too short for what it describes. The other
optional table parsers already check their length. The table is
optional, so this isn't fatal. The spi_nor_parse_sfdp() warns and
carries on.

Fixes: b038e8e3be72 ("mtd: spi-nor: parse SFDP Sector Map Parameter Table")
Cc: stable@vger.kernel.org
Signed-off-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
---
Notes (not for the changelog):

- Testing: I have no flash with a Sector Map table (the part on my
  board, an mx66l1g45g, has none), so this is not runtime tested on
  hardware. spi_nor_get_map_in_use() was extracted unmodified, before
  and after this change, into a userspace harness built with
  AddressSanitizer, followed by the reads that
  spi_nor_init_non_uniform_erase_map() makes:
  - a table whose last DWORD is a command descriptor, and a map whose
    region count runs past the end: heap-buffer-overflow (READ of size
    4) before, -EINVAL after;
  - three well-formed tables (a detection command and two maps,
    selecting the first or the second map, and a map that exactly
    fills the table): the same map and region values before and after.
  Built for ARM (aspeed_g5_defconfig) with W=1, no warnings.
- Tool use: found, and this change and its test drafted, with the help
  of an AI coding assistant (Claude).

 drivers/mtd/spi-nor/sfdp.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/mtd/spi-nor/sfdp.c b/drivers/mtd/spi-nor/sfdp.c
index a9668c83ac5e..5c3774ffad69 100644
--- a/drivers/mtd/spi-nor/sfdp.c
+++ b/drivers/mtd/spi-nor/sfdp.c
@@ -774,6 +774,12 @@ static const u32 *spi_nor_get_map_in_use(struct spi_nor *nor, const u32 *smpt,
 		if (smpt[i] & SMPT_DESC_TYPE_MAP)
 			break;
 
+		/* A command descriptor is two DWORDs. */
+		if (i + 1 >= smpt_len) {
+			ret = ERR_PTR(-EINVAL);
+			goto out;
+		}
+
 		read_data_mask = SMPT_CMD_READ_DATA(smpt[i]);
 		nor->addr_nbytes = spi_nor_smpt_addr_nbytes(nor, smpt[i]);
 		nor->read_dummy = spi_nor_smpt_read_dummy(nor, smpt[i]);
@@ -805,7 +811,9 @@ static const u32 *spi_nor_get_map_in_use(struct spi_nor *nor, const u32 *smpt,
 	ret = ERR_PTR(-EINVAL);
 	while (i < smpt_len) {
 		if (SMPT_MAP_ID(smpt[i]) == map_id) {
-			ret = smpt + i;
+			/* The map header is followed by one DWORD per region. */
+			if (i + SMPT_MAP_REGION_COUNT(smpt[i]) < smpt_len)
+				ret = smpt + i;
 			break;
 		}
 
-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
