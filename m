Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7331606A691
	for <linux-mtd@archiver.kernel.org>; Wed,  2 Dec 2026 18:06:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RpyWsXay;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qjKenPSC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DxZu0XwcyQ86lJ5D8sLHWuAWSmtDXuNNELTHGXBhoRM=; b=RpyWsXayCmQ8uhyzwLVy5C1H0S
	bsEWmcNRSRiXEK3m+KCDHcthgPNACuRPa3QHuVn5i2pXhPNjlPmGXfil9nNu8HA8EGcDuxbcsJWJx
	NQmUhgAYPHVR+YVZAisvp6wyyVo7grgpG0+Rm2N0etwEA5QcyRmJV37MFm5m9GSFFJNEDGQ5nn7pG
	lUt1qAoR5No4uXxLiCU/if1hlkLgaxykIni9yk7wtJg+k+Uy873gMxxWmVboZZoAvLMrV4I6PCz6o
	Qs3pc1wLR9bVzVuWCsxq6YvWL/8VFp7xkcqE0+JQ0OKw1n+3n6zOlrnf8KzUErtuAhJtPdxizx1VQ
	4NGiCXSA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYoiS-0000000CU08-0FTU;
	Wed, 02 Dec 2026 18:06:04 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYoiP-0000000CTzN-0ILk
	for linux-mtd@lists.infradead.org;
	Wed, 02 Dec 2026 18:06:02 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so11147517f8f.1
        for <linux-mtd@lists.infradead.org>; Wed, 02 Dec 2026 10:06:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796234759; x=1796839559; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=omCcCle7DBgShFU7FoeUsMknd4p/1taA9Zh4o7zqEjo=;
        b=qjKenPSCQAKPAPYg/DxSs6vqetMeek0si+3KYxUTeYGofJepapqktcsRYRK6GVroeN
         7S/I5GqfzuaofXlZJIc90G0QfJSFd4Q6iL5+GszYB7kXXQrfMpwU/8Q1kEBV+C5XB31z
         Gdn1WlWLLgJE8iyOepdIs7RZ35cK8vFkVXDI5EFE6fmFkVJj0ns0508AVrLoLhZuZsiT
         nHJhiHiMUVCJWodWoaZV8JRUMVM2nW71HMqb3LwQ9rAgpjc/fcbaVMq3DJg2cWUnDeMc
         4uYEgDpTN8KGQW1A0CQXxhWKgdvwfzVrOuJLyc1EKl6qwbea4wtwUODhJOWjZUNh8e8U
         9plw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796234759; x=1796839559;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=omCcCle7DBgShFU7FoeUsMknd4p/1taA9Zh4o7zqEjo=;
        b=ENvTj7nTpuxSYl2XPoo0QZX+ZDB413TllrBzK8KU8QQDC17I8Qlx27OK8X80iD6ODK
         OkD2w90QDehw70O2+sYlQKQEWxlyQykJExfzOxKel2YxnmW14Qz5A/mL2XvWLo4HMabP
         chWo8LmOMIkuWHOTs54UYN9TeB57lAGbCwcCcCTGjrxdf6C7H+YSYTO7gGt7sFrozyTH
         OSwmA4hMPOmtJBlM49WIVUOUds6Rr6SMlVzwLknIWENYN073VCWjFXf+zNWYI2n7epZL
         i2UgcWY6HiQnea+XpQc1psyniCq3gyyl7jtJQsvvA0fbchDW9SPPyghP01RW07KnBJS0
         7ltQ==
X-Forwarded-Encrypted: i=1; AL+hErFDHFTayR+qEL7WxrN6qz37Ycwg9RJiqU8D2vW1ZMzflFlKhLwTEr4DqtLDg5E8H0w/mjXjNSv1CcE=@lists.infradead.org
X-Gm-Message-State: APuU4Z8sylvlw+NFiotYND7Nr6wYE7vhQxgTHreYjpJx11D+CXYYVswL
	eQw0itzwLsqKB5S3OuZAwwDyK5wlLQAp9/TYOojYpguHPVhfUc/aYAc=
X-Gm-Gg: AZFdTZeB0+lHyABBa2s4f84rwmAeJfVNEELwWLVN0wgL78aihPggkxygtAtck1cufRf
	j3W1O8VbkULhBkrdAa5KFCcUIkSglJftHBkFCQYumZxieP4lJmLDeGoiqv3kRrrnfb1Rm+RGg0w
	k5wTFHJuwrCxaOPMlDEeMj7A1jIzq7i6mzoJlXXNxzrlaBYnMxZm3JTulEAx7r6O0wqdDVFdYWe
	iLlqD6bAVKQLzZTQTfiz+kCbFJYW6HUXdm4bW44Uhcc4tqyYIUdorjIPMWaLmjUUE3zkSoo8rlI
	5yzdY9x/7yoHLtTVF6D9DQBwab1yRqXdeolWXeNK48GjtlQyjsX6Dqvo1NvoLtqsRDF44YvFIgN
	DaReLOeiA2G10+oMOT1j2sIRKKcDXQBO7M5UlLYqwMuWIaJKLLXZebbEOZ5+vvnXj+wRiaqljZj
	UiDrnuCQfLLgCJM9a6Bu9ZylVbTqs5u4aGEatisiOPiVg0GAuhusrradRfyDAGv6tyAuaTrQsR/
	3RRAtHnoakh3kGloB13c2jNsQcUsfZwYnTwDuky4ArQCI6WZrExFTf4F+GP4R2xQTdlULIbnIwO
	MCAkl0rKzYVX96ZPjjE8qUwlpw4hZGvmO0WiZMSVVx7uAdTMDQ==
X-Received: by 2002:a5d:5d10:0:b0:4a7:f82a:7f6d with SMTP id ffacd0b85a97d-4abaa9769demr86932982f8f.6.1796234759013;
        Wed, 02 Dec 2026 10:05:59 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm79087460f8f.48.2026.12.02.10.05.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:05:58 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
X-Google-Original-From: Tristan Madani <tristan@talencesecurity.com>
To: Richard Weinberger <richard@nod.at>
Cc: David Woodhouse <dwmw2@infradead.org>,
	Haris Iqbal <haris.iqbal@linux.dev>,
	KaiGai Kohei <kaigai@ak.jp.nec.com>,
	linux-mtd@lists.infradead.org,
	stable@vger.kernel.org,
	syzbot+44664704c1494ad5f7a0@syzkaller.appspotmail.com,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v4] jffs2: free xattr refs before deleting inode cache in jffs2_do_clear_inode
Date: Wed,  2 Dec 2026 18:05:49 +0000
Message-ID: <20261202180549.4103211-1-tristan@talencesecurity.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202142230.2786265-1-tristmd@gmail.com>
References: <20261202142230.2786265-1-tristmd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_100601_111302_ED704C7C 
X-CRM114-Status: UNSURE (   7.37  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Richard,

Your helper function is a nicer approach.

I went through the same analysis after sashiko flagged v4 and reached
the same conclusion: jffs2_xattr_free_inode() frees the slab objects
immediately without obsoleting the raw_node_refs, so using it at
runtime (outside put_super) leaves stale pointers for GC to follow.
Skipping the deletion and letting jffs2_free_ino_caches() clean up at
unmount is the right fix.

Reviewed-by: Tristan Madani <tristan@talencesecurity.com>

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
