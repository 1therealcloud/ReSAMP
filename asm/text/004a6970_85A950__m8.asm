.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern sub_4a8800:near
public _85A950__m8
public loc_4a6984
public loc_4a6990
.text segment byte public use32 'CODE'
_85A950__m8:
mov al, byte ptr [ecx + 6]
sub esp, 040h
test al, al
je short loc_4a6984
mov eax, dword ptr [esp + 048h]
mov dword ptr [esp + 048h], eax
jmp short loc_4a6990
loc_4a6984:
fld dword ptr [esp + 044h]
fdiv dword ptr [esp + 050h]
fstp dword ptr [esp + 048h]
loc_4a6990:
mov edx, dword ptr [esp + 048h]
push edx
lea eax, [esp + 4]
push eax
add ecx, 8
call near ptr sub_4a8800
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
call near ptr __ftol2
mov ecx, dword ptr [esp + 058h]
mov edx, dword ptr [esp + 4]
mov byte ptr [ecx + 07Bh], al
mov eax, dword ptr [esp + 8]
mov dword ptr [ecx + 088h], edx
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [ecx + 08Ch], eax
mov eax, dword ptr [esp + 010h]
mov dword ptr [ecx + 090h], edx
mov edx, dword ptr [esp + 014h]
mov dword ptr [ecx + 094h], eax
mov eax, dword ptr [esp + 018h]
mov dword ptr [ecx + 098h], edx
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [ecx + 09Ch], eax
mov dword ptr [ecx + 0A0h], edx
add esp, 040h
ret 018h
db 090h,090h
.text ends
end
