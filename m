Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796989812;
	b=ehxfworLqJgEnk4Qp2U6FVUONrzj0P6e9a4N22VNGIIo0yBi0hbSlNwAUXJsMrfsk0Er
	 TSTFUruNRc0vMhGmCQa5qpJMkRc2U6hfOmaezMgzwNGT/a7WNMlg5ZWnErOtydB1Bk/J/
	 mXLkqxFVgKBaPYaGrLQiXIS+8draSoRESBzXh/sO+iIlLJ/Q2wpGUJXYKbjl+yAsuC96M
	 1RPWGJKK0em+LaB2tdUlZXreTSgi8Q/Oz/VQ6zL1A+5VWq0p2XyjLGBSqz+9wfTfLYrjM
	 1v4sJ1twrl6fUI5ZTY7B62LPyc/SUC/ltaQ1RtEGe2BBdVRMWZGQevehiEJsxobe07A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=zgN1QjdFnkS80vyNgzkXCriB4DJJ7WOoXREWbPJRXZw=;
	b=vIcOAEb14En3D+pJxm5z0egEvYpIPMdZjUcAXJnPSAnHyA582opK3cJDo7cdxWd+b53C
	 3lVeaiM0imHfFzZXSJO8qhXGg8E5CK8TXyl6K+M+Gzoec05SgYXG21JLBWF/7r4Xdm44Y
	 ceY0p/jAAtvKtiENB7q04vNTnavHbfgXEbc7TjV7f1hkABOd0wolnVXwuZeLi12N7Y0Qz
	 aIqpHKO28FpKWvq9dPNliJwfnZbXb5dHJo1B38jUrhHSsn2J82UEtu8Cv/9xKDYcT6LWC
	 hkCBGqdzCAk3ej8ueN1/2wbeLgpXly9JVjaJ1vnUUrOyHYYzurLDL2LC3f6KCP0TdQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wwcy4wH9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC847606A31A
	for <autofs@vger.kernel.org>; Fri, 11 Dec 2026 11:50:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC847606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wwcy4wH9
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so1129072a12.2
        for <autofs@vger.kernel.org>; Fri, 11 Dec 2026 03:50:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796989810; cv=none;
        d=google.com; s=arc-20260327;
        b=l6udQraoMJmY5e1lUmcSmyZ0PF0/PYu/QOmyw9yzUvXKoilp8t7w8YJQeePiZJWIWR
         +bUCR4RgXXVO1OpS8OHBXzZnOZJo2c4+df2waQAO/BW5CqfnM1TSnshcK42nBtIzOXAH
         q/veKoVhLYlj8XFQZx9paxSg44sKQuXBLk1ojqoOJEYPKSKYNbNKlVT5pmm+Wyo9B8fz
         Fp1hf4grJ26xPa0zOQOUiDUkrcgikttn7Txvz064zD4wwFr14Fb5u4OfTESKVPl/wJWb
         ooYJevarFPm1qFz4I21kyq88VxJeihFHZ4beOURKroUh29UVNnELuXVG7GswgLCQr8RZ
         nmEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=zgN1QjdFnkS80vyNgzkXCriB4DJJ7WOoXREWbPJRXZw=;
        fh=dx5pYVDpajw2TzvSo0Im1gSBEZluboDUEaA1VcdfIcA=;
        b=Y3Zw1rsKzp1DetelVhk0pmKyXurZ5Zgrjq1VJKKXL47HiZrxjutJ2IDwgSACLgno0+
         07cu1k5wfemS4tQx3YFX4pEu7Mx/wTwAJWf1/6Khb1n6NYW3RKVdGCQSI7pLGl3DtfOs
         k2oQondtWWF5/QvE7J2mdJ9e1C9pa5tAQTcaG+fW+mnZedbBLwFuySRdujmnKJxIN4RB
         7x/pLGJAEEtK00GRtOo+TYOcsdJ9m2fPvWaSVTDvdhIFZFANH1hStOHLOY5DhsyKh7VM
         sDuTqX+hEI0h+/Zhsj6wyL7KoinBS0G/t7VaCVvIGFcL0Cqf5+epq29DgV0SefjEXe6r
         p0Tw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796989810; x=1797594610; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=zgN1QjdFnkS80vyNgzkXCriB4DJJ7WOoXREWbPJRXZw=;
        b=wwcy4wH9Pi/SKptvChcocOy0EAxVJMLTEJvVPylzcXxtw3pU1ugnqf4PlAb7F/U6wM
         EQZlNGRWblr4fPPWdJ/w97/r6D1WAH4X2+SK6z67HX+CF1CoNAdh5kjPaMuAo4bJcJhQ
         lA22IERlmpA8IEp9TEgs9Ud5KybwozhTBtsB8wArtJiMeVygYpTP6d8iupFo5ajnQ/5l
         FFi5DlG24hJSM6cK0RDlM5tiUEk+4EHinP/s77A7x6baUuhCvOgakHjKcYnLrHDpfUTP
         OG1ewwDQyfLBJhcsGR3F/IkrPpKPKRdE7PSkBxIXZBmh0mrD94H1DRHTr4H9LxxPN/Dk
         9wbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989810; x=1797594610;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zgN1QjdFnkS80vyNgzkXCriB4DJJ7WOoXREWbPJRXZw=;
        b=KW6dpBUxzI3Zm6HSupr1093kPKPb1lxH+ihZ22AUjFwd2mTSB7F8ynY2YI+kfomyWP
         cE51NYU9P58a4zgWADiPc8Zkljd8jOAtfLCyD1nEcn4KlOJSWccqgtkCgrkScHjTtZug
         12KLTAgE0cRbuwnQviy3YMmgy6pNZ6lJeBRN8LnyftL0K81ZHIOc2lD21JyRayXR2OIB
         go16orDeynqic+aU6m7oUrc839T5O1NtVhMrMjD/URZLSWpUF5NUM7Aq/G6RVyq2YWT2
         L4UTjS8PIDFb9IFxjJ4hADOcv79p279wkSpaICFUv8TP8cpkt2LYUfBHXRhex0lf8Fbj
         hEFg==
