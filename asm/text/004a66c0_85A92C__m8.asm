.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern sub_4a8800:near
public _85A92C__m8
public loc_4a66d4
public loc_4a66e0
.text segment byte public use32 'CODE'
_85A92C__m8:
mov al, byte ptr [ecx + 6]
sub esp, 040h
test al, al
je short loc_4a66d4
mov eax, dword ptr [esp + 048h]
mov dword ptr [esp + 048h], eax
jmp short loc_4a66e0
loc_4a66d4:
fld dword ptr [esp + 044h]
fdiv dword ptr [esp + 050h]
fstp dword ptr [esp + 048h]
loc_4a66e0:
mov edx, dword ptr [esp + 048h]
push esi
push edx
lea eax, [esp + 8]
push eax
add ecx, 8
call near ptr sub_4a8800
fld dword ptr [esp + 4]
call near ptr __ftol2
fld dword ptr [esp + 0Ch]
mov esi, dword ptr [esp + 05Ch]
mov byte ptr [esi], al
call near ptr __ftol2
fld dword ptr [esp + 014h]
mov byte ptr [esi + 1], al
call near ptr __ftol2
fld dword ptr [esp + 01Ch]
mov byte ptr [esi + 2], al
call near ptr __ftol2
fld dword ptr [esp + 8]
mov byte ptr [esi + 3], al
call near ptr __ftol2
fld dword ptr [esp + 010h]
mov byte ptr [esi + 4], al
call near ptr __ftol2
fld dword ptr [esp + 018h]
mov byte ptr [esi + 5], al
call near ptr __ftol2
mov byte ptr [esi + 6], al
mov dword ptr [esi + 8], 1
pop esi
add esp, 040h
ret 018h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
