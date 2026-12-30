Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AEEB606A31F
	for <linux-mtd@archiver.kernel.org>; Wed, 30 Dec 2026 12:52:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kHBTfkOj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=Ic3rnCVw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=to5rGPCsgK+EdlE/i0pQe3VzonY7/ZYJ4xQYag5ZxQs=; b=kHBTfkOjqjgLWfe0dSw1aOS/bK
	eWXugRh/bfZ2L2dVNcU3o9Lo9BSOd3uh4x/YOJFFmzA3OOvmyIqRmQ8IooleqHVsPaXqWxldDmxGd
	Si+/FGUMOIjUozatWC4VKm6oL/QkFBf5ttbg5mgOG/eJnj4VIWE3ZREGqAxoflcfLOwFF7okro+VW
	jguKg8kSAnRSy0zl46uv1DYlBhYkDI0cZKo0g/empB7YEBVjPmrMSWbPDy1FQHiAVvW69OMm5rjPx
	2Xwh4IrEhxXWUPI5ohwTlVtJ5n8DeSpQWFHtZzmbKYtNBuqGnxzDQDuFwTd+sChcV0oOxV/E6cqPA
	EONliQsw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xitAJ-00000005eJz-0wD9;
	Wed, 30 Dec 2026 12:52:27 +0000
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xitAH-00000005eIS-0mGH
	for linux-mtd@lists.infradead.org;
	Wed, 30 Dec 2026 12:52:26 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so4542635f8f.1
        for <linux-mtd@lists.infradead.org>; Wed, 30 Dec 2026 04:52:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1798635143; x=1799239943; darn=lists.infradead.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VGJPq6R0Fh+V3CEIG8f4H3YlzDtY915QKYgC7BEK3pk=;
        b=Ic3rnCVw0KiwjZLIhJpVjN1gGnuGaqRtLzlQ9r7K2VqQw2gYghDj9xli6fVgvrQOi1
         NdObKsMQOK/A+qW6z74mcHWv7CxG3d3QTjxI1V+ABGHXPga09i17WBouCJMEz6k8E5Gg
         BbyJr3b6on+FklgpZPwl/mR50IfJ7qbiJZXtV8tdk0ZlD5EzcQVpjnO4dhcJev4YNKRT
         xNpcARTmiJFjKyHx9nvD/GUpaATLXgijgilP97bs+eiGcxjefNO0sR3XYHkXtEReSa1+
         DW5+1fsPLHsAkl689szqd2wroeZk4g/32x/SePVWpzJ4i3p5oseHAnIqfZx7ixTmov1w
         sd4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798635143; x=1799239943;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VGJPq6R0Fh+V3CEIG8f4H3YlzDtY915QKYgC7BEK3pk=;
        b=MMT8muf32pZqyhvHpVsKknj+pG9xfd2WKKC8MJNBBMezJtP6SE3gnOQhJU5msYhHJi
         TZ+ffuEO8eEMQpWGGvbO1XVwDvoxvc7HLJxYDfqsETEuN3Rl+Bodk1ga7lvdPeI0tmgd
         cmBlrZMF0QJ3/bKX13bZmgv2v+3+WwRDDBibk3jEtGdEkiNqTd8rAiKJ5AZ0qV2ZKXzW
         z4dl4ZfXmboacQCooL4Voou7ZsQOinXoeBpRe/2g3c4WORiy11GRvX5YolDSaL9DLEfD
         LvKezYqz1+0A7FGLQqX6KqzRVOrjU0KZ8ijq48XXbz4V87Zkp2/FePHuNDm/Fums+Ef+
         lz+Q==
X-Forwarded-Encrypted: i=1; AL+hErF1AkgUV8bhBwC8L8ff7+90w+Pikyjsd/9U4GRJvFfZOvrcq73NBk7Xq2mwAsHoFCHQjSn5qNFe0PQ=@lists.infradead.org
X-Gm-Message-State: AB4q+uGe8fG9rzgq5PNPODYjhN9foYHsUNx1XdKfmmLiuHU6+axeRsBy
	0cv/j+qPZVSCjvyoaOhbwHaKogjs/HA02Rrr51WqC1sRA/bS0x2QHmnvA+s7uJK5fvs=
