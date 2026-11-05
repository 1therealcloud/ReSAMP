.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858a14:byte
extern unk_858ba0:byte
extern unk_965554:byte
public sub_410470
public loc_4104d2
public loc_4104d6
public loc_4104da
.text segment byte public use32 'CODE'
sub_410470:
mov ecx, dword ptr [esp + 8]
fld dword ptr [ecx]
mov edx, dword ptr [esp + 4]
fsub dword ptr ds:[unk_858ba0]
fcomp dword ptr [edx]
fnstsw ax
test ah, 041h
je short loc_4104da
fld dword ptr [ecx + 8]
fsub dword ptr ds:[unk_858a14]
fcomp dword ptr [edx]
fnstsw ax
test ah, 5
jnp short loc_4104da
fld dword ptr [ecx + 0Ch]
fsub dword ptr ds:[unk_858ba0]
fcomp dword ptr [edx + 4]
fnstsw ax
test ah, 041h
je short loc_4104da
fld dword ptr [ecx + 4]
fsub dword ptr ds:[unk_858a14]
fcomp dword ptr [edx + 4]
fnstsw ax
test ah, 5
jnp short loc_4104da
mov eax, dword ptr ds:[unk_965554]
test eax, eax
mov al, byte ptr [ecx + 02Bh]
je short loc_4104d2
test al, al
jne short loc_4104d6
ret
loc_4104d2:
test al, al
jne short loc_4104da
loc_4104d6:
mov byte ptr [ecx + 029h], 1
loc_4104da:
ret
db 090h,090h,090h,090h,090h
.text ends
end
