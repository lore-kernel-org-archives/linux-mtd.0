Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46EC3606A33C
	for <linux-mtd@archiver.kernel.org>; Fri, 18 Dec 2026 10:11:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T75eWv69;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QxtrRpik
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3XXOMbLOR6TdrZWEHB6st6mrU5ip/1rgOeluDTeuIPE=; b=T75eWv69DQ2+T5VhIuXhOm6mll
	861iQlJTo6nt5aRwenJhKH1MqRHxmbUlKWenYuKDER9hoEo2CKRQqM2/z0IlZMYzl+McXXVUwpoOw
	MRchz8ACnRDKWVFFn1mYPQCeOhL79ipyz9L2siNnEwcRKj4hyqCwfHmmPnBQcwMFl+JoS/TSY2UkM
	x1Y47A4aW1/IUGwgXuwIoIhfQ6VvjlTc80kL7j1ir5mG4A8CyCWCguczKtp5ZIEOOYm3ZBkAYP1H7
	LJprMWKNL1jAQFM0Fr3GlnlcJ+j2kpNq8i6+wHmZjXIpbRXwxcMi5DRrE2o+70QE7Qi5xB3iykQcl
	2Pm2i2RQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUvk-00000001zBs-3rPc;
	Fri, 18 Dec 2026 10:11:16 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUvj-00000001zAu-0JSt
	for linux-mtd@lists.infradead.org;
	Fri, 18 Dec 2026 10:11:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CBF7C44F0A;
	Fri, 18 Dec 2026 10:11:14 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797588674;
	b=Fnhcp21Xu5pO48vNLVcSeUvjQ+0ALmMqBDbHpkSRMYsPPpTzcvsaUcTYS4PEJovNUc5F
	 PPbvxsFZRj2nYhellKmLAYjLYII95KPPWl6afMxrM8/fbOuGjiW2Xw85Uc7xGKefGlK3s
	 l4k3Diw1Kh6fvIu2Ck/rR3hds/YKO66I7LDdl3mV5vGM9ylSmCX0Xm9JbcqkSSXBKDJxr
	 jC1FdBaADhus01ZUK04/QQfFdEf8zQqbIwZyQken+UY309ZmQ/edhNrlW6LqI6x+/e40M
	 e9RfKxbLiODY3UOogFER2THqJawnZab1vX+e02OCqv2fQ0DXwsQLkLPGgfvREnYKL0w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797588674;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Yrd5amX0Yeh3qTx8J/j+e2GMnuBEiyEyJOwFcHmxmpg=;
	b=n6aTID3fnM735Okuft0ntOSYcWOALKwAfOIQHKI4GKZuwNHWu7ij7VVC1FXFiQqItYz/
	 nzWfFME/ycPlKlY5/s3Q7BOTMviM+B3QkHSXjPijOfkie6WpKotfvEqcvWkJx3iALKONC
	 9DS5Zc57FY8OVVHPpyNarbzHyOKWm/mJonKCiA72JC3zb/T2mJ4gFTnzAhcUZf3t0TYTI
	 i2sZgUkbMky/6jtY99E/cK15gHzzeW6U9j7TjsvhAn2stbe4HxptPj1kKFUsXvap0TsWG
	 ChSZkyr02y5COcxgo/DmajERBZCskL7I/0iB+W0Am2TPoCZj/HOOkCcRlNRpmx8WXvw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3B9E41F00AF1;
	Fri, 18 Dec 2026 10:11:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797588674;
	bh=Yrd5amX0Yeh3qTx8J/j+e2GMnuBEiyEyJOwFcHmxmpg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QxtrRpiklXc343GsLUGbFDpu//ZSBz4A78gRpCUfEMT7fkDwDUUTpE4VRbuvhm2Wd
	 P/f78G91xBGqNIqvCgeIuPgXoMZR1HGYlMVCz9KlvvkBDjEiMglRIR+404OYYZd1nq
	 g21uzSQQUYrYlZUqLqEAAcX7Gxp2ik9GUXDpsXrbGNFGJxavO3foCtXJSYQr7nHRdX
	 kkhZdBWNlUEdW0A5v8wluLxKqitq0WMo317xJT6dz/Wuu+p+Lm5/dB/Th2RX0P3u/C
	 VAaHIVkSfIMF/JPC8P6YF+mtORJ3+4c8JFPb6+HTbfZR7GvyLvusYZmKT8dq8j8Yi9
	 WmdJbf1K2CWjA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C0550551FC;
	Fri, 18 Dec 2026 10:11:11 +0000 (UTC)
