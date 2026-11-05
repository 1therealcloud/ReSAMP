.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RwBBoxCalculate
public loc_808fa2
public loc_808fb3
public loc_808fc8
public loc_808fdd
public loc_808fec
public loc_808fff
public loc_809012
public loc_809018
.text segment byte public use32 'CODE'
_RwBBoxCalculate:
mov edx, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
push ebx
push esi
lea esi, [edx + 0Ch]
mov eax, ecx
push edi
mov edi, esi
mov ebx, dword ptr [eax]
mov dword ptr [edi], ebx
mov ebx, dword ptr [eax + 4]
mov dword ptr [edi + 4], ebx
mov eax, dword ptr [eax + 8]
mov dword ptr [edi + 8], eax
mov eax, ecx
mov edi, edx
add ecx, 0Ch
mov ebx, dword ptr [eax]
mov dword ptr [edi], ebx
mov ebx, dword ptr [eax + 4]
mov dword ptr [edi + 4], ebx
mov eax, dword ptr [eax + 8]
mov dword ptr [edi + 8], eax
mov eax, dword ptr [esp + 018h]
dec eax
je short loc_809018
mov edi, eax
loc_808fa2:
fld dword ptr [esi]
fcomp dword ptr [ecx]
fnstsw ax
and eax, 04100h
jne short loc_808fb3
mov eax, dword ptr [ecx]
mov dword ptr [esi], eax
loc_808fb3:
fld dword ptr [edx + 010h]
fcomp dword ptr [ecx + 4]
fnstsw ax
and eax, 04100h
jne short loc_808fc8
mov eax, dword ptr [ecx + 4]
mov dword ptr [edx + 010h], eax
loc_808fc8:
fld dword ptr [edx + 014h]
fcomp dword ptr [ecx + 8]
fnstsw ax
and eax, 04100h
jne short loc_808fdd
mov eax, dword ptr [ecx + 8]
mov dword ptr [edx + 014h], eax
loc_808fdd:
fld dword ptr [edx]
fcomp dword ptr [ecx]
fnstsw ax
test ah, 5
jp short loc_808fec
mov eax, dword ptr [ecx]
mov dword ptr [edx], eax
loc_808fec:
fld dword ptr [edx + 4]
fcomp dword ptr [ecx + 4]
fnstsw ax
test ah, 5
jp short loc_808fff
mov eax, dword ptr [ecx + 4]
mov dword ptr [edx + 4], eax
loc_808fff:
fld dword ptr [edx + 8]
fcomp dword ptr [ecx + 8]
fnstsw ax
test ah, 5
jp short loc_809012
mov eax, dword ptr [ecx + 8]
mov dword ptr [edx + 8], eax
loc_809012:
add ecx, 0Ch
dec edi
jne short loc_808fa2
loc_809018:
pop edi
pop esi
mov eax, edx
pop ebx
ret
db 090h,090h
.text ends
end