X-Gm-Message-State: AB4q+uHgSXBiOQ3mzNfGQdRsmfwdZA6MaR56YmP8JA3xvOsw0zazwVb5
	+YJEAGaP/OWyEwHRX4FyXA+kd1QNUhkTTfoFq46OOI/ibBqn0VoReamewyj6hvUWd/EdQr0DXox
	yjflY3NkPKBuUo8ZMgH+NtHftDYoJGThr1LbmSnllFw==
X-Gm-Gg: AZFdTZdeE5HExsM+MGCh5HMHE16+pPZRpUTUNAE5w1/WsWHsVAnpu/NPSwuG9d+VfZM
	kTdyo/4Mxjwo0TVfa5DPPVD4Pj6/Z2wHOUHVv0eToH4oRFHoHpI74c8xk432QMOZVqMvyci9xFC
	bKOnAjG3pDB+zUyPHV5996R0bY7tNi4ta5wJaONu9RVMLbjSy1UMerhmaULgMwQxLh/ACwDhZHl
	GiVV1w/TfeBhLlvsx1O0ZSQHWiaRWA4N4KFXvdA98VcdFH3XV7aPVzBWjZVrV41qq9jRwFg2LCz
	NkYf7bF5g3isBPvlJ8ApRuWaF7NRSlTsd13TpFON0t8nfrFHeFkUTdJjQupsP/RRWCsqaKCCCVG
	8ys/EzHPrNlg2gKGsslS9
X-Received: by 2002:a05:6402:1e91:b0:6b7:a357:3761 with SMTP id
 4fb4d7f45d1cf-6c16c6c57cbmr1704983a12.31.1796989810080; Fri, 11 Dec 2026
 03:50:10 -0800 (PST)
X-Mailing-List: autofs@vger.kernel.org
List-Id: <autofs.vger.kernel.org>
List-Post: <mailto:autofs@vger.kernel.org>
List-Help: <mailto:autofs+help@vger.kernel.org>
List-Subscribe: <mailto:autofs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:autofs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:autofs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?67CV7KCV7Zi4KEplb25nLUhvIFBBUksp?= <nemonein@gmail.com>
Date: Fri, 11 Dec 2026 20:49:33 +0900
X-Gm-Features: Aa3M54o12Cc8-BSc2QqvjXHXrpRv6m2LprsKmq2Ebxa7urvgVn0MSjCw-uixkEk
Message-ID: <CAOeQPBHcD5USwg1vOHx4j_XoqeWuCLdt_Rgb07ugAK2LRu+rDQ@mail.gmail.com>
Subject: autofs 5.2.0/5.2.1: NFS mount request blocks for minutes when the
 server is unreachable (5.1.9 fails fast)