From: Eric Yun Lin Chiang via B4 Relay <devnull+ericyunlinchiang.gmail.com@kernel.org>
Date: Fri, 18 Dec 2026 18:10:25 +0800
Subject: [PATCH v3 1/2] mtd: spi-nor: sfdp: keep the multi-chip dice when
 the SCCR map comes later
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261218-b4-spinor-dice-v3-v3-1-4d2893a62235@gmail.com>
References: <20261218-b4-spinor-dice-v3-v3-0-4d2893a62235@gmail.com>
In-Reply-To: <20261218-b4-spinor-dice-v3-v3-0-4d2893a62235@gmail.com>
To: pratyush@kernel.org, mwalle@kernel.org
Cc: richard@nod.at, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, miquel.raynal@bootlin.com, vigneshr@ti.com, 
 tudor.ambarus@linaro.org, Takahiro.Kuwano@infineon.com, 
 Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797588639; l=2004;
 i=ericyunlinchiang@gmail.com; s=buildserver; h=from:subject:message-id;
 bh=GNJkNwOX0KREpfIXcnooZspKhXH5k61YGGCktOt6r4w=;
 b=VM5ZkiS0pJ+wQNlSmKEhB12Embv/DPcSpalDpdhsVW9N54X5dVKFZsaKEXUxH0+Ytwnn0sz1W
 tnYYDisI5fHD+VVtHpsmvSpSlizy/H0T1QjMqECLZyKKdV7SmqnvD3d
X-Developer-Key: i=ericyunlinchiang@gmail.com; a=ed25519;
 pk=SLmxL70hUNjRfGszN4A3xVdFdXkbmwKTu3X58JWsH2I=
X-Endpoint-Received: by B4 Relay for ericyunlinchiang@gmail.com/buildserver
 with auth_id=1832
X-Original-From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
X-BeenThere: linux-mtd@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux MTD discussion mailing list <linux-mtd.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mtd/>
List-Post: <mailto:linux-mtd@lists.infradead.org>
List-Help: <mailto:linux-mtd-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mtd>,
 <mailto:linux-mtd-request@lists.infradead.org?subject=subscribe>
Reply-To: ericyunlinchiang@gmail.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>

spi_nor_parse_sccr_mc() resizes params->vreg_offset to one entry per die
and fills entries 1 to n_dice - 1. Entry 0, the die 0 offset, comes from
spi_nor_parse_sccr(). The parameter headers can come in any order. When
the multi-chip map is listed before the SCCR map, spi_nor_parse_sccr()
later resets n_dice to 1 and the offsets of the other dice are lost.

Set n_dice to 1 in spi_nor_parse_sccr() only when it allocates
vreg_offset, so the dice of a multi-chip map parsed earlier are kept.

A multi-chip map without a usable SCCR map is left as is: Takahiro noted
that the Spansion parts that rely on vreg_offset have a usable SCCR map.

Found and tested with an AI coding assistant (Claude); the fix
(setting n_dice only when vreg_offset is allocated) was suggested by
Takahiro Kuwano. Reviewed and submitted by the author.

Fixes: 7ab8b810757a ("mtd: spi-nor: sfdp: Add support for SCCR map for multi-chip device")
Suggested-by: Takahiro Kuwano <Takahiro.Kuwano@infineon.com>
Signed-off-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
---
v2 -> v3:
- Subject was "parse the SCCR multi-chip map after the SCCR map". The
  multi-chip map is parsed in table order again; the order case is
  fixed by setting n_dice only when the SCCR map allocates vreg_offset
  (Takahiro's suggestion). The v2 -EINVAL for a multi-chip map without
  an SCCR map is dropped (not needed, per Takahiro).
---
 drivers/mtd/spi-nor/sfdp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mtd/spi-nor/sfdp.c b/drivers/mtd/spi-nor/sfdp.c
index 39b0c530a..b1ebfc836 100644
--- a/drivers/mtd/spi-nor/sfdp.c
+++ b/drivers/mtd/spi-nor/sfdp.c
@@ -1398,9 +1398,9 @@ static int spi_nor_parse_sccr(struct spi_nor *nor,
 			ret = -ENOMEM;
 			goto out;
 		}
+		params->n_dice = 1;
 	}
 	params->vreg_offset[0] = dwords[SFDP_DWORD(1)];
-	params->n_dice = 1;
 
 	if (FIELD_GET(SCCR_DWORD22_OCTAL_DTR_EN_VOLATILE,
 		      dwords[SFDP_DWORD(22)]))

-- 
2.53.0



______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
