Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52EAE606A32F
	for <linux-mtd@archiver.kernel.org>; Tue,  1 Dec 2026 13:54:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4/Ra1/NA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qgc7QJ3Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pTGPG185UE3uz28gzw8u7oaMcCplqxO/qTFUcJi9MGM=; b=4/Ra1/NArAqaXkOMk8/IhMU55I
	SMW8I1rJWmdcCXDAWUdeC9N9a0ZtCO+dNj0FPqefo0raSJS3/w6Z1QUs5qJvvcKIGHE+UhzmJn41j
	RcAjdU92gyTfzOnUlT/wcXr+OXkj80nbtWPgV21iofDa+WoPVsjW1m2/HUFJa5bYZQIoO+DFiUjIQ
	ENcwIR6jQ1bnvCGNzlfWibI10o+YPOsANs/wdLWTsEXaExaPLV1bVrBIxBMwVJiMghIT93+qqGDOJ
	T0mVrB4yEEaDutNPFDVX6/f5nIiiaGRnHATTmJDjbpcX/4nte1Zq++wG0vnoGYfQNXUEzAMn3NT30
	LVa//JsQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYOJH-00000008KbQ-3v68;
	Tue, 01 Dec 2026 13:54:19 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYOJG-00000008KbG-1j6o
	for linux-mtd@lists.infradead.org;
	Tue, 01 Dec 2026 13:54:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 66C6860D0F;
	Tue,  1 Dec 2026 13:54:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA04C1F0089B;
	Tue,  1 Dec 2026 13:54:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796133257;
	bh=4WvA8mf1z/D+jPBbEyANTQ7dOf+rAHqE2CYU0smuugY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Qgc7QJ3Q3njY5YKUu1XCuVrv/EENTkIfOFxZL34o2ICg18oUdpSxQznq7uL3kz2wM
	 ISJA6+oNyqumag8qbt0wlCa45NcSGFEmmVbJufzcsgPVLdiXZzOon/Ha98HFhMlriG
	 tFw3N5V/71rxDUYdbED2L0WfFl/kwZrxiHx/aGap+1hYgubahJj9/zdendxEY1wmuc
	 WiyXiOSJy/iT0bX81apxK5QLUw7wvu+SCtJBMNlVnhApRtet9KnjwNDcnurUPljo7l
	 ce7OOjhW9ZVyVzLSKZywwjS8jLfNaJOeXK3+kgi1321jP27gMzvPiwYJZLBjkRKDZy
	 6nPQn/iCm9tow==
Message-ID: <sashiko-outbox-243428@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] fs: return ERR_PTR() from iget_locked() and friends
To: "Konstantin Adzer" <info@massivetech.ru>, "Alexander Viro" <viro@zeniv.linux.org.uk>, "Christian
 Brauner" <brauner@kernel.org>
