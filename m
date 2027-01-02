Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2AF4606A685
	for <linux-mtd@archiver.kernel.org>; Sat,  2 Jan 2027 06:12:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1QPGieTf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VSmA0y94
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=iPGJ6m9iFFVS78tf+HASoj9VxJlWBcT84dkcNCipg8E=; b=1QPGieTf/O9PyWYODqoTNzugv2
	YlT/Te88IjxFv5zGrY3K+FMo+GxnPzJsXeb+66yVdUEEVbEZyKQe7cDsGDaxYdcPXyWi7TRuITGV7
	OGAK/d17v4uPVDFZrPjdOl93cp5pfzEGhHoJyAp0dm+sut3j7jeZFLrhUmK9BORIxfE4iVj52y+wB
	53wts8wcKmgKBmMZBwClCU+Yqyc1TpLuPFaVf557BkUf9eTyYhbYbQ83h/LY4twjbGi5MiJ+zunMH
	t22ghOCB3VB0rtbF5hmt+Gq8eEwFZKX0kLrJSp+6ONaI0iBUnbKY1FVcFwTobmV0DJjVh7jcj/e91
	XHyytK1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjsMC-000000029yp-3QFA;
	Sat, 02 Jan 2027 06:12:48 +0000
Received: from mail-pg1-x534.google.com ([2607:f8b0:4864:20::534])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjsMA-000000029yU-0BKz
	for linux-mtd@lists.infradead.org;
	Sat, 02 Jan 2027 06:12:47 +0000
Received: by mail-pg1-x534.google.com with SMTP id 41be03b00d2f7-ce464b5c47bso340691a12.2
        for <linux-mtd@lists.infradead.org>; Fri, 01 Jan 2027 22:12:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798870365; x=1799475165; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=l82gkYEvvqf/y/ZIGgSKJYTQzQU3rpvyz+9L9C6NYNs=;
        b=VSmA0y94VVc3ELxUAxuIcVsG0dxbsbwfgZstJj0I07Y8DX7zUDDRFOI+Do6/6l2tjR
         fK9XFQUeywnLphFuIXvIL1arH2X0TksCf+8w2p3/dWWNx5sFmiEOkatye+h6oskibBlY
         ERSeYBe33Rzn2RrsArr4BSj7QQcItMl2g3EAHETsltpgPpwmXzYWbfVjKaSFM8d2csuO
         BIm0EM3EHJnSVk8TdC0PR4AFgUyJNW+SjupdZlmw61SG3amVbMVjC3i58haHrIGlHTsi
         FNK3I2EgAflJXdki3WNWU2pGobZDXcaqLBHZ/dpOMR3a37TZ2CjsjqOryu0fgbkb7jVY
         4ENA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798870365; x=1799475165;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l82gkYEvvqf/y/ZIGgSKJYTQzQU3rpvyz+9L9C6NYNs=;
        b=Kf7Owuu52LVC16wBIIFJxNbHAwKNj/XdtBLoBPfLLIq1kwAB0FMiBgxxzd4LJiPCkD
         sDE/IzASx8sALybtOzpeyaSIOkNoRHSviz5a2Bz2R+5dLvQOXDiZ6ZcKEbn7iZ1hTK1R
         MVs/U1niIP1PwcR1+m4aFY0GGhwLU/UG0u8/bBop41w89g0HOupKL7jXueA7z2BUJT+Y
         YNyWNKXGBmRrIKcKq29zhv6iw4wXcbY6G9j1UwzRrlrxiuyBBBOA0HUQ/XmFYcWCuFgJ
         QkF/Eu3yJUKQzNbRHrsw5KZjHlqNR9O17nPOHA9H6TZyr6Oa87wmJWbHnHsKKPbLoa+B
         RK/Q==
X-Forwarded-Encrypted: i=1; AL+hErEwepg3EjlswFSVy0BfBYDpsduDM1pntJuwVotH/0a6fhxyCEoYG//h10H455Amj1YqvvwHCkkDAi8=@lists.infradead.org
X-Gm-Message-State: AB4q+uETC7EqngKG4cdsZq6N8PtuMnTJAnIQUOGa+C71mWZWc17b+x1X
	2EDEOQwLK4o6aI8POImYz33qko9PUkb6LgC53cDzkU03Sg0QFevzeGS/
