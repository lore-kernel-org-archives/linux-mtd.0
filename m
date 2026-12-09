Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CF91606A68F
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 09:00:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DoTPnOOU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sQNagClX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hmBml1g5QK8UaAYVlMRsILGxeka42aEmIKJ+vLfv41A=; b=DoTPnOOUpzMuAF+dHTyx9KxE2z
	CaCCA8ijwVE+HTTEU+nwYrsCtQoCmStzrT4iXUpAgATGB2SGHPPnx+9fjt+J2VOCx4DtdxnLtSTsL
	dF+1W2lH532PJ7SWRzKWNfdMolyQ8wt8Dk1g2bcz2Y9umt7rvglUSUmffihHWz9QrFQ09uRWlQBF7
	BeHt8YTgY9w/xLPajzCyAlYobwZaX/tWCRpzH0vAshk6MhSLbWDcQ1sWyzhewfTpg7bAjf1jjJFNa
	2J7MvIUBuaEk9Ldgk9wlzbjCXv3P8mUNmfKDSs6JnMEVChh0gijF4ZrSNrdNBG2LiOP2P+6k8BYRy
	wsdm5bzg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDXk-0000000BJPj-17rA;
	Wed, 09 Dec 2026 09:00:56 +0000
Received: from mail-pf1-x42b.google.com ([2607:f8b0:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDX9-0000000BJJP-3DyD
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 09:00:23 +0000
Received: by mail-pf1-x42b.google.com with SMTP id d2e1a72fcca58-8e1e3569cf9so262966b3a.1
        for <linux-mtd@lists.infradead.org>; Wed, 09 Dec 2026 01:00:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796806819; x=1797411619; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/rWuRGFQwBbwzHz/xE3L96m7OPjhx2ocvxgjFEAH4iY=;
        b=sQNagClX000J3+F96pgA9i6XAoxjyd1K86w+QjI94ep493ttGLbiDNfAcjhWsrg9iA
         rR8pkVqrQ2xfjUVyKVUXpYGXkz5fSVet9G6E72FS2deqp578W6fzFriy6fNwOMHdZFQd
         wC0WlBXqF5pmeztraMqovT4IxPfLsIx9tB5yomLC9pZFsC1+ObOF0YYiiyD7iXizEKPV
         5iqFalMtHsAOzllA68yKvf671porHwk0g+9CYp8k5iQ6FoZDqvWAzjRdaNuSYzewTIJB
         0Qx7gpJGFN38OHowx+v851QrjzymA9OSu+Y7u8YzqKGKvRVYkzUmgQB2/D6LfKEM4EQS
         OYkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796806819; x=1797411619;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/rWuRGFQwBbwzHz/xE3L96m7OPjhx2ocvxgjFEAH4iY=;
        b=hXJpOlO2tuRybJlwKjBzT8OI1oqsBA6jDuaGtScvw6DswU0FN+q2jYDl24+/gKnVOL
         Gtn+rINAD9q+NrFLE5P+5T9kPSa5s3olV28LU3y6jQdH9qbHOEgeRXEhYQMjm0xiB9PW
         diRgdguF7MnnbREnFAfT5TW8zkZG05ZHiIyGZYNypj23aUykJQ9Xy9T4jtQGEkcLOd/1
         Qb8ueFeUuLGOjQN1GQXHpIuKW0p+e/BHQx0c35RipUYyPToWbCXXhlQzGNRZC330K4c0
         /0cDPum44b4X0VE7tULONxBN8NkODWYWuoSCrXUmRvHOuE3nz2JFMDwKY8ZvogMpLqkl
         Q+Ig==
X-Forwarded-Encrypted: i=1; AL+hErFz4nO2A7n1ecm51LjoSOLHR3lLDpXyRyCfFy7nGJ5obdNRfUcyUXZLYEPQrZva350hqhesvMXDojY=@lists.infradead.org
X-Gm-Message-State: AB4q+uEIeA5qOaK/yeYLyjC4ORziJ6OrNE72RuyzAmDDHj5UvGZjrHz0
	+9oDzBqBZY52LOft+mck0ZQc7Bg/i08sH9e3QCYN3BIGck63dfJvjMdx
X-Gm-Gg: AZFdTZf77nJNfrmg8SPpWMzlWV4fP7M9KxJOYYSHZr9YINhlmo2nVKJww4m5tMZM3S9
	1v0ihQi7YTL/3OSwR5mDvCCwbsN8opJMWPa0sR8MTQyQpTsraq27eKsm+MLWd4R92v0+gYCPBFV
	hG1gZym7wckdpALh3rqbG2Yf1hREsg2gzEo8LCmRysqt0cFGoCPlk2myn+5RrA0zbT9BFKMh6Sz
	OtXgG0PV+hAlW9KTmVaEKcUZ73OhNsz9SWc2yDQMlA1CTeeB+PHQ2WGJFrQlRoBQKETIdRqIe+0
	j0tzxTPRehIu53MBQIjEfi2eoGJyG9F388akUfcpQo/AoWuYb6MkwQNopx329CiIm716dDf8NTh
	Yn9HvdVWEjckwmP+LNhl15f035oQfqfxgjnd+NAIFB9aKgeEnf4aQ0SXVaeYKpUadYdo1PMN4eW
	pNOvEOTpcO2wXEkUlxkK4BNRhNliNCVQJ+6PF3ox2eQcYoycHHf+kVXgHOMItLRw0H6v7KxDTuq
	nG0yGUoldvnjrTPcZk2dXUAdpRKh/G88fd/qeeQLBvgzYaRdBHUwnOb+u65P1jMymGqUztMXRe5
	oD6soRIu1VrUpavz8TrsxtcrwhzbZCGxsonC8TBr8vnhYbJqfA==
X-Received: by 2002:a05:6a00:4acc:b0:8e0:d02a:bb99 with SMTP id d2e1a72fcca58-8e5000a2a81mr3184259b3a.37.1796806818518;
        Wed, 09 Dec 2026 01:00:18 -0800 (PST)
Received: from twhmp6px (mxsmtp211.mxic.com.tw. [211.75.127.162])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc86859esm1265952b3a.48.2026.12.09.01.00.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:00:18 -0800 (PST)
From: Cheng Ming Lin <linchengming884@gmail.com>
X-Google-Original-From: Cheng Ming Lin <chengminglin@mxic.com.tw>
Received: from hqs-appsw-a2o.mp600.macronix.com (unknown [172.17.236.67])
	by twhmp6px (Postfix) with ESMTPS id 05971413607B;
	Wed,  9 Dec 2026 17:00:15 +0800 (CST)
To: Michael Walle <mwalle@kernel.org>
Cc: =?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Alvin Zhou <alvinzhou@mxic.com.tw>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [PATCH v2 1/2] mtd: spi-nor: sfdp: get the 1-1-8 and 1-8-8 page programs from 4BAIT
Date: Wed,  9 Dec 2026 17:00:09 +0800
Message-Id: <20261209090009.267177-1-chengminglin@mxic.com.tw>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <DNG2FF2ZHP5I.52HUJ443ZV14@kernel.org>
References: <20260914-mtd-spi-nor-new-issi-chip-v2-0-3cd4d7e434b2@analog.com> <20260914-mtd-spi-nor-new-issi-chip-v2-1-3cd4d7e434b2@analog.com> <20261209014028.233661-1-chengminglin@mxic.com.tw> <DNG2FF2ZHP5I.52HUJ443ZV14@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_010021_453538_D3FB7871 
X-CRM114-Status: GOOD (  12.16  )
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Michael,

On Wed Dec 9, 2026 at 9:40 AM CET, Michael Walle wrote:
> There is also the param header version for the 4BAIT table. Would
> that work, too? Unfortunately, I don't have access to an older
> JESD216B. But I guess, it should have been updated.

I'm afraid not. The 4BAIT parameter header still says 1.0 on newer
parts. Here are two Macronix flashes, the one in this report and a
newer octal one whose SFDP dump is in commit f0a499acb4b6:

  flash          SFDP  BFPT              4BAIT  4BAIT DWORD1
  MX25U51245G    1.6   1.6, 16 DWORDs    1.0    0xffff8f7f
  MX25UW51245G   1.8   1.7, 20 DWORDs    1.0    0x000f0643

So the 4BAIT header is the same on the JESD216B part and on the newer
one. Only the BFPT revision and length tell them apart.

Unless you see a problem with it, I'll send a patch that ignores the
4BAIT bits that were reserved in JESD216B when the BFPT is JESD216B
or older.

Thanks,
Cheng Ming Lin

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
