Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D870606A32C
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 12:31:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x0imQwsC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=VYtVtq2/;
	dkim=fail reason="signature verification failed" header.d=nod.at header.i=@nod.at header.a=ed25519-sha256 header.s=v1-ed25519-20260901 header.b=WeA4mnsn;
	dkim=neutral header.d=nod.at header.i=@nod.at header.a=rsa-sha256 header.s=v1-rsa-20260901 header.b=MtGSRD8M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:References:
	In-Reply-To:Message-ID:Subject:Cc:To:From:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=bbGiL8X/jqemnFfs/3X8uocYy5Z30B3S+fMarwN0PY8=; b=x0imQwsC5wEGyFZe/5rCtzNayN
	1YYdXdAgDz36A65Zvn11g/xkTYgLSmUDNxsu7yNBSlI0NXEYfX72qTnC1qz/+VK2G18lwpAiG0OQZ
	z+sVNtjGWa3NGxbHvaVzWgLCUKT5G6P4LLLW+eBQWIF7HoGtsGDnwT58r5G70OD5NXIMdLUxzFxB+
	IJzhi+UeboOkqUHmjugMNg0rwTjaEZ4GeU8Rw5DYWA4kjMNT1zutp0dHExPTVxUTRbBIlSm1dP4Xq
	/DBg1ciq1frod1+N/85Uretpg5I8IoFVTFDMvkQpqVkxvNrjnWYDnQkknQQbt4PTIBVImcBeO2tZM
	wx2lyNIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSRf-00000000HpZ-0BLk;
	Fri, 04 Dec 2026 12:31:23 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSRQ-00000000HpF-0tOQ
	for linux-mtd@bombadil.infradead.org;
	Fri, 04 Dec 2026 12:31:08 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:MIME-Version:Date:References:In-Reply-To:Message-ID:Subject:Cc:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=R/cTRAsKB6dbgc9vbecR/VazqrcZlGk1YCl5E3F+On4=; b=VYtVtq2/KOuDIvQWEk2or1uHpz
	u2tFWbLpw1P+1l89DNqr7wFd2FcodlrM2qm580q28fgt1ev18iPfIzVTUR3RXC13a1GjuNwu4eraK
	ehAMtJ+Qh768/cPwWgJpoq7mNmxPPooJRNjcaqRHXRHxC5Pcv3RaPwA0uBDAIhgLVRacOuoHvftAJ
	NxbmxEd/Kf5qyJf57FgYa6LZLYiv+k8LGEjbvj+FqZCse2tjylOYTpZM2+/F4Y8aWIABrpkwllE3T
	E5fWTxZP4QDRtGmRYKiUpZ1nNPW5diNKZdp4+BpgOYMUSjvSxsh5OKXOtOrPhTrWUB/8ZvDJflu+o
	SQmDp8mQ==;
Received: from calculus.sigma-star.at ([188.245.196.96])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSRN-0000000EO2L-1g7L
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 12:31:07 +0000
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20260901; d=nod.at; c=relaxed/relaxed; r=y;
	h=Date:Message-ID:Subject:To:From; t=1796387455; bh=R/cTRAsKB6dbgc9vbecR/Va
	zqrcZlGk1YCl5E3F+On4=; b=WeA4mnsnsV9h08isU3+KKo3RybIe5X/342m7o0OTZzbolTnWyf
	NPQl/AapyqmmroyqFJxz8jG0ZcNR6q5cdxCA==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20260901; d=nod.at; c=relaxed/relaxed; r=y;
	h=Date:Message-ID:Subject:To:From; t=1796387455; bh=R/cTRAsKB6dbgc9vbecR/Va
	zqrcZlGk1YCl5E3F+On4=; b=MtGSRD8MbvzK9kCklpV+64z7v4qn10YDhUtPa6a7DpP4yExaLc
	S2IszTLXFgwon6PEM6Pj4J+Hs3qj7reGWbQRSgXksDGJXuIAZ/DyOz4nYjMQmIRb3xVrHRyTpr+
	cUJzRLSopW+u/A7XCPevCtue+iY020EKCFy7ZlK8RjsiS8mql10yD79ywgvH52LsIPZPQCgZhRG
	sSGcZfCzJnBk37SJ2dZ8KPrBthKhiD9nOzH3xYWMP8hfKmVN05UXnilekleRtYj+Vj8mhilMg9o
	3iR4meQKv7aJ3ubfjA45eTbuYZ6y9ZiHmFqPizVRRwQQVkT4LXYj0E/O4Ct8rkSft9Q==;
From: "Richard Weinberger" <richard@nod.at>
To: "Hungyu Lin" <dennylin0707@gmail.com>
Cc: <chengzhihao1@huawei.com>, <lin.nan@h3c.com>,
 <linux-mtd@lists.infradead.org>, <linux-kernel@vger.kernel.org>
Subject: AW: [PATCH v2] ubifs: account for short copies in ubifs_write_end
Message-ID: <mx8ypjl0.c03c3c6d-5361-43ee-b2b3-4201ff618918@nod.at>
In-Reply-To: <CAGEkeHeazM1+NdjcxVJHJAZ0=2CUyniEyW2=jn1nMgn+Q3J6qw@mail.gmail.com>
References: <20261112135839.6451-1-dennylin0707@gmail.com>
 <CAGEkeHcvJnuSFhsUkKMFMQNsA=Q4-Zq3G6XmDwtca0VcK7zi0Q@mail.gmail.com>
 <CAGEkeHeazM1+NdjcxVJHJAZ0=2CUyniEyW2=jn1nMgn+Q3J6qw@mail.gmail.com>
Date: Fri, 4 Dec 2026 12:30:55 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_123105_360917_0E5ACF4C 
X-CRM114-Status: GOOD (  10.08  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am Fri, Dec 4, 2026, 12:12 schrieb Hungyu Lin <dennylin0707@gmail.com>:
> On Thu, Nov 12, 2026 at 5:58 AM Hungyu Lin <dennylin0707@gmail.com> wrote:
> > ubifs_write_end() updates i_size and ui_size to pos + len even when
> > fewer bytes were copied. A one-byte write at EOF from an unreadable
> > buffer can fail with EFAULT while extending the file by one byte.
> > Partial writes can also extend the file past the last byte copied.
> 
> Gentle ping. This has Zhihao's Reviewed-by and still applies to
> next-20261203.
> 
> Could this be picked up?

It will. I'm just busy with other things.

Thanks,
//richard

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