X-Gm-Gg: AZFdTZewzSHkyFOB5tJKocxa3aG18ftI35e5REkEhswArjRNfOVVFz0RD/dk4WViay3
	9gahrxi+8RDXG6p0VpU+JTy7GRWmBXv7/HoFYYPYrSasc/iwfDsYST/6pXYC7W8c1MYKvEctX6y
	3BIqB00ZAm7RraGCwEQDkoF3kmd+o0LzC92IXrEFrODSJ/Ke9bGtzAcSx47NnodcFMKDmhW1Ww7
	MANvrZ6lWaHjO1FKKip63tW/wTPppoSbbks409E749aObg4l9Zax9K63LoyL87z3c4MPwvnrEPJ
	I3nLOCZakOu7Cdhtkdf5v/Mr/UAO30QuZxjEKD3HwsnLLyDXhlG59j5glgxmfshpZ2H2Lrukwtr
	I7f3HePcX3WzO0mlwex9Dl1cKSdBE/rAGJmbp3+Wfl4aSOcXXaiqeUOrLHfXcufzpaDGsh2j86b
	GMxQApRT/3No03cUYx/VaQ/rQT8i6ZbXawCjhpiJeri5FD2JSroQfE0y/OFtCaD1NZFB1YCeYgI
	Izk4mFWAxy4hUiyfrSErxQ0EiBazjeeAP8y6l5hR7QH+fEsyjuz6/uP5gge9QF99VWE08bEzPuc
	SG9+iZN/SeEQnL7Ti7AKH3JrfhdRuKyhwri31ExqC1gEinVF6IfzzdBoVi8+mwoVOFabL9/UNAY
	Fni++ToAoCB0kZyzEkRSPmFgFENb6
X-Received: by 2002:a05:6a00:2988:b0:8a0:92ec:5f1c with SMTP id d2e1a72fcca58-8f2749f649fmr45137456b3a.0.1798870364357;
        Fri, 01 Jan 2027 22:12:44 -0800 (PST)
Received: from lima-ssd.tail011d47.ts.net ([49.216.105.185])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246252457sm29886352b3a.22.2027.01.01.22.12.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 22:12:43 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Richard Weinberger <richard@nod.at>
Cc: Zhihao Cheng <chengzhihao1@huawei.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Artem Bityutskiy <dedekind1@gmail.com>,
	linux-mtd@lists.infradead.org
Subject: [PATCH 0/9] ubi, ubifs: fix mounts which fail after a power cut
Date: Sat,  2 Jan 2027 14:11:55 +0800
Message-ID: <20270102061205.4041-1-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_221246_120906_8F06B114 
X-CRM114-Status: GOOD (  51.27  )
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

After a power cut at the wrong moment, UBIFS may not mount any more. It
is always the same pattern: UBIFS un-maps an LEB, the power is cut, and
the next mount still reads this LEB. UBIFS expects that it is back with
its old data, because UBI erases it later. But it may also be different:

- The LEB is back with garbage, because the power was cut in the erase
  (patches 4 to 7, and 9). This is what happens most, see below.
- The LEB is back with nodes of the current log (patch 2). This takes
  three power cuts in a row, two of them in the middle of a commit.
- The LEB is empty, but the index of the last commit still refers to it
  (patch 3). This takes a file which is deleted while it is open, and
  two power cuts. The patches after this one would make it more likely,
  because then UBI erases this LEB earlier. So it comes before them.

The one with the deleted file came with v5.3, the others are from 2008.

It does not happen often. With the times of a real NAND, and with power
cuts at random moments in which it is busy, 1 of 8000 power cuts ended
with a UBIFS that does not mount, and none of 8000 with the patches. The
tests below aim at the bad moments, so there it is much more.

Patch 1 is for UBI. Since 2.6.37 it refuses a device with 20 to 39 PEBs
when a single one of them is corrupted. With the other patches a power
cut leaves such a PEB a bit more often, see "A side effect" below. So
this one comes first.

Patch 8 is for another old bug, which came up in the tests. Here UBIFS
mounts, but a synced name may be gone. This takes three or more names
with the same hash in one directory, so it is very rare.


Patches 4 to 7, and 9: an interrupted erase

An erase turns the zeros of a PEB into ones, but not all of them at the
same moment. [1] measured it on SLC NAND chips: for the first 50 to
240 us the old data are still there, then all the cells change in less
than 10 us, and the chip stays busy until 400 us to 2 ms. [2] stopped
erases with a RESET command, and some zeros become ones before the
others. So every erase goes through a short moment in which only a few
bits have changed. If the power is cut then, the ECC can often still
correct the UBI headers, because they are short, but not the data. When
UBI attaches the device again, it maps the LEB again, and now the LEB
contains garbage. (If the headers are broken as well, UBI erases the PEB
again, and all is fine.)

