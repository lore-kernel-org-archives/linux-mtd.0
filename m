Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0F1F606A32C
	for <linux-mtd@archiver.kernel.org>; Mon, 30 Nov 2026 11:11:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Pb3U2usK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=JhgfB7Gl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=6uJaFkS9g5yNwjIBNpKJ1osWSqoptfiA4a+87MCSazs=; b=Pb3U2usKTIINXIz5q4Z1tsZklU
	b4h7rWCb/lV/86SjJkZ/IlkydDNZGsYgexz/6wf++2qCsVVGSEBXr/jpPaBx4owaluUS8J0T31YsG
	33H+d3UTfmIeg4+loF7c7sG8HRwO473CplBVsFzEFOocIaoEdL3j+21+er3IGtmdXIXvrAif0jzIS
	naz1/jp5MghRx7VWF4vHrUgq0fpNJE6xBAqVPfomDB8mV9v0aKG70Luqn5ZVQn/raXMuA2JjjPOwh
	dMUJ7W37URZYJinUXAj0SqL8oDnaDrHVvtbJDqedBrI7201oWwNfxlPxufj6RwNLXvSWQdOgTWiDS
	ICR2TVtQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzI8-00000004HSl-0lsd;
	Mon, 30 Nov 2026 11:11:28 +0000
Received: from mail-ej1-x632.google.com ([2a00:1450:4864:20::632])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzI5-00000004HSM-32qM
	for linux-mtd@lists.infradead.org;
	Mon, 30 Nov 2026 11:11:27 +0000
Received: by mail-ej1-x632.google.com with SMTP id a640c23a62f3a-c5133831027so1422058366b.2
        for <linux-mtd@lists.infradead.org>; Mon, 30 Nov 2026 03:11:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1796037084; x=1796641884; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=U9RKxTbNC00pR/ArTecQEV8xOQQvS178OuFcj0k8S8o=;
        b=JhgfB7Glnih4aYTo7/rPNWNylDZVREypsGjSnB7vvV/hlIaE+zdbcYWD1jS0EV1E24
         Ti4dRYP9qb1ODS/tlDD7PH0ggLYoMgrCY0WYzgDopc27pBCq5U/xv5c9Vm/2ePNy+Aoh
         C3MdxXOIlU5wOBVkviKqI3xi66fpqVpjih2r8P28Po/t+4PC4X08QPKxFg7+StUa9Jue
         IBwJMcd5HvTaUP4mT/OyAtSd4V3IjdYWNaprxDPueYUNjHR2MTsYxGDOSCgDe5i9jOoF
         x1ELMIJAAsX3q13g1miMkwBCVKxs+UmDGXXTUHofTBnjndUgqLrXmn1THM8lMPo8ZH/1
         MNeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796037084; x=1796641884;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U9RKxTbNC00pR/ArTecQEV8xOQQvS178OuFcj0k8S8o=;
        b=sACIBfQiNQTIPBkPSV5kPE0wwatuc07rkdDwjPYXGnhXfZkcr8nlS6msKx+TMj9inW
         r75FieDNIQgWZlb1awK9/fjSSXwjuqOd4rigrUhluN6gRLt78k6vOVo20V25KQ9xGmmN
         tI/hIzQc4HFfFt+yAdg0ZaFJQ9aHeeV19DvQpO8mse9+eVH9tvWFlMb7lnfqZ7rJD3Gm
         C5v2vPPbI8w8p/SOydssQ11KIPhQ/oxwXMsWAAcA8TwNf/AUuTJjuoFgG/OyXo5CXQMo
         /QhkeogyBJkhtJEyQ3kQ95jnPeIXoBnl70Jz64VeQCz1U/XZa3n4xwHsSl53jIBzz+yT
         FbiQ==
X-Gm-Message-State: APuU4Z+5F2t12J6BalpmOwXdMhattsPHcNnt96hS7fg4LnUtu5nHCY7Y
	vEvaUEthPhOtl6JPpB8tx3NY1TyXxKgqEAIYKlxmsVrHYeTnGSQf/NljpDTypw==