To: autofs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Summary
=======
With autofs 5.2.0 (and 5.2.1), accessing an indirect-map entry whose NFS
server is powered off causes automount to spawn mount.nfs. The kernel NFSv4
client setup then blocks in rpc_ping for several minutes, and the requesting
process stays in autofs_wait for that entire time. With 5.1.9 the same access
fails immediately.

This becomes user-visible because plasmashell's Kicker/Places model opens
bookmarked paths during session startup (see KDE bug 441077). A Dolphin
bookmark/place pointing at the autofs path makes the panel freeze until the
mount attempt times out.

Environment
===========
- Arch Linux, kernel 7.3.8-arch1-1
- autofs 5.2.0-4 (AUR; includes the 5.2.1 "fix map type check when reading
  master map" patch) and autofs 5.2.1
- nfs-utils 3.2.1-1
- Plasma 6.8.4 (Kicker / KFilePlacesModel)
- NFS server powered off

Configuration
=============
/etc/autofs/auto.master.d/nfs-set.autofs:
  /nfs/share  /etc/autofs/auto.master.d/auto.nfs-share  --timeout=30 browse

auto.nfs-share:
  backup  -softerr,softreval,retrans=2,timeo=30  nfs-server:/export/backup

Removing "browse" does not change the symptom. The bookmark opens the path
directly, independently of the ghost directory.

Steps to reproduce
==================
1. Configure the indirect map above.
2. Power off the NFS server.
3. Boot the desktop, or access the path (readdir/open) from any process.

Actual behavior
===============
- The access blocks in autofs_wait; mount.nfs is in D state.
- After several minutes the mount attempt times out and the access returns.
- journalctl -u autofs shows only normal start/stop; no mount error is logged:

    Starting Automounts filesystems on demand...
    Started Automounts filesystems on demand.
    Stopping Automounts filesystems on demand...
    autofs.service: Deactivated successfully.
    Stopped Automounts filesystems on demand.

- kill -9 mount.nfs releases the waiter immediately.

Expected behavior
=================
The mount request should fail promptly when the NFS server is unreachable, as
5.1.9 does, instead of spawning mount.nfs and blocking for minutes.

Evidence
========
$ ps -eo pid,ppid,stat,wchan:32,comm | grep -E 'automount|mount.nfs|plasmashell'
  automount    Ssl
  plasmashell  Dsl  autofs_wait
  mount.nfs    D

mount.nfs kernel stack:
  rpc_wait_bit_killable
  __rpc_execute
  rpc_execute
  rpc_run_task
  rpc_call_null_helper
  rpc_ping
  rpc_create_xprt
  rpc_create
  nfs_create_rpc_client
  nfs4_alloc_client
  nfs_get_client
  nfs4_set_client
  nfs4_init_server
  nfs4_create_server
  nfs4_try_get_tree
  vfs_get_tree
  fc_mount
  path_mount
  __x64_sys_mount

plasmashell while blocked:
  wchan = autofs_wait
  (after the mount times out it returns to the normal ppoll event loop)

KDE context
===========
KDE bug 441077 ("Plasmashell panels may freeze, usually with automounted
NFS/SMB mounts") shows plasmashell's Kicker creating FilteredPlacesModel ->
KFilePlacesModel, whose constructor calls KCoreDirLister::openUrl for each
place. A Dolphin bookmark/place pointing at the autofs path is therefore
opened during session startup. With 5.1.9 the open fails fast; with 5.2.x it
blocks for minutes.

Workarounds
===========
- kill -9 mount.nfs releases the blocked request.
- mount_wait = 10 in /etc/autofs/autofs.conf caps the wait, although it also
  skips the userspace probe for single-host maps.
- Downgrade to 5.1.9.
- Remove the bookmark/place pointing at the autofs path.

Questions
=========
- Which 5.2.0 change affects this path? Should prune_host_list() reject the
  host before spawn_mount() when the server is unreachable?
- Is there a recommended option to make the failure fast (vers=3, retry=0,
  or a specific mount_wait value) without disabling the probe?
