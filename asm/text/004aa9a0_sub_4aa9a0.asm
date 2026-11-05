.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4aa9a0
public loc_4aa9c8
public loc_4aa9dd
public loc_4aa9f2
public loc_4aaa07
public loc_4aaa1c
public loc_4aaa32
.text segment byte public use32 'CODE'
sub_4aa9a0:
mov eax, dword ptr [esp + 8]
test eax, eax
jne near ptr loc_4aaa32
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr [esp + 0Ch]
fld dword ptr [ecx + 010h]
push esi
mov esi, dword ptr [edx]
fcomp dword ptr [esi]
fnstsw ax
test ah, 5
jp short loc_4aa9c8
mov eax, dword ptr [ecx + 010h]
mov dword ptr [esi], eax
loc_4aa9c8:
mov esi, dword ptr [edx]
fld dword ptr [ecx + 010h]
fcomp dword ptr [esi + 4]
fnstsw ax
test ah, 041h
jne short loc_4aa9dd
mov eax, dword ptr [ecx + 010h]
mov dword ptr [esi + 4], eax
loc_4aa9dd:
mov esi, dword ptr [edx]
fld dword ptr [ecx + 014h]
fcomp dword ptr [esi + 8]
fnstsw ax
test ah, 5
jp short loc_4aa9f2
mov eax, dword ptr [ecx + 014h]
mov dword ptr [esi + 8], eax
loc_4aa9f2:
mov esi, dword ptr [edx]
fld dword ptr [ecx + 014h]
fcomp dword ptr [esi + 0Ch]
fnstsw ax
test ah, 041h
jne short loc_4aaa07
mov eax, dword ptr [ecx + 014h]
mov dword ptr [esi + 0Ch], eax
loc_4aaa07:
mov esi, dword ptr [edx]
fld dword ptr [ecx + 018h]
fcomp dword ptr [esi + 010h]
fnstsw ax
test ah, 5
jp short loc_4aaa1c
mov eax, dword ptr [ecx + 018h]
mov dword ptr [esi + 010h], eax
loc_4aaa1c:
mov edx, dword ptr [edx]
fld dword ptr [ecx + 018h]
fcomp dword ptr [edx + 014h]
pop esi
fnstsw ax
test ah, 041h
jne short loc_4aaa32
mov ecx, dword ptr [ecx + 018h]
mov dword ptr [edx + 014h], ecx
loc_4aaa32:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
