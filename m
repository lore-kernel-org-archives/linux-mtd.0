Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA16E606A32C
	for <linux-mtd@archiver.kernel.org>; Thu,  3 Dec 2026 02:36:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vJcLUWgU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oZvnYpGp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=5IigxcfcPLp7uNMpOIC16Nim0Zn0DnbQP5cK8DpiXrs=; b=vJcLUWgUdJLHXtKEiC7AgEn/+1
	9aGd0Uzjd2Lhb6PpExI/Tovs3Bg1Hc6IRc9csbr2NHsf4VIpsjj4E9wF0mf4Bflbqevam3Sd26xlM
	qbe/FKHYGln2/rd7fzA6YQHz5Os+iOIav/yHfDILEvuFhrDt+R1gVdKYS3F6uVHy8DapYuFnPJIzn
	pc4Bd+k0utccgaRXZ+Ov6MAdJ2gPjDW3kRk2rerkOV0jyHSaS7RFO9GwvZxPKRhsnRnvvKQLsqGJC
	LwzketIxXLl8XxRW2rUbiUZSrfmXy5yr4vWkgBalg6uEvlg1F17Kf1702KCc9GQPnPIdQ8o9vBwIj
	Sx/m2/cA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYwgI-0000000DFQH-2B2g;
	Thu, 03 Dec 2026 02:36:22 +0000
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYwg8-0000000DFOr-38hZ
	for linux-mtd@lists.infradead.org;
	Thu, 03 Dec 2026 02:36:19 +0000
Received: by mail-pl1-x62a.google.com with SMTP id d9443c01a7336-2f0414c1062so83227125ad.2
        for <linux-mtd@lists.infradead.org>; Wed, 02 Dec 2026 18:36:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796265372; x=1796870172; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=m+2mUIz/ByRdOD5vmZ7fsNhzDNrdAl6j8HyOivjZUQ4=;
        b=oZvnYpGpgzhzVwTp7d8iws1qUZyHuErFq9vzVR8BD9SaTRuzP8qFbj2p9nwoOCZaOE
         UZm0BLO6fWNpnPqW1AgFaWTlKSh3L+D5NaQPnQvykI2Go5g6ATO6SmfOFm9ZQVm0jLss
         cudk2dKbPewILv6fy47QmzRpbrwYAu3lrBc8AxxHmcfRctyr+DRiGPhypQ+wDLt5xpsr
         4AlUSBpQ0ZEge9h6l245G7I6oy0nhSk11DTy+LCpaB/XI0meQRCH2ORbNyOCzfSYUZuW
         qYGLeUAemuDod7DgYsHjcEzlDJEHzGdHwbHPCUmd9/zZ4Po7Qnr7kkn0wN+I8IYuaBzz
         y4cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796265372; x=1796870172;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m+2mUIz/ByRdOD5vmZ7fsNhzDNrdAl6j8HyOivjZUQ4=;
        b=z4Fi5vjtAlbwNiapI8GTt+uhFSlgImlVByB00hoaht37tjfGjQF0QJ9CFSj4iOxwUs
         JNBxH/aWc5w9Pvd3CRZIpUPorLSDwnZQfJIbqpNs/j7IS/h7s3dcUYhQx5Ee1LXJ9A+R
         yfIAfZezHjE35Wcnp1ZkTWcNCtm9SeWS8e+4nTMH5b0J79dOUuAr66L7uofon/zIpOfa
         7uKDCpxVMnun5YeKUxVovmaD8gBJJll9xdnmX3K9NeZQgI1cZ9fZUt+jzGdCJVNzrff2
         JZojX07puk5qNARbOymWU+h0TeOEhbRUhezKdhi0vandDtHCqZespd5ueUgwi1umWuqA
         V9Ag==
X-Forwarded-Encrypted: i=1; AL+hErG37VyIoGGINLl6H0yWYuKHyzGhqVvn5AvZZzgRwoIx2xIxBAbHPpk/E6O97iZACIUajeWihSWTI/g=@lists.infradead.org
X-Gm-Message-State: APuU4Z+k+OkCxnetJV9pk3YsJfA5zcrhk93BQIpeAQHGIYFv8W5UahPM
	hyDlbrYMm07+RcvdLCqX8QnbwfbJZNsoa0j7DSQKHGwXa+IFikalLjQA