Garbage is an error, and a mount reads such LEBs in five places:

- Patches 4 to 6: the log, the orphan area and the two LEBs of the
  master node. The mount reads them until it finds old nodes.
- Patch 7: a journal LEB in which the last recovery has found no node to
  keep. The log still refers to it.
- Patch 9: an LEB which the garbage collector has emptied since the last
  commit. The replay looks there for the names of directory entries.

With patches 4 to 7 UBIFS does not un-map these LEBs any more. The old
nodes stay there, and when UBIFS needs the LEB again, the first node
replaces them atomically, with ubifs_leb_change(). UBI erases the old
PEB only after that. With patch 9 an ECC error during the replay only
means that there is no valid node, like a wrong CRC. The cells of such
an LEB may be unstable, so now the replay reads an old entry only once.
Nothing changes after the mount.

Half-erased blocks do happen: in 2014 a reboot test of a real board
found some [3], and UBIFS coped with those. Artem wrote in that thread
that it may not always: "next time you mount UBIFS it may start reading
from it (e.g., if this was a journal PEB), and get errors". He suggested
to emulate interrupted erases, and this is how all of this was found.

There are reports on this list which look the same. In the power cut
test in [4], most failures on an SLC NAND are "failed to recover master
node", after an ECC error in this LEB. It is not clear if this was the
reason.

The first thing that Artem suggested in that thread [3] is another fix:
UBI destroys the headers before the erase, as nor_erase_prepare() does
for NOR. He was "not opposed to this solution in upstream too, if it
works for everyone". It would help in all five places at once. But then
UBI has to program a page which is already programmed, and not every
NAND allows that. It is also at least one more write for every erase.

In a test with 100 commits the number of page writes and erases stays
the same (1611 and 113, before: 1612 and 114). A mount reads one more
LEB, the one with the old log.


A side effect

With patch 4 UBI erases the old log PEB in the middle of a commit, and
not after it any more. If the power is cut in this erase, the commit is
not finished. Then the next mount writes the heads of the index and of
the LPT to new PEBs, and UBI erases the old ones. So after power cuts
UBI erases more PEBs of the LPT. In 8000 power cuts at random moments,
with the times of a real NAND, these were 239 PEBs without the patches
and 847 with them. Without power cuts there is no difference.

Such a PEB often has few zeros. If the power is cut again, right after
the start of its erase, then the VID header may be broken and the data
still good. UBI does not know what this PEB is, and does not use it any
more ("corrupted and preserved"). Nothing is lost but this PEB. This can
happen without the patches, too, but with them it is more likely. In the
30000 runs of the first two lines below it came 6 times on arm64 and 7
times on x86_64, and never without the patches. If the device has only
20 to 39 PEBs, UBI refuses the whole device. This is why patch 1 comes
first.

At a random moment it is very unlikely: the moments at which a power cut
would do it are 0.12 ppm of the time in which the NAND is busy without
the patches, and 0.15 ppm with them.

There are also more writes of the LPT now. If the power is cut at the
very end of such a write, and the cells stay unstable, UBI may take the
new PEB and erase the old one, and later the new one can't be read. In
the 100000 runs with unstable cells below, a page of the LPT could not
be read in 20 runs, and in 5 without the patches. All 20 failed again
when they were repeated, and each time it was this write.


All patches have Cc: stable, because nothing repairs such a file system
by itself, and a board with its root file system on this flash does not
boot any more. fsck.ubifs -b -y of mtd-utils 2.3.0 repairs it, and then
the synced files are all there, and now and then a deleted one, too. In
the case of patch 7 it has to run twice, and in the case of patch 2 it
gives up. The patches apply to all stable trees from 5.10 on. A device
which already has the problem works again only with patches 1, 3 and 9.


Reproducer for patch 4, on nandsim. nandsim can't interrupt an erase. So
the script copies the PEB before the commit, waits until UBI has erased
it, and writes the copy back with 0.3% of its zeros turned into ones.

