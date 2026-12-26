Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33DEA606A31A
	for <linux-mtd@archiver.kernel.org>; Sat, 26 Dec 2026 16:35:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X1p872ql;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=aRrpGGGw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Date:Subject:Cc:To:From:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YMFi8rqHuxs2p6j3qeHIiAhc0dKS8LTI3+Z/a8EClVU=; b=X1p872ql9hSYyw1oA7iEZ9ZwQL
	rY7G1QGjag8wGPzJCciIlybn2aj53a54CHRxnOyuji24InCRzbNIFMac4z9O2ZK4zB/oUhI8h7jUA
	IncqAoZnXRfHrRakhez0vgYvXAy3DPYGx5g/xlxZuAEMuXrJ5jwmyJBIU2DqSppRHfFjZywnEFzfY
	cRbDco2B0thp1Qtlyzq4Qf8I8C+nx3Yt2nqer+jB2xoCE3RFMCUKKjxgDy2CA38e5HxTX+bhFh9I+
	SRMlcwQ6oYGfyd4FrV9ut9EzgMxKJTI9CLw3rIzc9IqO+UFs1G0UUKF5XtUhdQSZxI982cvAFV7O1
	RkJQnbVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhUkD-0000000HazH-2M30;
	Sat, 26 Dec 2026 16:35:45 +0000
Received: from out203-205-221-247.mail.qq.com ([203.205.221.247])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhUkA-0000000Hayg-32i2
	for linux-mtd@lists.infradead.org;
	Sat, 26 Dec 2026 16:35:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1798302938;
	bh=aYQO7yKyIfc7j9bs8qtqz25Iz40YBo8GYKvE5r3zccM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aRrpGGGwrKmXZhhCEE2yuO+EZdC5jdZmGUYXHar170pr+ZayhZI6x9xYyvNju6Uzf
	 3ZwyAay0scpK5f0mbXecRZRzsfSGnotVCGujSgRORW4vs6iKGwz3MLf0F/q9/Z9HMu
	 bBdVe4kmciA3zyQx+0bLC3Po+D8poBbKoLkVbbz0=
Received: from BROOKSLI-MC5.tencent.com ([2409:8a55:4e3a:fa20:b1d7:5f93:3cf3:418c])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id 8E406E3B; Sun, 27 Dec 2026 00:35:36 +0800
X-QQ-mid: xmsmtpt1798302936tcodsrz97
Message-ID: <tencent_5D0314F494C66D99360D1554B1F97AC4BE0A@qq.com>
X-QQ-XMAILINFO: MhK4DKsBP06iMZnzDHcTuFrc8WeVo6Q8ZhF3wWspbJgG10/gnd7Ca8X0R44pdZ
	 RnB1C41WwazrvpxRAUcI0pUXyrlgnlD+ClYhfluNLDCpHCMt2i79fDwx1AI3epzdEtMo5Gy7Hv0g
	 epfTWqP0r+2F5PZi7iw8P8oPjXe/oeH0dVX7ABx0+1QnQQrlYXVGUyevqrRkfGxvw+s/gxAIssxj
	 Gu2Y/6a1VdI0SMrvQvcZf4qGBLZSorfTjvYQu9lD5Jo8A8mx70Z4kHaXRMqVdSIO3U/yjhkLLT8b
	 EzOksRU0L7EsPPnvs55jhH80VN1r8DkuiYOikODF3d7S89W4LmeRFbwpDzG8dljvFDnTevaEESSc
	 FO9hRuA8/FmsU6eplUuVM8XRtuVLe259VJCqvVWDUmibBT/ueiliQ60/fKgFFO1fqoxr3jNYKPvG
	 hCehmrFahclIF7EE2+WV0/vcMNf1svHmFzXa7ptLiZTG7w6B/FtHedmqKnONuH7TEm7gwRFMMOMi
	 8yfI0NftIzwXsyJ1VMIfzMRD4zBO+2AkDLzVjU1UBr58oqdaMsjgxAWNqL+IieHXDJJVCm3CwrTu
	 Bm7h8JGQDffDCc7MNGvehvnAk7NNPpl2zBC6zb0I4OrpKO2CGzBvhRW/J7CDuygzBoctQbfxktd7
	 CV9HsGVdWWBes+5M6WbfW/1r6UPNQYnXSgNKT4f39U7yiDKtIh3zZynez0qy0Ry0kQiGPYdhWjBz
	 bSavw0eoo298DKVRJRvNrwHwRAN0KsGqmpEByciKYanTvDeAX1Mf08rEWqCPtBKJuh9xvgoCTmq2
	 mnHSa1qcTieLNN6xkPUJqr9h8gMzSL2l4weV/ml6t1ofDMM3f994duX325bk3SGDjgix1oZZDndV
	 bArocM1aRyLLHW4a0idQ+kyh8pF5kGQTjY0skPiP5kV58UOzZj6e4Hl66Ljw9Tm+JMAHCq5triMU
	 n8rWJn/uxqU3u+TdTCzg2QJEmzFRs9VZjbMa8bUImEkya4k9V1r6qu9Y8Jz0bvcezVUQQsRyH6My
	 zEJEj30ZGUZq2eoD6U+5XQB0uu5iTW52Jz40co+9dFueTaVwwUxDaqiFh8OVw6R4OKQTRoslLhKo
	 tA8exhklVXhwZXntRbksmNAJvW5w==
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
X-QQ-USESPAMBG: true
From: conleylee@foxmail.com
To: linux-mtd@lists.infradead.org,
	miquel.raynal@bootlin.com,
	vigneshr@ti.com