X-Gm-Gg: AZFdTZfdq+ne4xxHLl9eYt0q00GU/MLzG3WogcWaRSrUIKVypp9W378klGkDgLXi+ZY
	CBKAtrXavvizCg3evPhEopa0wgBRs77C6EZMSsLt+0am+hOv6KKUMb8aYslQlslk6LumNrlxgES
	EBuJA9vgUVcfm+k1sMO4cakueVP1pnb76y0vK4LRGCFKkHQPhynAIPCNsEYW0S7TGcVTQuHKTG4
	78jMlb/JNUFgHm6EY4CruJgWFJQr6GVW2DqqwZFe9RaKscqPg0ScY956B6fPKUgj9X1BK1lcNzj
	NfwuxaSJD/V5d4cAOUuyG54hzXoIwJKjDeP9d/4eBV/Yu3P5GSyDWfKI54UmUtVzdzM+Z2U2KJO
	5/FWSRynlUWFXMEFeEZG3YHK5mRtOIcfBZaQBv4duk6i8XT/MBjqhYmcFQ/fY7s1JRADcAjC0IY
	Ct5lg03YqOReSWn8uu0pFgvSJStLlGnks2WeSYR4cOApCsO+wx/aViQVfOEceiSmOc4/J0pBujS
	8J7U3nFqRfbFI4/Yr7b5Jqk8RvdnLpdH9OrHPOfUuahOT9bkzvWgfEVzsC7yM0RLfubvFGdI3Ua
	ZGgzs6OPEqqLxcr2PMEh1nPlQbt+gNp8N8nth/rM5oZ5V8lUKGWgHcnHcmQ5+GszWPl6fQ==
X-Received: by 2002:a17:902:f546:b0:2f0:3123:8990 with SMTP id d9443c01a7336-2f03f17dfe3mr405058785ad.50.1796265371587;
        Wed, 02 Dec 2026 18:36:11 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f162738c93sm40213975ad.43.2026.12.02.18.36.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:36:10 -0800 (PST)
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
	stable@vger.kernel.org,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH v2] mtd: spi-nor: sfdp: check the length of the Sector Map Parameter Table
Date: Thu,  3 Dec 2026 10:35:29 +0800
Message-ID: <20261203023529.3266848-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_183618_146281_F093CDE4 
X-CRM114-Status: GOOD (  19.46  )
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
from the table itself. None of those steps is bounded by the length.

A configuration detection command descriptor is two DWORDs, the
command and its address. If the last DWORD of the table is a command
descriptor, the address is read from one DWORD past the end of the
buffer.

Each configuration map header is followed by SMPT_MAP_REGION_COUNT()
region DWORDs, and nothing checks that they are inside the table. For
the matching map, spi_nor_init_non_uniform_erase_map() then reads up to
256 DWORDs after the header and builds the erase map from whatever it
finds there. For a map that does not match, the index skips over the
regions, and since it is a u8, a region count of 255 adds 256 and
leaves it unchanged, so the loop never ends.

Reject a table that is too short for what it describes, checking every
map rather than only the matching one. The other optional table
parsers already check their length. The table is optional, so this
isn't fatal. The spi_nor_parse_sfdp() warns and carries on.

Fixes: b038e8e3be72 ("mtd: spi-nor: parse SFDP Sector Map Parameter Table")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-246907@kernel.org
Signed-off-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
---
Changes in v2:
- Check every map descriptor, not only the matching one. A map that
  does not match can also run past the table, and its region count can
  wrap the u8 index so the loop never ends (Sashiko AI review).
- Link to v1: https://lore.kernel.org/r/20261203014046.3154332-1-ericyunlinchiang@gmail.com

Notes (not for the changelog):

- Testing: I have no flash with a Sector Map table (the part on my
  board, an mx66l1g45g, has none), so this is not runtime tested on
  hardware. spi_nor_get_map_in_use() was extracted unmodified, before
  and after this change, into a userspace harness built with
  AddressSanitizer, followed by the reads that
  spi_nor_init_non_uniform_erase_map() makes:
  - a table whose last DWORD is a command descriptor, and a matching
    map whose region count runs past the end: heap-buffer-overflow
    (READ of size 4) before, -EINVAL after;
  - a non-matching map with a region count of 255: the loop never
    ends before, -EINVAL after;
  - a non-matching map whose regions run past the end: -EINVAL before
    and after;
  - three well-formed tables (a detection command and two maps,
    selecting the first or the second map, and a map that exactly
    fills the table): the same map and region values before and after.
  Built for ARM (aspeed_g5_defconfig) with W=1, no warnings.
- Tool use: found, and this change and its test drafted, with the help
  of an AI coding assistant (Claude).

 drivers/mtd/spi-nor/sfdp.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/mtd/spi-nor/sfdp.c b/drivers/mtd/spi-nor/sfdp.c
index a9668c83ac5e..f2ac82420384 100644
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
@@ -804,6 +810,14 @@ static const u32 *spi_nor_get_map_in_use(struct spi_nor *nor, const u32 *smpt,
 	 */
 	ret = ERR_PTR(-EINVAL);
 	while (i < smpt_len) {
+		/*
+		 * The map header is followed by one DWORD per region. Checking
+		 * every map, not only the matching one, also keeps the u8 index
+		 * below from wrapping.
+		 */
+		if (i + SMPT_MAP_REGION_COUNT(smpt[i]) >= smpt_len)
+			break;
+
 		if (SMPT_MAP_ID(smpt[i]) == map_id) {
 			ret = smpt + i;
 			break;
-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
