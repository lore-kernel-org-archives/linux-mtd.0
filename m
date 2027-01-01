Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDE78606A31F
	for <linux-mtd@archiver.kernel.org>; Fri,  1 Jan 2027 14:06:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zQNwm0Od;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jTBSsIc5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=cT0Kf+wyXrF0Rb7XkQbtPWHPnmgCKsCFIdXRMpf6q0c=; b=zQNwm0OdjL/FEE2vJwNyX/6HOF
	qfgJI6R3oZUN+YKzebjZ4Y/p+DjbrcFHmoDfLdd8re9/nPq/nHjG5rreR4mHej8wfg+R0Hi3Ru4fg
	uuIMxlthTWqnC0cf/fTQSLiVVDLBWCSKZrOFPD7Qdzz532FtPIaT4JEjhwjBtRtLf8h4ccJCzuvY1
	8ciV3DxJZ3eQlro1hvpWUbxBNhbZjTB4Zsc3rz6Q7V+rUvXGPWNT0HSNqYSrG5ciLOz/gACZXLlrS
	mvsdRWeUpAbyPL4NTadwY2kMvO0xoyOOf/7oMsQvIUrpodigChEhpSNL0ZMAsArbUgwQ1a0+EF0UB
	S9MJiz3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjdGa-00000001YTX-2ksk;
	Fri, 01 Jan 2027 14:06:00 +0000
Received: from m16.mail.163.com ([117.135.210.3])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjdGU-00000001YRm-31jE;
	Fri, 01 Jan 2027 14:05:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=1T
	LYoO6RuM9DMPpLasw5eNsp0Fp2cidF8ZhBtud77vc=; b=jTBSsIc5rQEI6ZQsU8
	KZOeV4uVyic/1jMhcAmOKiuKhFB3pnllGCC37t0HkdtHANmWPUXDPsJBy+OKmR+o
	D7mtAHV2+4B8UpE9IeYsEtzQLUBUD9lxrrf+EHXL8XI02oedzweVb6EXrd4ohr6C
	7YDV2rfTIKIlQwLbvjmobsV4g=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD3_ySPsjdrMLj2Sg--.64644S2;
	Fri, 01 Jan 2027 22:05:04 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: richard@nod.at,
	miquel.raynal@bootlin.com,
	vigneshr@ti.com,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com
Cc: chengzhihao1@huawei.com,
	linux-mtd@lists.infradead.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] UBI: fastmap: reject fastmap with zero EC count PEBs
Date: Fri,  1 Jan 2027 22:05:03 +0800
Message-ID: <20270101140503.3171396-1-junlin_0118@163.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wD3_ySPsjdrMLj2Sg--.64644S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tr1rtF4UuF4xAFWfZw4rAFb_yoW8Gw4DpF
	ZY9rWI9ry8Jw1xJwnrJw1UuFZ8Xw48AFWIkFyft34Yvan8Zr4UCr4rtayUtFWDtFyvya42
	qrnrW34Dur4kAr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jGPfdUUUUU=
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC+BB5DWs3spB4lQAA3P
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_060556_111439_4801E4A7 
X-CRM114-Status: UNSURE (   8.63  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ubi_attach_fastmap() computes ai->mean_ec via div_u64(ai->ec_sum,
ai->ec_count) without checking whether ai->ec_count is zero. A
malformed fastmap image with a valid CRC32 but empty EC lists leaves
ai->ec_count at zero and triggers a divide-by-zero oops during attach.

Guard the division by rejecting such fastmaps via fail_bad so UBI
falls back cleanly to a full scan (drivers/mtd/ubi/attach.c already
guards its mean_ec division with ai->ec_count).

Found by LLM-assisted static analysis.
Compile-tested with W=1 on x86_64 and verified on x86_64 QEMU with
KASAN and lockdep against a crafted fastmap image on nandsim (not
tested on real flash hardware).

Fixes: dbb7d2a88d2a ("UBI: Add fastmap core")
Cc: stable@vger.kernel.org
Signed-off-by: Junlin Li <junlin_0118@163.com>
---
 drivers/mtd/ubi/fastmap.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/mtd/ubi/fastmap.c b/drivers/mtd/ubi/fastmap.c
index 3f9fb7c18..5afc5d65e 100644
--- a/drivers/mtd/ubi/fastmap.c
+++ b/drivers/mtd/ubi/fastmap.c
@@ -685,6 +685,11 @@ static int ubi_attach_fastmap(struct ubi_device *ubi,
 			goto fail;
 	}
 
+	if (!ai->ec_count) {
+		ubi_err(ubi, "bad fastmap: no PEBs in EC lists");
+		goto fail_bad;
+	}
+
 	ai->mean_ec = div_u64(ai->ec_sum, ai->ec_count);
 	ai->bad_peb_count = be32_to_cpu(fmhdr->bad_peb_count);
 

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