Cc: richard@nod.at,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Conley Lee <conleylee@foxmail.com>
Subject: Re: [PATCH v2] mtd: rawnand: micron: Enable scrambling for MT29F64G08CBABA
Date: Sun, 27 Dec 2026 00:35:35 +0800
X-OQ-MSGID: <20261226163535.17289-1-conleylee@foxmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261226152142.90562-1-conleylee@foxmail.com>
References: <20261226152142.90562-1-conleylee@foxmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_083543_157735_0AEA9899 
X-CRM114-Status: UNSURE (   5.16  )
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Conley Lee <conleylee@foxmail.com>

Please ignore v1 and v2 of this patch. The test results reported there were
misleading: the "0xFF programming fails without scrambling" observation came
from a contaminated NAND state (residual scrambling/LFSR data and an
incomplete erase), not from a genuine program-disturb failure.

I re-ran the experiments on a clean, freshly erased NAND region
(0xC0000000..0xC1000000, 16MiB, 8 eraseblocks) using mtd_debug write/read
(which does not skip all-0xFF pages), comparing scrambling disabled vs enabled
with identical kernels except the NAND_NEED_SCRAMBLING flag:

  Pattern / test                   scrambling OFF        scrambling ON
  ---------------------------------------------------------------------
  alternating 0x00/0xFF pages,     MATCH, ~4000 bit      MATCH, ~4000 bit
  read x3 (per 8KB page)           corrected per read    corrected per read
                                   0 ECC failures        0 ECC failures
  all-0xFF pages, read x3          MATCH, ~658 bit       MATCH, ~3900 bit
                                   corrected per block   corrected per read
                                   0 ECC failures        0 ECC failures

With controlled conditions, scrambling OFF does not cause uncorrectable ECC
failures on uniform 0xFF or alternating 0x00/0xFF pages. The Micron datasheet
does not specify a scrambling requirement, and ONFI does not advertise one.

Therefore there is currently no evidence that MT29F64G08CBABA needs
NAND_NEED_SCRAMBLING on the Allwinner sunxi NFC, and this patch should not be
applied. I am re-evaluating whether any scrambling-related quirk is needed at
all.

Sorry for the noise.


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
