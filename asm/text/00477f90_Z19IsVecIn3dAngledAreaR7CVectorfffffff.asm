.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z19IsVecIn2dAngledAreaR7CVectorfffff:near
public _Z19IsVecIn3dAngledAreaR7CVectorfffffff
public loc_477faf
public loc_477ff2
.text segment byte public use32 'CODE'
_Z19IsVecIn3dAngledAreaR7CVectorfffffff:
fld dword ptr [esp + 010h]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jne short loc_477faf
fld dword ptr [esp + 010h]
mov eax, dword ptr [esp + 01Ch]
fstp dword ptr [esp + 01Ch]
mov dword ptr [esp + 010h], eax
loc_477faf:
mov ecx, dword ptr [esp + 4]
fld dword ptr [ecx + 8]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 1
jne short loc_477ff2
fld dword ptr [ecx + 8]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jp short loc_477ff2
mov edx, dword ptr [esp + 020h]
mov eax, dword ptr [esp + 018h]
push edx
mov edx, dword ptr [esp + 018h]
push eax
mov eax, dword ptr [esp + 014h]
push edx
mov edx, dword ptr [esp + 014h]
push eax
push edx
push ecx
call near ptr _Z19IsVecIn2dAngledAreaR7CVectorfffff
add esp, 018h
ret
loc_477ff2:
xor al, al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
