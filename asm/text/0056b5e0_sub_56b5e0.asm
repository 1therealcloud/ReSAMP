.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld14bIncludeBikersE:byte
extern _ZN6CWorld16bIncludeDeadPedsE:byte
extern _ZN6CWorld17fWeaponSpreadRateE:byte
extern fZero:byte
extern sub_566ee0:near
public sub_56b5e0
public loc_56b662
public loc_56b67c
public loc_56b6a1
public loc_56b6b8
public loc_56b6c7
public loc_56b6f5
public loc_56b720
public loc_56b748
public loc_56b77c
.text segment byte public use32 'CODE'
sub_56b5e0:
sub esp, 0Ch
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr [eax]
mov dl, byte ptr ds:[_ZN6CWorld16bIncludeDeadPedsE]
mov al, byte ptr [esp + 028h]
push ebx
mov ebx, dword ptr [esp + 040h]
test dl, dl
mov edx, dword ptr ds:[_ZN6CWorld17fWeaponSpreadRateE]
push ebp
mov ebp, dword ptr [esp + 020h]
mov dword ptr [esp + 0Ch], ecx
mov cl, byte ptr ds:[_ZN6CWorld14bIncludeBikersE]
setne byte ptr [esp + 0Ah]
test cl, cl
push esi
mov esi, dword ptr [esp + 030h]
setne byte ptr [esp + 0Fh]
test al, al
push edi
mov edi, dword ptr [esp + 02Ch]
mov dword ptr [esp + 018h], edx
mov byte ptr ds:[_ZN6CWorld16bIncludeDeadPedsE], 0
mov byte ptr ds:[_ZN6CWorld14bIncludeBikersE], 0
mov dword ptr ds:[_ZN6CWorld17fWeaponSpreadRateE], 0
je short loc_56b662
mov eax, dword ptr [esp + 054h]
mov edx, dword ptr [esp + 020h]
push eax
push 0
push ebx
push esi
lea ecx, [esp + 024h]
push ecx
push edi
push ebp
push edx
call near ptr sub_566ee0
add esp, 020h
loc_56b662:
fld dword ptr [esp + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_56b67c
mov eax, dword ptr [esp + 018h]
mov dword ptr ds:[_ZN6CWorld17fWeaponSpreadRateE], eax
loc_56b67c:
mov al, byte ptr [esp + 03Ch]
test al, al
je short loc_56b6a1
mov ecx, dword ptr [esp + 054h]
mov eax, dword ptr [esp + 024h]
push ecx
push 0
push ebx
push esi
lea edx, [esp + 024h]
push edx
push edi
push ebp
push eax
call near ptr sub_566ee0
add esp, 020h
loc_56b6a1:
mov al, byte ptr [esp + 040h]
test al, al
je short loc_56b6f5
mov al, byte ptr [esp + 012h]
test al, al
je short loc_56b6b8
mov byte ptr ds:[_ZN6CWorld16bIncludeDeadPedsE], 1
loc_56b6b8:
mov al, byte ptr [esp + 013h]
test al, al
je short loc_56b6c7
mov byte ptr ds:[_ZN6CWorld14bIncludeBikersE], 1
loc_56b6c7:
mov ecx, dword ptr [esp + 054h]
mov eax, dword ptr [esp + 024h]
push ecx
push 0
push ebx
push esi
lea edx, [esp + 024h]
push edx
push edi
add eax, 4
push ebp
push eax
call near ptr sub_566ee0
add esp, 020h
mov byte ptr ds:[_ZN6CWorld16bIncludeDeadPedsE], 0
mov byte ptr ds:[_ZN6CWorld14bIncludeBikersE], 0
loc_56b6f5:
mov al, byte ptr [esp + 044h]
test al, al
je short loc_56b720
mov ecx, dword ptr [esp + 054h]
mov edx, dword ptr [esp + 050h]
push ecx
mov ecx, dword ptr [esp + 028h]
push edx
push ebx
push esi
lea eax, [esp + 024h]
push eax
push edi
add ecx, 8
push ebp
push ecx
call near ptr sub_566ee0
add esp, 020h
loc_56b720:
mov al, byte ptr [esp + 048h]
test al, al
je short loc_56b748
mov edx, dword ptr [esp + 054h]
mov ecx, dword ptr [esp + 020h]
push edx
push 0
push ebx
push esi
lea eax, [esp + 024h]
push eax
push edi
add ecx, 4
push ebp
push ecx
call near ptr sub_566ee0
add esp, 020h
loc_56b748:
mov al, byte ptr [esp + 013h]
fld dword ptr [esp + 014h]
mov dl, byte ptr [esp + 012h]
mov ecx, dword ptr [esp + 030h]
mov byte ptr ds:[_ZN6CWorld14bIncludeBikersE], al
mov byte ptr ds:[_ZN6CWorld16bIncludeDeadPedsE], dl
fcomp dword ptr [ecx]
pop edi
pop esi
pop ebp
fnstsw ax
pop ebx
test ah, 5
jp short loc_56b77c
mov edx, dword ptr [esp + 4]
mov dword ptr [ecx], edx
mov al, 1
add esp, 0Ch
ret
loc_56b77c:
xor al, al
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
