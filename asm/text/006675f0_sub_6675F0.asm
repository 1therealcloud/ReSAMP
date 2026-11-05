.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_509760:near
public _sub_6675F0
public loc_667649
public loc_667680
.text segment byte public use32 'CODE'
_sub_6675F0:
mov al, byte ptr [esp + 018h]
test al, al
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov esi, ecx
jne short loc_667649
lea eax, [esi + 010h]
push edi
push eax
call near ptr sub_509760
add esp, 8
test al, al
jne short loc_667649
fld dword ptr [esi + 01Ch]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 044h
jp short loc_667649
fld dword ptr [esi + 020h]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 044h
jp short loc_667649
fld dword ptr [esi + 024h]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 044h
jp short loc_667649
fld dword ptr [esi + 028h]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 044h
jnp short loc_667680
loc_667649:
mov edx, dword ptr [edi]
lea ecx, [esi + 010h]
mov dword ptr [ecx], edx
mov eax, dword ptr [edi + 4]
mov dword ptr [ecx + 4], eax
mov edx, dword ptr [edi + 8]
mov eax, dword ptr [esp + 010h]
mov dword ptr [esi + 01Ch], eax
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [esi + 028h], eax
mov al, byte ptr [esi + 02Ch]
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 018h]
or al, 1
mov dword ptr [esi + 020h], ecx
mov dword ptr [esi + 024h], edx
mov byte ptr [esi + 02Ch], al
loc_667680:
pop edi
pop esi
ret 018h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
