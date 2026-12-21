Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 085FB606A31A
	for <linux-mtd@archiver.kernel.org>; Mon, 21 Dec 2026 13:08:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dkKFx3kt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=RvEZrT0/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=a5h9bR4jwJaXrm5ipz+sbzFBM76ECqW2y1SfbDUMYts=; b=dkKFx3ktCyZWJmky8MgDsOR1cG
	RdB03uvqv3/K/j+7AdvyTJ4LtLoxQKyRaRwkMRVczuLksB3kMmlg0dTK/RMf0KmjB+ffAyLiyzyWS
	OtsqugPHBQuynPaSBRvO20flDEMv+7KS9r7+z/uup043GdgLPGPRILJJCnmcSxovgio8ObeDGQT7G
	xukSLF8XlC1G5axKoDlvJXPAgB8vSrAuvXDBdp7Sfzd0HFERgtyyEoCtW+mWFNUXr5/NPpYrWGs/L
	cClYJ9Cn59cUSKBalNvV4XifzgLyv2AYCP+kccE9+YIWmZ3ADWTaNMmSZknSz+3ovtoT/Ju3r4o1r
	ANYcczkQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfd89-000000083gN-0gKf;
	Mon, 21 Dec 2026 13:08:45 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfd86-000000083fa-31f8
	for linux-mtd@lists.infradead.org;
	Mon, 21 Dec 2026 13:08:44 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso26588145e9.2
        for <linux-mtd@lists.infradead.org>; Mon, 21 Dec 2026 05:08:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797858520; x=1798463320; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zSGNULJ2/NRJTpTVYtuXPQCezB9MDLEYs/byvdCu9JY=;
        b=RvEZrT0/8ovARVFzQ7N2z2J/L+0X4KOIgS0kKmletTu+s5VFp3xDs/J4Wtz+mc6Mrj
         dCGuSqVuRGzaXsS+TfiUstX2+TE5i2FaRghg/SlDaojz7dfabWy+FQf+vvE42wKhGzR5
         VTRcwpI+ttuVfHDJiX4M7H+fj17LlCs96jzgsbVdKB868EgEoR1lMmSTtJ5vh0abXe3k
         se2FYUxyDaR1Ab6yEd9Mj1zsOQMLf/6ADFER8juRyxF84VMBWlekrQdcni79GYuJ8o4j
         XN8U6LlFxg7YKYkBfRXl0IdSwWWM1NSSsQmasCYsMAl0siWjZGBHsKgd6ZAjwtMt938U
         468A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797858520; x=1798463320;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zSGNULJ2/NRJTpTVYtuXPQCezB9MDLEYs/byvdCu9JY=;
        b=CzkBOsTjqUPGtXEYOv9G/6vH44mmuI4WDM5rHdizmPOOI0aTNUp+fyMw7h0471TAx2
         xI3YBvDn1vu40pcuCls4PcbbYac+GOY72wjatPnSaaeo86k1yK6yaHyvRmxyKTfeS2Fg
         k9rHz80v6A1DRCX7o4DOQMgdbGKXwAqku2YkPfHmTlBagHiQwcdlClkXzBo2oWciTZj8
         1GcYFpqP4jJuWg34g59Kb6lZ7gzTIIfjC2Yhsf51yQ4OvGrdJSjUb3wSF6tG/QKYAyNk
         JDWHtcb4n5n542sRdNwMfCRIgxQPIZ5lIlqlsnqhtWfUrO7Kxvpg15Igy7Yaq7ZgM7K7
         hZVg==
X-Forwarded-Encrypted: i=1; AL+hErFetQS2FNDEeSSHGzqeNtupcsyuct0Qk8SsPEAi7crZ8S955Ug3WSn7VpB33hY9oVKY6Lb+i4nhKZA=@lists.infradead.org
X-Gm-Message-State: AB4q+uGDqWKIZjjsg7en3ZYcin2mfhhE8oy4AsMMcbXrMG4I6c5JLOz3
	iRIW6J1q/OSq/yERELGnDI1I6KPXE+fPGWh2+l/5ukTliPlZJ7RBqvyKX+5GRcucJhM=
X-Gm-Gg: AZFdTZcsEXY9iUnI7uubiseOmo9GylEKcVbT6n6yUMOfjQBam6RnQSH0+A3jL9qpk3P
	s0j2BGIE4GHhkphKJzyTIxT++TSIJeByD0YXA40XtsZ2hFJo88YhT7xTdWGTrTh+YEMO4mf2Tb1
	ueevnas7WTeE1Pw1ZKLmsIthUWQFxPzo/ARieaK8IhTYZFfnrcjDdRQx3sFJCS4BilooHT0by2X
	Ek5r7dP7/aSIWHFarhfmDY8KRBvb1aTIacOtbOFXDvp3VHYMUcEXOmFH3DeloJI7Mkq9uCHjZRS
	cbMkmnPY650jh8frjUwxMCS36giAvaKWibqaa+ahyrECbvHJN9fRoXHm7d0FSPpR3nynNP4BXMc
	2wNMdIcNiNtGBTix3TI9tZ9X57PXJouyVCePf+Xfykr1Fm5MqRWIMlbkSW9rQrRGVoK/Vyq1pF/
	6DpsF8gDge1l1c3HV0vBDdikcbn3PD5bOXILxYGsxo2NN2/OkaLT6XimL227zkEp06K0hgM+41m
	SkMAUfxE2vYEPu5ENq1SRYeWeKKtSXUFuYa9hoeIRZ1jEtg0vPe5rmJM+2Tot1PRq5qEaB1I7mw
	j6Ige26j/8wBCEQEgXA4jIV6nQMKc+VSyFVvLl7vpKEOvbJFRcAPAbgW070I8NfCOfD5wH76b2B
	jeY3gQHHcjWQOlmgItJfw5SShFnSRkjHJFfSL0db7EDyKkpwwPWxk/ui24JnBLfSpeV1YyT9WbC
	pDtv2hU3w=