Cc: "Jonathan Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Dan Williams" <djbw@kernel.org>, "Vishal
 Verma" <vishal.l.verma@intel.com>, "Dave Jiang" <dave.jiang@intel.com>, "Alison
 Schofield" <alison.schofield@intel.com>, "Eric Van Hensbergen" <ericvh@kernel.org>, "Latchesar
 Ionkov" <lucho@ionkov.net>, "Dominique Martinet" <asmadeus@codewreck.org>, "Christian
 Schoenebeck" <linux_oss@crudebyte.com>, "David Sterba" <dsterba@suse.com>, "David
 Howells" <dhowells@redhat.com>, "Marc Dionne" <marc.dionne@auristor.com>, "Luis
 de Bethencourt" <luisbg@kernel.org>, "Salah Triki" <salah.triki@gmail.com>, "Chris
 Mason" <mason@kernel.org>, "Ilya Dryomov" <idryomov@gmail.com>, "Alex
 Markuze" <amarkuze@redhat.com>, "Xiubo Li" <xiubo.li@clyso.com>, "Viacheslav
 Dubeyko" <slava@dubeyko.com>, "Jan Harkes" <jaharkes@cs.cmu.edu>, coda@cs.cmu.edu, "Nicolas
 Pitre" <nico@fluxnic.net>, "Tyler Hicks" <code@tyhicks.com>, "Gao Xiang" <xiang@kernel.org>, "Chao
 Yu" <chao@kernel.org>, "Yue Hu" <zbestahu@gmail.com>, "Jingbo Xu" <jefflexu@163.com>, "Sandeep
 Dhavale" <dhavale@google.com>, "Hongbo Li" <hongbohbli@tencent.com>, "Chunhai
 Guo" <guochunhai@vivo.com>, "Jan Kara" <jack@suse.cz>, =?utf-8?b?VGhl?=
 =?utf-8?b?b2RvcmUgVHMnbw==?= <tytso@mit.edu>, "Andreas Dilger" <adilger.kernel@dilger.ca>, "Baokun
 Li" <libaokun@linux.alibaba.com>, "Ojaswin Mujoo" <ojaswin@linux.ibm.com>,
 =?utf-8?b?Uml0ZXNoIEhhcmphbmkgKElCTSk=?= <ritesh.list@gmail.com>, "Zhang Yi" <yi.zhang@huawei.com>, "Jaegeuk
 Kim" <jaegeuk@kernel.org>, "Miklos Szeredi" <miklos@szeredi.hu>, "Andreas
 Gruenbacher" <agruenba@redhat.com>, "John Paul Adrian Glaubitz" <glaubitz@physik.fu-berlin.de>, "Yangtao
 Li" <frank.li@vivo.com>, "Richard Weinberger" <richard@nod.at>, "Anton
 Ivanov" <anton.ivanov@cambridgegreys.com>, "Johannes Berg" <johannes@sipsolutions.net>, "Mikulas
 Patocka" <mikulas@artax.karlin.mff.cuni.cz>, "David Woodhouse" <dwmw2@infradead.org>, "Dave
 Kleikamp" <shaggy@kernel.org>, "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Tejun
 Heo" <tj@kernel.org>, "Trond Myklebust" <trondmy@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>, "Ryusuke Konishi" <konishi.ryusuke@gmail.com>, "Namjae
 Jeon" <linkinjeon@kernel.org>, "Hyunchul Lee" <hyc.lee@gmail.com>, "Konstantin
 Komarov" <almaz.alexandrovich@paragon-software.com>, "Mark Fasheh" <mark@fasheh.com>, "Joel
 Becker" <jlbec@evilplan.org>, "Joseph Qi" <joseph.qi@linux.alibaba.com>, "Heming
 Zhao" <heming.zhao@suse.com>, "Mike Marshall" <hubcap@omnibond.com>, "Martin
 Brandenburg" <martin@omnibond.com>, "Amir Goldstein" <amir73il@gmail.com>, "Anders
 Larsen" <al@alarsen.net>, "Paulo Alcantara" <pc@manguebit.org>, "Ronnie
 Sahlberg" <ronniesahlberg@gmail.com>, "Shyam Prasad N" <sprasad@microsoft.com>, "Tom
 Talpey" <tom@talpey.com>, "Bharath SM" <bharathsm@microsoft.com>, "Phillip
 Lougher" <phillip@squashfs.org.uk>, "Zhihao Cheng" <chengzhihao1@huawei.com>, "Jori
 Koolstra" <jkoolstra@xs4all.nl>, "Damien Le Moal" <dlemoal@kernel.org>, "Naohiro
 Aota" <naohiro.aota@wdc.com>, "Johannes Thumshirn" <jth@kernel.org>, "Johannes
 Weiner" <hannes@cmpxchg.org>, =?utf-8?b?TWljaGFsIEtvdXRuw70=?= <mkoutny@suse.com>, nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, v9fs@lists.linux.dev, codalist@coda.cs.cmu.edu, linux-ext4@vger.kernel.org, gfs2@lists.linux.dev, linux-mtd@lists.infradead.org, devel@lists.orangefs.org, samba-technical@lists.samba.org, dsterba@suse.cz, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>
