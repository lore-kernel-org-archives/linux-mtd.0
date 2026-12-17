Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D78C606A685
	for <linux-mtd@archiver.kernel.org>; Thu, 17 Dec 2026 05:08:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nBqgPAbn;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=UFBX/VD2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=J/t2oNoiK+e96Flqh8IFlOZntUKy5FyfdxjzBYMwHPc=; b=nBqgPAbnf64drqz+hEB5E0zi/9
	+0n+vxFgQDyIjFYvevINXDaWCTnfpk8XlqCYRE5hVAZ1J0LcmEijXLnVF/uoecnS45+NsApD/U1Dg
	/h7q9Jss8oapLSxRH8FZXFW3sy8hyy9O1i/iAPUB0kRfQe1tuNJvRokUPxz4gTiG29eSQoPWwM0k0
	+fopF57eRSljRUad8VvDuHyovIg2BObhX9w4rcaCDHcqUOs1FzN3ODvQvRH8FzsJUcJ1XiIuUA4pP
	oBYsZNBa2HL6NRQvVR2lrTH4qPdE0kle55gWn2ttF6345d5VvS5G/RGDbX4f/uHq2yoI6KIfxX/ET
	tlcPAbNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe3jL-0000000FiJK-3kky;
	Thu, 17 Dec 2026 05:08:40 +0000
Received: from out28-194.mail.aliyun.com ([115.124.28.194])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe3jI-0000000FiHn-1djE
	for linux-mtd@lists.infradead.org;
	Thu, 17 Dec 2026 05:08:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797484109; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=OTdIxTrucv7XwyKUpLZWLRdxgFEy4DzrQM8sRU5eT04=;
	b=UFBX/VD28vo4ZRgnLcb6NeIMXcUQZpfos7M9XKeiWhlGoxdjpwQKCZWDWMY+snOkMBToGfRkOll+lu9dKoJ49Znlra3VIqbAYr/a88Iw4wc91+3G7n2XJ3Gc8zEzLU1uvVr9HYiOhf/Lu7grrIukEQGCX4f9jdn1tJuh7gczUKw=
X-Alimail-AntiSpam: AC=CONTINUE;BC=0.1130106|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00465921-0.000376176-0.994965;FP=18366351315313382979|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037028158;MF=fangxy@xiaopeng.com;NM=1;PH=DS;RN=6;RT=6;SR=0;TI=SMTPD_---.kPmiE-r_1797484106;
Received: from localhost.localdomain(mailfrom:fangxy@xiaopeng.com fp:SMTPD_---.kPmiE-r_1797484106 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 17 Dec 2026 13:08:27 +0800
From: Fang Xieyan <fangxy@xiaopeng.com>
To: miquel.raynal@bootlin.com
Cc: richard@nod.at,
	vigneshr@ti.com,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 0/2] mtd: rawnand: diskonchip: fix parts[] under-sizing
Date: Thu, 17 Dec 2026 13:08:21 +0800
Message-ID: <20261217050823.22738-1-fangxy@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_210836_624238_F66CF673 
X-CRM114-Status: UNSURE (   6.71  )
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Changes since v1:
- Fix the subject quoted in the Fixes: trailer (Sashiko / Miquel feedback).
- Add Link: tags referencing the v1 messages.
- No code changes.

Both patches grow a struct mtd_partition[] stack array in the
DiskOnChip G3 driver to match the number of entries its partscan
helper can produce when show_firmware_partition is set.  With the
parameter enabled the last entry scribbles past the caller's array;
the default path is unaffected.

The two fixes are independent one-line size bumps and share the
same Fixes: tag (1a78ff6b4114 added show_firmware_partition without
widening the caller arrays).

Link: https://lore.kernel.org/linux-mtd/20261214131746.53932-1-fangxy@xiaopeng.com/

Fang Xieyan (2):
  mtd: rawnand: diskonchip: size inftl parts[] for the worst-case
    partition count
  mtd: rawnand: diskonchip: size nftl parts[] for the worst-case
    partition count

 drivers/mtd/nand/raw/diskonchip.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

-- 
2.50.1 (Apple Git-155)


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