--- 8< ---
#!/bin/sh
# As root. Needs mtd-utils, xxd, awk, and the modules nandsim, ubi and ubifs.
modprobe nandsim id_bytes=0x20,0xa1,0x00,0x15 bch=4 parts=64
modprobe ubi; modprobe ubifs
MTD=/dev/$(sed -n 's/:.*"NAND simulator partition 0"//p' /proc/mtd) SIZE=131072
ubiattach -p $MTD; ubimkvol /dev/ubi0 -N test -m
mount -t ubifs ubi0:test /mnt || exit
dd if=/dev/urandom of=/mnt/file bs=2000 count=64 conv=fsync

# hex <offset> <length>: what is there on the NAND
hex() { dd if=$MTD bs=1 skip=$1 count=$2 2> /dev/null | xxd -p; }

# Copy the PEB of LEB 3 (the first one of the log): the VID header tells
peb=0
until [ "$(hex $((peb * SIZE + 520)) 8)" = 0000000000000003 ]; do
	peb=$((peb + 1))
done
nanddump -n -o -s $((peb * SIZE)) -l $SIZE -f /tmp/old $MTD

# A commit: UBIFS does not need LEB 3 any more
sync; sleep 1
umount /mnt; ubidetach -p $MTD

# Has UBI erased the PEB? Then pretend that this erase was interrupted
# early: the old data again, but 0.3% of the zeros are already ones
if [ "$(hex $((peb * SIZE + 512)) 4)" = ffffffff ]; then
	xxd -p -c 32 /tmp/old | awk 'BEGIN { srand(1); h = "0123456789abcdef" }
	{
		for (i = 1; i <= length($0); i++) {
			d = index(h, substr($0, i, 1)) - 1
			for (b = 1; b < 16; b *= 2)
				if (int(d / b) % 2 == 0 && rand() < 0.003)
					d += b
			printf "%s", substr(h, d + 1, 1)
		}
		print ""
	}' | xxd -r -p > /tmp/half
	flash_erase $MTD $((peb * SIZE)) 1
	nandwrite -n -o -s $((peb * SIZE)) $MTD /tmp/half
fi

ubiattach -p $MTD
for i in 1 2 3 4 5; do
	mount -t ubifs ubi0:test /mnt || exit
	echo "mount $i works"
	echo $i > /mnt/i; sync; umount /mnt
done
--- >8 ---

Without the patches (v7.4):

  mount: mounting ubi0:test on /mnt failed: Structure needs cleaning

With them UBI does not erase this PEB, and all five mounts work. The
same for the orphan area and for the master node gives the same result.


Tests in QEMU, on v7.4-rc7 for arm64 and on v7.4 for x86_64. (fs/ubifs
and drivers/mtd are the same in both.)

- The simulated NAND is an SLC one with 2 KiB pages and 4-bit BCH from
  the kernel. Each run has random file operations with fsync and sync,
  and up to four power cuts. After each one, everything that was synced
  must be there. Some runs fill the file system. The table shows how
  many of 15000 runs end with a UBIFS that does not mount, on arm64 and
  on x86_64. (If it mounts after one or two more tries, the run is not
  in the table.)

    the power is cut                      before        after
    in the first 2% of an erase           3043  3087    0  0
    anywhere in an erase                   657   660    0  0
    in a program                             5     5    0  0
    between two of them                      1     1    0  0
    in one of them, unstable cells         117   119    2  2

  In the other lines all runs are all right with the patches. In the
  last one, the cells which were changing read as 0 or 1 at random
  afterwards. So some pages can be read at first, but not later, and the
  patches do not help against that. 100000 new runs on x86_64 show what
  is left:

                                          before        after
    UBIFS does not mount                     826           25
    only after one or two more tries         172           18
    UBI does not attach the device            11           19
    UBI goes read-only during the work        64            3
    a file has wrong data                      2            2

  UBI does not attach the device a bit more often with the patches. They
  replace more LEBs atomically. If the power is cut in this, UBI finds
  two PEBs for the LEB, and it may read the VID header of the new one
  twice. If only the first read works, UBI gives up. (The test does not
  try it again.)
- Some failures are the same with the patches and without them. In
  180000 new runs the commit of the recovery had no space left in two,
  and a file had wrong data or a wrong size in two. In an older run with
  unstable cells a synced file was gone. I do not know the reasons yet.
- Is there one more place? In 8000 more runs on x86_64 every interrupted
  erase left the worst case: headers which the ECC can just correct, and
  as much garbage as possible behind them. The backtraces of UBI's ECC
  errors show who reads it: only UBI itself and try_read_node() (patch
  9). All runs are fine, and so are 1600 runs on arm64.
