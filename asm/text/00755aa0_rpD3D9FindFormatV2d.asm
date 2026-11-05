.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rpD3D9GetMinMaxValuesV2d:near
extern fMinusOne:byte
extern fOne:byte
extern fZero:byte
extern unk_c9bfec:byte
public __rpD3D9FindFormatV2d
public loc_755b28
public loc_755b3a
public loc_755b74
public loc_755b7d
.text segment byte public use32 'CODE'
__rpD3D9FindFormatV2d:
mov edx, dword ptr [esp + 8]
sub esp, 010h
lea eax, [esp + 8]
db 08Dh,04Ch,024h,00h ; lea ecx, [esp]
push eax
mov eax, dword ptr [esp + 018h]
push ecx
push edx
push eax
call near ptr __rpD3D9GetMinMaxValuesV2d
fld dword ptr [esp + 018h]
fcomp dword ptr ds:[fOne]
add esp, 010h
mov ecx, 1
fnstsw ax
test ah, 041h
jp near ptr loc_755b7d
fld dword ptr [esp + 0Ch]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jp near ptr loc_755b7d
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fcomp dword ptr ds:[fZero]
fnstsw ax
and eax, 0100h
jne short loc_755b3a
fld dword ptr [esp + 4]
fcomp dword ptr ds:[fZero]
fnstsw ax
and eax, 0100h
jne short loc_755b3a
mov eax, dword ptr ds:[unk_c9bfec]
test al, 010h
je short loc_755b28
mov ecx, 0Bh
mov eax, ecx
add esp, 010h
ret
loc_755b28:
and al, 080h
neg al
sbb eax, eax
and eax, 0Ah
add eax, 4
mov ecx, eax
add esp, 010h
ret
loc_755b3a:
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fcomp dword ptr ds:[fMinusOne]
fnstsw ax
and eax, 0100h
jne short loc_755b7d
fld dword ptr [esp + 4]
fcomp dword ptr ds:[fMinusOne]
fnstsw ax
and eax, 0100h
jne short loc_755b7d
mov al, byte ptr ds:[unk_c9bfec]
test al, 4
je short loc_755b74
mov ecx, 9
mov eax, ecx
add esp, 010h
ret
loc_755b74:
test al, al
jns short loc_755b7d
mov ecx, 0Eh
loc_755b7d:
mov eax, ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
