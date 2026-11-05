.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_4a8800:near
extern unk_858b1c:byte
public _85A8FC__m8
public loc_4a62c4
public loc_4a62d0
public loc_4a630c
.text segment byte public use32 'CODE'
_85A8FC__m8:
mov al, byte ptr [ecx + 6]
sub esp, 040h
test al, al
je short loc_4a62c4
mov eax, dword ptr [esp + 048h]
mov dword ptr [esp + 048h], eax
jmp short loc_4a62d0
loc_4a62c4:
fld dword ptr [esp + 044h]
fdiv dword ptr [esp + 050h]
fstp dword ptr [esp + 048h]
loc_4a62d0:
mov edx, dword ptr [esp + 048h]
push edx
lea eax, [esp + 4]
push eax
add ecx, 8
call near ptr sub_4a8800
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
mov ecx, dword ptr [esp + 058h]
fstp dword ptr [ecx + 030h]
mov dword ptr [ecx + 02Ch], 1
fld dword ptr [esp + 4]
fcomp dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 041h
jne short loc_4a630c
mov dword ptr [ecx + 02Ch], 2
loc_4a630c:
add esp, 040h
ret 018h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
