Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10EC8606A334
	for <linux-mtd@archiver.kernel.org>; Thu,  3 Dec 2026 07:28:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2JoUWpsI;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=F+SbzzB7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sKgtOCyBMoOvWdY/VuSO6OP2eDTBYHh4fceCJq8EdcE=; b=2JoUWpsImvR2M8O9NaGkgYFcm6
	CCkyaU6Bm3aynuCKTRpCWk2weERR73D35IKTfy7q3C0c5IyXCy4RdEtt3I4nyVjsWur/fRrdm4jQf
	1D3GPym+20eyRgCWN7nwIjQBjUxgtPpnLks8xrAhptiUdD/gyu8WuaV4W94YpU93o8gbd7gbQwvtd
	nH29PlZHIVMe4doClLEkzvISJx6vgHDrlmS4O1FFu/6ECmZ/v+HbdNIV1uiHN89WTWIKQu8Dt5Acl
	omlSeU0pDEWoJEJ+uHgJPgsOIMY/88C+AvoZa1souRQXFhnfJe+MVEhi5w6gStsFM9UhKJGP5IOfP
	RhHvMyjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ1FI-0000000Dkem-0zYm;
	Thu, 03 Dec 2026 07:28:48 +0000
Received: from canpmsgout07.his.huawei.com ([113.46.200.222])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ1FE-0000000DkcN-1znb
	for linux-mtd@lists.infradead.org;
	Thu, 03 Dec 2026 07:28:47 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=qJ5ReWDdm1Y0bJOJ107utOlu9R86NmGKG4d3C6tiuvg=;
	b=F+SbzzB7TE0A5T+Sx/TJWumbRHSxBXUws5HJUqltd+fobQWBg0xwLSuM0fU6sg7CdfeXNKaMD
	LyAFDDCqNzh0679pCWnx2K2RT876o/ilXeWRMJjpo7odx06ghuj+Zq3D9eRNJsVaqvcM2DjKXft
	PzGpzbhzCjG2TltIyDTQuGU=
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout07.his.huawei.com (SkyGuard) with ESMTPS id 4jg5nb717LzLlSl;
	Thu,  3 Dec 2026 15:28:03 +0800 (CST)
Received: from dggpemr100008.china.huawei.com (unknown [7.185.36.32])
	by mail.maildlp.com (Postfix) with ESMTPS id CA2F940578;
	Thu,  3 Dec 2026 15:28:32 +0800 (CST)
Received: from whupemq100015.china.huawei.com (7.152.185.230) by
 dggpemr100008.china.huawei.com (7.185.36.32) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 3 Dec 2026 15:28:32 +0800
Received: from huawei.com (10.50.85.155) by whupemq100015.china.huawei.com
 (7.152.185.230) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 15:28:31 +0800
From: Zhihao Cheng <chengzhihao1@huawei.com>
To: <thdwjdgkr123@gmail.com>
CC: <dwmw2@infradead.org>, <linux-kernel@vger.kernel.org>,
	<linux-mtd@lists.infradead.org>, <richard@nod.at>, <stable@vger.kernel.org>,
	<syzbot+250fde257a3eebba4426@syzkaller.appspotmail.com>
Subject: Re: [PATCH] jffs2: keep alloc_sem held when a write retry cannot reserve space
Date: Thu, 3 Dec 2026 15:18:39 +0800
Message-ID: <20261203071839.4130742-1-chengzhihao1@huawei.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261102173342.314251-1-thdwjdgkr123@gmail.com>
References: <20261102173342.314251-1-thdwjdgkr123@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 whupemq100015.china.huawei.com (7.152.185.230)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_232844_818679_9E615761 
X-CRM114-Status: UNSURE (   3.70  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed-by: Zhihao Cheng <chengzhihao1@huawei.com>

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