X-Received: by 2002:a05:600c:c088:b0:4bd:b54d:318e with SMTP id 5b1f17b1804b1-4bdb54d367amr88297365e9.21.1797858520054;
        Mon, 21 Dec 2026 05:08:40 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4ff7f6sm46191985ad.32.2026.12.21.05.08.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 05:08:37 -0800 (PST)
Message-ID: <57c614be-21e0-4f39-abb3-1aa9942734c4@clyso.com>
Date: Mon, 21 Dec 2026 14:08:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] fscrypt: don't report errors as policy violation in
 permitted context check
To: Chao Yu <chao@kernel.org>, linux-fscrypt@vger.kernel.org,
 Eric Biggers <ebiggers@kernel.org>
Cc: Jaegeuk Kim <jaegeuk@kernel.org>, linux-ext4@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net, linux-mtd@lists.infradead.org,
 ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261218120533.2866891-3-chao@kernel.org>
 <20261218120533.2866891-4-chao@kernel.org>
 <b08c8359-0a79-4dae-ace4-34b1de4a9556@clyso.com>
 <953b151e-4168-4392-acf6-22c69fbe0063@kernel.org>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <953b151e-4168-4392-acf6-22c69fbe0063@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_050842_958361_B7000D83 
X-CRM114-Status: GOOD (  20.23  )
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
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 08:15:07PM +0800, Chao Yu wrote:
 > Seems even w/o patch 2/2, previously, open() may return ENOBUFS when 
dentry
 > cache exists, then after patch 2/2, it becomes more consistent for 
all error
 > paths now.

Yes.  -ENOBUFS has been there since 2d332d5bc424 ("ceph: fscrypt_auth
handling for ceph"), it is not something this series adds.  2/2 only
lets it reach the first open(), link() and rename() too.

One small note: the cached open() gives -ENOBUFS for regular files
only.  ceph_open() calls fscrypt_file_open() only for S_ISREG, so a
cached open() of a directory with a broken context still succeeds.
That is the separate ceph issue from the end of my last mail.

 > For the log, we can return -EPERM from ceph_crypt_get_context() to 
keep caller
 > to print "Inconsistent encryption context" message, or maybe we can 
print more
 > details in below error path inside ceph_crypt_get_context()? Do you 
have any
 > suggestion on this? :)

I would do neither, and leave ceph_crypt_get_context() alone in this
series.

-EPERM from ->get_context() does not look right to me:

- ->get_context() is not only called for the permitted context check.
   Every fscrypt_get_encryption_info() caller gets its return value, so
   open() and truncate (through fscrypt_require_key()), readdir() and
   so on would fail with -EPERM, with no "Inconsistent encryption
   context" message there.

- After 2/2, -EPERM from fscrypt_check_permitted_context() means "the
   two policies differ".  If a filesystem returns -EPERM for a context
   it cannot read, the two cases are mixed again, only one level down,
   and link/rename map it back to -EXDEV.

The ceph case is the same question as the ext4 one in 2): the inode is
marked encrypted, but there is no context that can be read.  ext4
reports it as -ENODATA, ceph as -ENOBUFS.  The MDS stores fscrypt_auth
as an opaque blob and does not check it, so for ceph this is the
"somebody else wrote a bad context" case as well.  I think both should
get the same answer.  If Eric wants them to stay a policy violation,
the place for that is fscrypt_check_permitted_context(), which can map
the ->get_context() error for every filesystem, not ceph's
->get_context().  If the error is returned as is, as Eric suggested to
you before, that is fine for ceph too.

For the log, I don't think ceph needs more. 
fscrypt_get_encryption_info() already prints

   fscrypt (ceph, inode ...): Error -105 getting encryption context

which has the inode and the reason, and it is rate limited.  Losing the
"Inconsistent encryption context" line for this case is OK, since that
message is now for a real policy mismatch only.

-ENOBUFS itself is an odd errno to return to userspace, I agree, but
that is for ceph to sort out and not for a fix that goes to fs/crypto.
If we change it, I will send it as a separate ceph patch.


 > Either way, I'll update the commit message table to not imply only
 > transient errors will be propagated.

Thanks.  Maybe name the two cases there, a missing context (-ENODATA,
seen on ext4) and a context that ceph cannot parse (-ENOBUFS), so the
errno change is easy to find later.

Thanks,
- Xiubo

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
