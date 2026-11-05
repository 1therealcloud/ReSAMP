.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern unk_85aae8:byte
extern unk_85aaec:byte
public sub_4b3120
public loc_4b3138
public loc_4b31d8
public loc_4b31fa
public loc_4b31fc
.text segment byte public use32 'CODE'
sub_4b3120:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax + 01Ch]
sub esp, 028h
test ecx, 0400000h
je short loc_4b3138
mov al, 1
add esp, 028h
ret
loc_4b3138:
movsx eax, word ptr [eax + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [ecx + 014h]
mov edx, eax
mov ecx, dword ptr [edx]
mov dword ptr [esp + 010h], ecx
mov ecx, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
add eax, 0Ch
mov dword ptr [esp + 014h], ecx
mov ecx, dword ptr [eax]
mov dword ptr [esp + 4], ecx
mov dword ptr [esp + 018h], edx
fld dword ptr [esp + 4]
mov edx, dword ptr [eax + 4]
fsub dword ptr [esp + 010h]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 8], edx
mov dword ptr [esp + 0Ch], eax
fstp dword ptr [esp + 01Ch]
xor cl, cl
fld dword ptr [esp + 8]
fsub dword ptr [esp + 014h]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 0Ch]
fsub dword ptr [esp + 018h]
fld dword ptr [esp + 01Ch]
fabs
fstp dword ptr [esp + 02Ch]
fld dword ptr [esp + 020h]
fabs
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
fcomp dword ptr ds:[unk_85aaec]
fnstsw ax
test ah, 5
jp short loc_4b31d8
fld dword ptr [esp + 02Ch]
fcomp dword ptr ds:[unk_85aae8]
fnstsw ax
test ah, 5
jnp short loc_4b31fa
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fcomp dword ptr ds:[unk_85aae8]
fnstsw ax
test ah, 5
jnp short loc_4b31fa
loc_4b31d8:
fld dword ptr [esp + 02Ch]
fcomp dword ptr ds:[unk_85aae8]
fnstsw ax
test ah, 5
jp short loc_4b31fc
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fcomp dword ptr ds:[unk_85aae8]
fnstsw ax
test ah, 5
jp short loc_4b31fc
loc_4b31fa:
mov cl, 1
loc_4b31fc:
mov al, cl
add esp, 028h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