X-Gm-Gg: AZFdTZd+GEX3SG6KysBx4CoRPHExs3oXugFglCQzP/DDrViAdiVd0MDn+TyR5OlLUlj
	rRDy/ph3/nNblIK2qPHT17nYFEUQu6Paa4AxFJi/ewb60ZowZuDr72RccWMuV6VdAu+7h72Mn55
	h8U1+yUPh6IVhaul0XD2G0jCf8gMltu1LZrWxN6OrDn6oxf/OeIwyLiGL7qcfk4yx0ymFJpeVIm
	nhy8ExBDyphjfs6TjpzHIDA3CEsD49XVo4ftA3z67pD3Pozr8K59AgHEktxijoiYSVQicI4MF94
	EejwAguVAZiySQqIeY4johigY7Y/7STxtgGShozicpG3x9eFEyhvL/B7JpI84ulciny+bKTwGrh
	R6LwYWpTAb2p7FyuoAHKFCJ7hW/yOptnl40HwxgCmSOuE1AlpvqpTMwmbrXVEx5H8TBCrz2FI15
	NPcigiCDzNe8PYvViD+sBztxwunGIMN0hiiUPHh9sqX7QmVxe+T0koQ05E4WsOJJjEONdLQxew4
	E+0D7s0Scr/1Bp9PpGmTKkIMq1k4tbT3mWMj/SIpap3RdOwnSQENgD7lofvSQ9auwwnXzHYF88D
	82o9v1ug/h2TscJLKHdzPLIvWId7XXJGnVxZ3WsyRYA4P9NONgAFQ23Q+PxvxnaTFlUfkIe4pIH
	QPtQWQloT
X-Received: by 2002:a17:907:8e88:b0:c40:80eb:c543 with SMTP id a640c23a62f3a-c513a4347famr2739423366b.4.1796037083716;
        Mon, 30 Nov 2026 03:11:23 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de. [213.209.99.202])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8f70fsm1144851366b.40.2026.11.30.03.11.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:11:23 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: linux-mtd@lists.infradead.org
Cc: David Oberhollenzer <david.oberhollenzer@sigma-star.at>,
	Zhihao Cheng <chengzhihao1@huawei.com>,
	Yegor Yefremov <yegorslists@googlemail.com>
Subject: [PATCH mtd-utils] ubifs-utils: don't rely on __LONG_WIDTH__
Date: Mon, 30 Nov 2026 12:11:22 +0100
Message-Id: <20261130111122.2359177-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_031125_789827_A654A92F 
X-CRM114-Status: GOOD (  12.09  )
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

__LONG_WIDTH__ is only predefined since GCC 7, so with older compilers
the build of mkfs.ubifs and fsck.ubifs fails:

  ubifs-utils/common/bitops.h:10:25: error: '__LONG_WIDTH__' undeclared (first use in this function)

Worse, in "#if BITS_PER_LONG == 64" the undefined macro silently
evaluates to 0, so __ffs() ignores the upper 32 bits on 64-bit targets.

Use __SIZEOF_LONG__ instead, which GCC has had since 4.3 and which clang
supports as well.

Fixes: 12b706023468 ("ubifs-utils: Add bit operations implementations")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 ubifs-utils/common/bitops.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/ubifs-utils/common/bitops.h b/ubifs-utils/common/bitops.h
index 3a2d3f8..243b361 100644
--- a/ubifs-utils/common/bitops.h
+++ b/ubifs-utils/common/bitops.h
@@ -7,7 +7,7 @@
 
 #include <stdbool.h>
 
-#define BITS_PER_LONG			__LONG_WIDTH__
+#define BITS_PER_LONG			(__SIZEOF_LONG__ * 8)
 #define DIV_ROUND_UP(n, d)		(((n) + (d) - 1) / (d))
 #define BITS_TO_LONGS(nr)		DIV_ROUND_UP(nr, BITS_PER_LONG)
 
-- 
2.34.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