X-Gm-Gg: AZFdTZfXcyJENhIXhYceOiWIVot9h1vBnG7an4tF9E3KsVKJLA3WlF3NRUW5oVNHPu+
	N7n9mErtV0bFejX+u9Bf5hHZacnciAfz5b1Us6VXMKhPZgKqQ3WahIsfhj/8SELYBrfxXZOOy6r
	+WZacuabfwRqoMddFh9eeWHxlqdisaWR003Qw31jm968gYwhKFp4CmY7xhvh0BkY64MuG17VSVy
	OQym3FNzKyf+9OE342WQ0DqExAJKTFLb18F2YasyrJY08tuCORDG8gmRmVgAjMLzvoVgK/1VghF
	juQOIfxqvTIl5ZFdzuR4bkwZSY4H+zLCQp9w4yzunsFdkNFPuPswxjTDkeKRCwSUraAIBW1ly3n
	LiIpv3dX5hkQW6baRqcjADjY4zoYM6sTEo7qoFtlBt297ET2Zis1vppsLjXSWe09OIWRHop3rSx
	B2YcTrEwxbp1Tr73QZPa3rY+59tGwCg2vNJ+/lje8DwpSrrSsSmlWGZ/OaAn85tkndMzKIsJzk0
	Obqew0R+12YUOXOxzJXu/tKTilVZ7+NehV6eH+Ww1ZY8v2Ez80rqgh/REAqek1bJgMlB6w5VWZG
	1+Lmzh2lXGaUvwnF0k64qr0dkBaG5OpcYXw9UbE4NL7tWoG57pnwUdoQtFW42Q==
X-Received: by 2002:a05:6000:200d:b0:4dd:4e9b:95fb with SMTP id ffacd0b85a97d-4effe8b88e0mr37382004f8f.53.1798635143191;
        Wed, 30 Dec 2026 04:52:23 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f169a5492csm19372475f8f.0.2026.12.30.04.52.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:52:22 -0800 (PST)
Date: Wed, 30 Dec 2026 15:52:19 +0300
From: Dan Carpenter <dan@pereq.eu>
To: David Woodhouse <dwmw2@infradead.org>
Cc: Richard Weinberger <richard@nod.at>, linux-mtd@lists.infradead.org
Subject: [bug report] [JFFS2] Switch to using an array of jffs2_raw_node_refs
 instead of a list.
Message-ID: <azT-gzvn5GTeoqKZ@stanley.mountain>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_045225_425975_B965F570 
X-CRM114-Status: GOOD (  11.80  )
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
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello David Woodhouse,

Commit 9bfeb691e75b ("[JFFS2] Switch to using an array of
jffs2_raw_node_refs instead of a list.") from May 26, 2006
(linux-next), leads to the following Smatch static checker warning:

	fs/jffs2/wbuf.c:966 jffs2_flash_read()
	warn: sleeping in atomic context

The call tree is:

jffs2_wbuf_recover() <- disables preempt
-> jffs2_gc_fetch_inode()
   -> jffs2_iget()
      -> jffs2_read_dnode()
         -> jffs2_flash_read()

fs/jffs2/wbuf.c
    462 	spin_lock(&c->erase_completion_lock);
    ...
    488 		} else if (ic && ic->class == RAWNODE_CLASS_INODE_CACHE) {
    489 			struct jffs2_raw_node_ref **p = &ic->nodes;
    490 
    491 			/* Remove the old node from the per-inode list */
    492 			while (*p && *p != (void *)ic) {
    493 				if (*p == raw) {
    494 					(*p) = (raw->next_in_ino);
    495 					raw->next_in_ino = NULL;
    496 					break;
    497 				}
    498 				p = &((*p)->next_in_ino);
    499 			}
    500 
    501 			if (ic->state == INO_STATE_PRESENT && !ref_obsolete(raw)) {
    502 				/* If it's an in-core inode, then we have to adjust any
    503 				   full_dirent or full_dnode structure to point to the
    504 				   new version instead of the old */
--> 505 				f = jffs2_gc_fetch_inode(c, ic->ino, !ic->pino_nlink);

This is called while holding spin_lock(&c->erase_completion_lock).
jffs2_gc_fetch_inode() calls ilookup() or jffs2_iget(), which reads
the inode from flash, and it can also wait in sleep_on_spinunlock().
All of those can sleep.

    506 				if (IS_ERR(f)) {
    507 					/* Should never happen; it _must_ be present */
    508 					JFFS2_ERROR("Failed to iget() ino #%u, err %ld\n",
    509 						    ic->ino, PTR_ERR(f));
    510 					BUG();
    511 				}
    ...
    564 	spin_unlock(&c->erase_completion_lock);


regards,
dan carpenter

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