- Twelve short runs go through all the code that the series changes. The
  power is cut at every write and every erase of them, one after the
  other. Before, 57 of 2685 power cuts end with a UBIFS that does not
  mount, after the patches none of 2620. For patch 2, every cut of one
  mount also came together with every cut of the next one: before, 48 of
  2601 pairs fail, after none of 3131.
- Each patch fixes its own case. Patches 1 to 7 and 9 have a small
  scenario each, which fails before the patch and not after it (for
  patch 3 the last cuts need patch 9, too). For patch 8 see below. Of
  2000 runs of the first line on x86_64, 430 fail without the patches,
  and with one patch more every time 431, 438, 435, 57, 57, 18, 17, 17
  and 0. The small steps up are noise: the same kernel gave 430, 434 and
  440.
- For patch 8, all names in a directory had the same hash. Before, 9 of
  10000 runs had missing or wrong names, with the patch none of them. A
  small model of this function, with all cases of up to four names and
  stable cells, says the same: before, it goes wrong with three names,
  now it never does. One case is left in theory: two such names, and
  both old entries unstable.
- integck of mtd-utils 2.3.0 on nandsim, with the chk_* switches: it
  passes. integck -p, with its own settings and with many more renames
  and syncs, fails now and then, with the patches and without them: at 9
  of 4728 power cuts, before at 7 of 4207. This is a mistake in the
  test: it expects every synced file and directory under its newest
  name, also if the last fsync() does not cover this name. Nothing was
  lost: after all these 8935 power cuts, the names on the flash were
  exactly those after one of the last operations, and all names which an
  fsync() covers were there. With this fixed in the test it did not fail
  in 2011 power cuts, and in 1285 without the patches. I will send this
  fix for mtd-utils, too.
- On Linus' tree of 24 December, for arm64: before, 127 of 1200 runs end
  with a UBIFS that does not mount, after the patches none. Up to
  4282ca8931bb (31 December) fs/ubifs and drivers/mtd are the same.
- KASAN and lockdep found nothing. W=1 builds with gcc for arm64 and
  with clang for x86_64 have no warnings, and neither has sparse.

I have no board with raw NAND, so there was no test on a real chip.

I use Claude Code. It found these problems in the tests on the simulated
NAND, wrote the patches and this text, and ran the tests. I reviewed
them.

[1] H.-W. Tseng, L. Grupp, S. Swanson, "Understanding the Impact of
    Power Loss on Flash Memory", DAC 2011, section 4.2.1
    https://cseweb.ucsd.edu/~swanson/papers/DAC2011PowerCut.pdf
[2] M. M. Hasan, B. Ray, "Data Recovery from "Scrubbed" NAND Flash
    Storage: Need for Analog Sanitization", USENIX Security 2020,
    sections 4.3 and 4.4
    https://www.usenix.org/system/files/sec20-hasan.pdf
[3] https://lore.kernel.org/r/5459E090.1010300@broadcom.com
[4] https://lore.kernel.org/r/HE1PR0602MB2972891C2F90EBC8B4ACA52983500@HE1PR0602MB2972.eurprd06.prod.outlook.com

Chung-Wei Lan (9):
  ubi: don't refuse a small device because of one corrupted PEB
  ubifs: don't un-map LEBs with nodes of the current log
  ubifs: recovery: an orphan may be gone already
  ubifs: don't un-map old log LEBs
  ubifs: don't un-map old orphan LEBs
  ubifs: don't un-map the master node LEBs
  ubifs: recovery: don't un-map a journal LEB
  ubifs: replay: don't miss a dangling branch behind other names
  ubifs: replay: accept ECC errors behind a dangling branch

 drivers/mtd/ubi/attach.c |  2 +-
 fs/ubifs/commit.c        |  5 ++-
 fs/ubifs/io.c            |  9 ++++-
 fs/ubifs/log.c           | 73 +++++++++++++++++-----------------------
 fs/ubifs/master.c        | 16 ++++-----
 fs/ubifs/orphan.c        | 69 +++++++++++++------------------------
 fs/ubifs/recovery.c      | 29 ++++++++++++++--
 fs/ubifs/replay.c        |  4 +--
 fs/ubifs/super.c         |  4 +--
 fs/ubifs/tnc.c           | 54 +++++++++++++++++------------
 fs/ubifs/ubifs.h         |  6 ++--
 11 files changed, 136 insertions(+), 135 deletions(-)


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
