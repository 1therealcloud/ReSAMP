.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rpD3D9GetMinMaxValuesV3d
public loc_75586e
public loc_755881
public loc_755890
public loc_7558a7
public loc_7558ba
public loc_7558d1
public loc_7558e4
public loc_7558eb
.text segment byte public use32 'CODE'
__rpD3D9GetMinMaxValuesV3d:
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr [esp + 0Ch]
push esi
mov esi, dword ptr [esp + 014h]
mov eax, dword ptr [ecx]
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + 4]
mov dword ptr [edx + 4], eax
mov eax, dword ptr [ecx + 8]
mov dword ptr [edx + 8], eax
mov eax, dword ptr [ecx]
mov dword ptr [esi], eax
mov eax, dword ptr [ecx + 4]
mov dword ptr [esi + 4], eax
mov eax, dword ptr [ecx + 8]
mov dword ptr [esi + 8], eax
mov eax, dword ptr [esp + 0Ch]
cmp eax, 1
jle near ptr loc_7558eb
push edi
lea edi, [eax - 1]
loc_75586e:
fld dword ptr [edx]
fcomp dword ptr [ecx]
fnstsw ax
and eax, 04100h
jne short loc_755881
mov eax, dword ptr [ecx]
mov dword ptr [edx], eax
jmp short loc_755890
loc_755881:
fld dword ptr [esi]
fcomp dword ptr [ecx]
fnstsw ax
test ah, 5
jp short loc_755890
mov eax, dword ptr [ecx]
mov dword ptr [esi], eax
loc_755890:
fld dword ptr [edx + 4]
fcomp dword ptr [ecx + 4]
fnstsw ax
and eax, 04100h
jne short loc_7558a7
mov eax, dword ptr [ecx + 4]
mov dword ptr [edx + 4], eax
jmp short loc_7558ba
loc_7558a7:
fld dword ptr [esi + 4]
fcomp dword ptr [ecx + 4]
fnstsw ax
test ah, 5
jp short loc_7558ba
mov eax, dword ptr [ecx + 4]
mov dword ptr [esi + 4], eax
loc_7558ba:
fld dword ptr [edx + 8]
fcomp dword ptr [ecx + 8]
fnstsw ax
and eax, 04100h
jne short loc_7558d1
mov eax, dword ptr [ecx + 8]
mov dword ptr [edx + 8], eax
jmp short loc_7558e4
loc_7558d1:
fld dword ptr [esi + 8]
fcomp dword ptr [ecx + 8]
fnstsw ax
test ah, 5
jp short loc_7558e4
mov eax, dword ptr [ecx + 8]
mov dword ptr [esi + 8], eax
loc_7558e4:
add ecx, 0Ch
dec edi
jne short loc_75586e
pop edi
loc_7558eb:
pop esi
ret
db 090h,090h,090h
.text ends
end