In-Reply-To: <367d7105e3efbc364ff4feb2facd723ad5ab0cc3.1796132090.git.info@massivetech.ru>
References: <cover.1796132090.git.info@massivetech.ru>
 <367d7105e3efbc364ff4feb2facd723ad5ab0cc3.1796132090.git.info@massivetech.ru>
Date: Tue, 01 Dec 2026 13:54:13 +0000
X-BeenThere: linux-mtd@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux MTD discussion mailing list <linux-mtd.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mtd/>
List-Post: <mailto:linux-mtd@lists.infradead.org>
List-Help: <mailto:linux-mtd-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mtd>,
 <mailto:linux-mtd-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
bm8gbmV3IGlzc3VlcwppbiB0aGlzIHBhdGNoLCBidXQgbm90aWNlZCAyIHJlbGF0ZWQgcHJlLWV4
aXN0aW5nIGlzc3VlcyBpdCBkb2VzIG5vdAppbnRyb2R1Y2U6Ci0gW0hpZ2hdIGlzb2ZzOiBtaXNz
aW5nIGVycm9yIGNvZGUgaW4gb3V0X3Rvb21hbnkgcGF0aCBvZgogIGlzb2ZzX3JlYWRfbGV2ZWwz
X3NpemUoKSBbMV0KLSBbSGlnaF0gdWZzOiBkaXZpc2lvbi1ieS16ZXJvIGluIHVmc19pZ2V0KCkg
WzJdCi0tCgpjb21taXQgYWRiODhmYjQ1N2JmYjkwMzc1YjJiMGNkYmU2MjI5N2FhOWNlNjE0NgpB
dXRob3I6IEtvbnN0YW50aW4gQWR6ZXIgPGluZm9AbWFzc2l2ZXRlY2gucnU+CgpmczogcmV0dXJu
IEVSUl9QVFIoKSBmcm9tIGlnZXRfbG9ja2VkKCkgYW5kIGZyaWVuZHMKClRoaXMgY29tbWl0IGNo
YW5nZXMgaWdldF9sb2NrZWQoKSwgaWdldDVfbG9ja2VkKCksIGlnZXQ1X2xvY2tlZF9yY3UoKSwK
YW5kIGlub2RlX2luc2VydDUoKSB0byByZXR1cm4gYW4gRVJSX1BUUigpIGluc3RlYWQgb2YgTlVM
TCBvbiBmYWlsdXJlLAphbmQgdXBkYXRlcyB0aGVpciBjYWxsZXJzIGFjcm9zcyB0aGUgdHJlZSB0
byBjaGVjayBJU19FUlIoKS4KClsgLi4uIF0KCj4gZGlmZiAtLWdpdCBhL2ZzL2lzb2ZzL2lub2Rl
LmMgYi9mcy9pc29mcy9pbm9kZS5jCj4gaW5kZXggNDgyNGU0Mjk5NWNjZi4uNDcyMTJlZWQ4MjY5
ZiAxMDA2NDQKPiAtLS0gYS9mcy9pc29mcy9pbm9kZS5jCj4gKysrIGIvZnMvaXNvZnMvaW5vZGUu
Ywo+IEBAIC0xNTA0LDggKzE1MDQsOCBAQCBzdHJ1Y3QgaW5vZGUgKl9faXNvZnNfaWdldChzdHJ1
Y3Qgc3VwZXJfYmxvY2sgKnNiLAo+ICAJaW5vZGUgPSBpZ2V0NV9sb2NrZWQoc2IsIGhhc2h2YWws
ICZpc29mc19pZ2V0NV90ZXN0LAo+ICAJCQkJJmlzb2ZzX2lnZXQ1X3NldCwgJmRhdGEpOwo+ICAK
PiAtCWlmICghaW5vZGUpCj4gLQkJcmV0dXJuIEVSUl9QVFIoLUVOT01FTSk7Cj4gKwlpZiAoSVNf
RVJSKGlub2RlKSkKPiArCQlyZXR1cm4gaW5vZGU7Cj4gIAo+ICAJaWYgKGlub2RlX3N0YXRlX3Jl
YWRfb25jZShpbm9kZSkgJiBJX05FVykgewo+ICAJCXJldCA9IGlzb2ZzX3JlYWRfaW5vZGUoaW5v
ZGUsIHJlbG9jYXRlZCk7CgpbU2V2ZXJpdHk6IEhpZ2hdClRoaXMgcHJvYmxlbSB3YXNuJ3QgaW50
cm9kdWNlZCBieSB0aGlzIHBhdGNoLCBidXQgY2FuCmlzb2ZzX3JlYWRfbGV2ZWwzX3NpemUoKSBy
ZXR1cm4gMCBvbiB0aGUgb3V0X3Rvb21hbnkgZXJyb3IgcGF0aCB3aGVuCmNhbGxlZCBmcm9tIGlz
b2ZzX3JlYWRfaW5vZGUoKSBbMV0/Cgpmcy9pc29mcy9pbm9kZS5jOmlzb2ZzX3JlYWRfbGV2ZWwz
X3NpemUoKSB7CgkuLi4KCQlpKys7CgkJaWYgKGkgPiAxMDApCgkJCWdvdG8gb3V0X3Rvb21hbnk7
Cgl9IHdoaWxlIChtb3JlX2VudHJpZXMpOwpvdXQ6CglrZnJlZSh0bXBkZSk7CglicmVsc2UoYmgp
OwoJcmV0dXJuIDA7CgkuLi4Kb3V0X3Rvb21hbnk6CglwcmludGsoS0VSTl9JTkZPICIlczogTW9y
ZSB0aGFuIDEwMCBmaWxlIHNlY3Rpb25zID8hPywgYWJvcnRpbmcuLi5cbiIKCQkiaXNvZnNfcmVh
ZF9sZXZlbDNfc2l6ZTogaW5vZGU9JWxsdVxuIiwKCQlfX2Z1bmNfXywgaW5vZGUtPmlfaW5vKTsK
CWdvdG8gb3V0Owp9CgpXaGVuIGFuIGltYWdlIGhhcyBhIGZpbGUgd2l0aCBtb3JlIHRoYW4gMTAw
IHNlY3Rpb25zLCBvdXRfdG9vbWFueSBqdW1wcwp0byBvdXQgYW5kIHJldHVybnMgMCwgc28gaXNv
ZnNfcmVhZF9pbm9kZSgpIHRyZWF0cyB0aGUgbWFsZm9ybWVkIGlub2RlIGFzCnZhbGlkIGFuZCB1
bmxvY2tzIGl0IHdpdGggdHJ1bmNhdGVkIHNpemUuCgpbIC4uLiBdCgo+IGRpZmYgLS1naXQgYS9m
cy91ZnMvaW5vZGUuYyBiL2ZzL3Vmcy9pbm9kZS5jCj4gaW5kZXggZmVjNzAxMzMwZDY3Zi4uOWQw
MGU3NWM4ZmFiMiAxMDA2NDQKPiAtLS0gYS9mcy91ZnMvaW5vZGUuYwo+ICsrKyBiL2ZzL3Vmcy9p
bm9kZS5jCj4gQEAgLTY1Myw4ICs2NTMsOCBAQCBzdHJ1Y3QgaW5vZGUgKnVmc19pZ2V0KHN0cnVj
dCBzdXBlcl9ibG9jayAqc2IsIHVuc2lnbmVkIGxvbmcgaW5vKQo+ICAJfQo+ICAKPiAgCWlub2Rl
ID0gaWdldF9sb2NrZWQoc2IsIGlubyk7Cj4gLQlpZiAoIWlub2RlKQo+IC0JCXJldHVybiBFUlJf
UFRSKC1FTk9NRU0pOwo+ICsJaWYgKElTX0VSUihpbm9kZSkpCj4gKwkJcmV0dXJuIGlub2RlOwo+
ICAJaWYgKCEoaW5vZGVfc3RhdGVfcmVhZF9vbmNlKGlub2RlKSAmIElfTkVXKSkKPiAgCQlyZXR1
cm4gaW5vZGU7Cj4gIAoKW1NldmVyaXR5OiBIaWdoXQpUaGlzIHByb2JsZW0gd2Fzbid0IGludHJv
ZHVjZWQgYnkgdGhpcyBwYXRjaCwgYnV0IGNhbiB1ZnNfaW5vdG9mc2JhKCkKZGl2aWRlIGJ5IHpl
cm8gcmlnaHQgYWZ0ZXIgdGhpcyBjaGVjayB3aGVuIG1vdW50aW5nIGEgY29ycnVwdGVkIFVGUyBp
bWFnZQpbMl0/Cgpmcy91ZnMvaW5vZGUuYzp1ZnNfaWdldCgpIHsKCS4uLgoJdWZzaSA9IFVGU19J
KGlub2RlKTsKCgliaCA9IHNiX2JyZWFkKHNiLCB1c3BpLT5zX3NiYmFzZSArIHVmc19pbm90b2Zz
YmEoaW5vZGUtPmlfaW5vKSk7Cn0KCmZzL3Vmcy91ZnNfZnMuaDoKI2RlZmluZQl1ZnNfaW5vdG9j
Zyh4KQkJKCh1bnNpZ25lZCBpbnQpKHgpIC8gdXNwaS0+c19pcGcpCiNkZWZpbmUJdWZzX2lub3Rv
Y2dvZmYoeCkJKCh1bnNpZ25lZCBpbnQpKHgpICUgdXNwaS0+c19pcGcpCiNkZWZpbmUJdWZzX2lu
b3RvZnNiYSh4KQkoKCh1NjQpdWZzX2NnaW1pbih1ZnNfaW5vdG9jZyh4KSkpICsgdWZzX2lub3Rv
Y2dvZmYoeCkgLyB1c3BpLT5zX2lub3BmKQoKdWZzX2ZpbGxfc3VwZXIoKSBwb3B1bGF0ZXMgdXNw
aS0+c19pcGcgYW5kIHVzcGktPnNfaW5vcGYgZnJvbSB0aGUgb24tZGlzawpzdXBlcmJsb2NrIHdp
dGhvdXQgY2hlY2tpbmcgdGhhdCB0aGV5IGFyZSBub24temVybywgc28gbG9hZGluZyB0aGUgcm9v
dAppbm9kZSBpbiB1ZnNfaWdldCgpIHRyaWdnZXJzIGEgZGl2aWRlIGVycm9yIGlmIGVpdGhlciBm
aWVsZCBpcyB6ZXJvLgoKWzFdIGh0dHBzOi8vc2FzaGlrby5kZXYvIy9idWcvbGludXgtMDMyODZk
ZWItYWE2NS00NGFmLTlkMGEtN2FjMzg4NDQ4NDdjClsyXSBodHRwczovL3Nhc2hpa28uZGV2LyMv
YnVnL2xpbnV4LTZiZGUxOGE2LWNlZTUtNDc4Ny1iMDczLTllNjIyZmNhZmNkOQoKLS0gClNhc2hp
a28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC9jb3Zlci4xNzk2
MTMyMDkwLmdpdC5pbmZvQG1hc3NpdmV0ZWNoLnJ1P3BhcnQ9MwoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9u
IG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2xpbnV4LW10ZC8K
