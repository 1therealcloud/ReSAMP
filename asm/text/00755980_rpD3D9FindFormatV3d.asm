.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rpD3D9GetMinMaxValuesV3d:near
extern fMinusOne:byte
extern fOne:byte
extern fZero:byte
extern unk_c9bfec:byte
public __rpD3D9FindFormatV3d
public loc_755a30
public loc_755a3f
public loc_755a8c
public loc_755a95
.text segment byte public use32 'CODE'
__rpD3D9FindFormatV3d:
mov edx, dword ptr [esp + 8]
sub esp, 018h
lea eax, [esp + 0Ch]
db 08Dh,04Ch,024h,00h ; lea ecx, [esp]
push eax
mov eax, dword ptr [esp + 020h]
push ecx
push edx
push eax
call near ptr __rpD3D9GetMinMaxValuesV3d
fld dword ptr [esp + 01Ch]
fcomp dword ptr ds:[fOne]
add esp, 010h
mov ecx, 2
fnstsw ax
test ah, 041h
jp near ptr loc_755a95
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jp near ptr loc_755a95
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jp near ptr loc_755a95
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fcomp dword ptr ds:[fZero]
fnstsw ax
and eax, 0100h
jne short loc_755a3f
fld dword ptr [esp + 4]
fcomp dword ptr ds:[fZero]
fnstsw ax
and eax, 0100h
jne short loc_755a3f
fld dword ptr [esp + 8]
fcomp dword ptr ds:[fZero]
fnstsw ax
and eax, 0100h
jne short loc_755a3f
mov al, byte ptr ds:[unk_c9bfec]
test al, al
jns short loc_755a30
mov ecx, 0Eh
mov eax, ecx
add esp, 018h
ret
loc_755a30:
test al, 020h
je short loc_755a95
mov ecx, 0Ch
mov eax, ecx
add esp, 018h
ret
loc_755a3f:
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fcomp dword ptr ds:[fMinusOne]
fnstsw ax
and eax, 0100h
jne short loc_755a95
fld dword ptr [esp + 4]
fcomp dword ptr ds:[fMinusOne]
fnstsw ax
and eax, 0100h
jne short loc_755a95
fld dword ptr [esp + 8]
fcomp dword ptr ds:[fMinusOne]
fnstsw ax
and eax, 0100h
jne short loc_755a95
mov al, byte ptr ds:[unk_c9bfec]
test al, al
jns short loc_755a8c
mov ecx, 0Eh
mov eax, ecx
add esp, 018h
ret
loc_755a8c:
test al, 8
je short loc_755a95
mov ecx, 0Ah
loc_755a95:
mov eax, ecx
add esp, 018h
ret
db 090h,090h,090h,090h,090h
.text ends
end
