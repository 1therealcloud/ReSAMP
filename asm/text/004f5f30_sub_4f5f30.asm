.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern fZero:byte
extern unk_858c80:byte
extern unk_858cec:byte
extern unk_858ee8:byte
extern unk_858f34:byte
extern unk_85f0a8:byte
extern unk_8cbd80:byte
extern unk_8cbd84:byte
extern unk_8cbd88:byte
extern unk_8cbd8c:byte
public sub_4f5f30
public loc_4f5f4a
public loc_4f5f95
public loc_4f5f9e
public loc_4f5fbd
public loc_4f5fcc
public loc_4f5ff5
public loc_4f5ffb
.text segment byte public use32 'CODE'
sub_4f5f30:
mov al, byte ptr ds:[unk_8cbd80]
fld dword ptr ds:[fZero]
test al, al
jne short loc_4f5f4a
fstp st(0)
fld dword ptr ds:[fZero]
ret 014h
loc_4f5f4a:
mov eax, dword ptr [esp + 8]
dec eax
je short loc_4f5fcc
dec eax
je short loc_4f5f9e
dec eax
jne near ptr loc_4f5ffb
fld dword ptr [esp + 014h]
fabs
fst dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_858cec]
fnstsw ax
test ah, 041h
jne short loc_4f5f95
fstp st(0)
fld dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858c80]
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_4f5f95
fstp st(0)
fld dword ptr ds:[fOne]
loc_4f5f95:
fmul dword ptr ds:[unk_8cbd8c]
ret 014h
loc_4f5f9e:
fstp st(0)
fld dword ptr [esp + 014h]
fabs
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_4f5fbd
fstp st(0)
fld dword ptr ds:[fOne]
loc_4f5fbd:
fmul dword ptr ds:[unk_858f34]
fmul dword ptr ds:[unk_8cbd84]
ret 014h
loc_4f5fcc:
fld dword ptr [esp + 0Ch]
fcomp dword ptr ds:[unk_858ee8]
fnstsw ax
test ah, 041h
jne short loc_4f5ff5
fstp st(0)
fld dword ptr [esp + 0Ch]
fsub dword ptr ds:[unk_858ee8]
fmul dword ptr ds:[unk_85f0a8]
fmul dword ptr ds:[unk_858f34]
loc_4f5ff5:
fmul dword ptr ds:[unk_8cbd88]
loc_4f5ffb:
ret 014h
db 090h,090h
.text ends
end
