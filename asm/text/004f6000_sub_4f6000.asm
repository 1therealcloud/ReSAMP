.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern fZero:byte
extern unk_858c80:byte
extern unk_858cc4:byte
extern unk_858cec:byte
extern unk_858f34:byte
extern unk_8cbd81:byte
extern unk_8cbd84:byte
extern unk_8cbd8c:byte
public sub_4f6000
public loc_4f601a
public loc_4f6060
public loc_4f6069
public loc_4f6088
public loc_4f60a4
.text segment byte public use32 'CODE'
sub_4f6000:
mov al, byte ptr ds:[unk_8cbd81]
fld dword ptr ds:[fZero]
test al, al
jne short loc_4f601a
fstp st(0)
fld dword ptr ds:[fZero]
ret 010h
loc_4f601a:
mov eax, dword ptr [esp + 8]
sub eax, 2
je short loc_4f6069
dec eax
jne short loc_4f60a4
fld dword ptr [esp + 010h]
fabs
fst dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_858cec]
fnstsw ax
test ah, 041h
jne short loc_4f6060
fstp st(0)
fld dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c80]
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_4f6060
fstp st(0)
fld dword ptr ds:[fOne]
loc_4f6060:
fmul dword ptr ds:[unk_8cbd8c]
ret 010h
loc_4f6069:
fstp st(0)
fld dword ptr [esp + 010h]
fabs
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_4f6088
fstp st(0)
fld dword ptr ds:[fOne]
loc_4f6088:
fmul dword ptr ds:[unk_858f34]
mov al, byte ptr [ecx + 080h]
cmp al, 2
fmul dword ptr ds:[unk_8cbd84]
jne short loc_4f60a4
fmul dword ptr ds:[unk_858cc4]
loc_4f60a4:
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
