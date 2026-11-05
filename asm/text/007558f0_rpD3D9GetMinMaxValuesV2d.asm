.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rpD3D9GetMinMaxValuesV2d
public loc_75591e
public loc_755931
public loc_755940
public loc_755957
public loc_75596a
public loc_755971
.text segment byte public use32 'CODE'
__rpD3D9GetMinMaxValuesV2d:
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr [esp + 0Ch]
push esi
mov esi, dword ptr [esp + 014h]
mov eax, dword ptr [ecx]
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + 4]
mov dword ptr [edx + 4], eax
mov eax, dword ptr [ecx]
mov dword ptr [esi], eax
mov eax, dword ptr [ecx + 4]
mov dword ptr [esi + 4], eax
mov eax, dword ptr [esp + 0Ch]
cmp eax, 1
jle short loc_755971
push edi
lea edi, [eax - 1]
loc_75591e:
fld dword ptr [edx]
fcomp dword ptr [ecx]
fnstsw ax
and eax, 04100h
jne short loc_755931
mov eax, dword ptr [ecx]
mov dword ptr [edx], eax
jmp short loc_755940
loc_755931:
fld dword ptr [esi]
fcomp dword ptr [ecx]
fnstsw ax
test ah, 5
jp short loc_755940
mov eax, dword ptr [ecx]
mov dword ptr [esi], eax
loc_755940:
fld dword ptr [edx + 4]
fcomp dword ptr [ecx + 4]
fnstsw ax
and eax, 04100h
jne short loc_755957
mov eax, dword ptr [ecx + 4]
mov dword ptr [edx + 4], eax
jmp short loc_75596a
loc_755957:
fld dword ptr [esi + 4]
fcomp dword ptr [ecx + 4]
fnstsw ax
test ah, 5
jp short loc_75596a
mov eax, dword ptr [ecx + 4]
mov dword ptr [esi + 4], eax
loc_75596a:
add ecx, 8
dec edi
jne short loc_75591e
pop edi
loc_755971:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
