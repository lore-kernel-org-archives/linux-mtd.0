Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6076606A683
	for <linux-mtd@archiver.kernel.org>; Wed, 30 Dec 2026 20:43:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Zma8zBnP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bKnSuTNJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sd5Zfh/Fx4G2JKrh7+9Yi/96igALHsE/P4B66osF6rM=; b=Zma8zBnPL5V7s9P5Sv1h38xpj9
	3ni9/b9hzevL2sBzP1NB6H2ptvcK4lUekMn4E0lOhXggJtlTo8mKpUkRu3Q/rXFpxN6tg/6jkAj5U
	DKJQAyP2jAfH5H49Jf2mKuHmnUjJmc9QWiQT2d8j7PwXXn8b+EGr/q4Sc+0/IkuslxbyRKkUK6WR/
	7esCo20qx+2KvZywFHiYhG2kTPpI2CYwxaBWfkG1U0/VcYZsn077Ye+ODtjUP0hjbM9LjPCJKvhJi
	zKIq+8b0o1osO14MtP+2XbDWDotM8LlLiayCzd4haAI1gE3eOQVawtBdi77aCR0b17D/6T/N8N0T7
	+iiZ7ZyA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj0Vw-00000006OLN-0x6z;
	Wed, 30 Dec 2026 20:43:16 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj0Vv-00000006OLD-0n06
	for linux-mtd@lists.infradead.org;
	Wed, 30 Dec 2026 20:43:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6FD4443805;
	Wed, 30 Dec 2026 20:43:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E60621F000DA;
	Wed, 30 Dec 2026 20:43:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798663394;
	bh=zV6LwmCqK3VuRppmQR1NFFMSaz7ho4M5BDRa5qDKK58=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bKnSuTNJQA4s00kdf4uP3TPIWnXnaj+4OnVtMe70FBxzJve7wl5FjZLTGjQ3JTTj9
	 ng4+8C6GGECyQSRo3hehvD/7di96FE56J4fNiOKmgVamCVfuaCZUQ8FBa7VwIc2VF9
	 id5Zh2YdFdzKkPCeYEJXGRjmc0l5QtqNqGVGsxpmH5NO8cZS0CoV7sn2svxb6V+v8h
	 HILIc9d2F1w0jJBg5Rb4KVwXcL3pKJkJA9mXqTxSBAO/LQZcBDkuWLqBOTSVINPfg8
	 Uet+k7JSTm0isdoVwNM6bu+ujJGWnWNPwbiuS790/lYUZ7UltDnfMXroSR4xNHay2W
	 KNSY8EIglg++g==
Date: Wed, 30 Dec 2026 12:43:12 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Chao Yu <chao@kernel.org>
Cc: linux-fscrypt@vger.kernel.org, Jaegeuk Kim <jaegeuk@kernel.org>,
	Xiubo Li <xiubo.li@clyso.com>, linux-ext4@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net,
	linux-mtd@lists.infradead.org, ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] fscrypt: don't report errors as policy violation
 in permitted context check
Message-ID: <20261230204312.GB2538@quark>
References: <20261230084051.3372853-3-chao@kernel.org>
 <20261230084051.3372853-4-chao@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261230084051.3372853-4-chao@kernel.org>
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
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 30, 2026 at 08:40:53AM +0000, Chao Yu wrote:
> From: Chao Yu <chao@kernel.org>

These two patches have no base-commit, and they don't apply to mainline
or linux-next.  There's also no cover letter.  So while I'd like to
apply these to fscrypt/for-current once they're ready, I can't really do
anything with them yet.

- Eric

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
