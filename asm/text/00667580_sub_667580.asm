.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_509760:near
public _sub_667580
public loc_6675bd
public loc_6675e6
.text segment byte public use32 'CODE'
_sub_667580:
mov al, byte ptr [esp + 010h]
test al, al
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov esi, ecx
jne short loc_6675bd
lea eax, [esi + 020h]
push edi
push eax
call near ptr sub_509760
add esp, 8
test al, al
jne short loc_6675bd
fld dword ptr [esi + 02Ch]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 044h
jp short loc_6675bd
fld dword ptr [esi + 030h]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 044h
jnp short loc_6675e6
loc_6675bd:
mov edx, dword ptr [edi]
lea ecx, [esi + 020h]
mov dword ptr [ecx], edx
mov eax, dword ptr [edi + 4]
mov dword ptr [ecx + 4], eax
mov edx, dword ptr [edi + 8]
mov eax, dword ptr [esp + 010h]
mov dword ptr [esi + 02Ch], eax
mov al, byte ptr [esi + 034h]
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esp + 014h]
or al, 1
mov dword ptr [esi + 030h], ecx
mov byte ptr [esi + 034h], al
loc_6675e6:
pop edi
pop esi
ret 010h
db 090h,090h,090h,090h,090h
.text ends
end
