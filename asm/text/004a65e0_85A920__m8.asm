.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16FxInterpInfo32_c6GetValEPff:near
extern __ftol2:near
public _85A920__m8
public loc_4a65f4
public loc_4a6600
.text segment byte public use32 'CODE'
_85A920__m8:
mov al, byte ptr [ecx + 6]
sub esp, 040h
test al, al
je short loc_4a65f4
mov eax, dword ptr [esp + 048h]
mov dword ptr [esp + 048h], eax
jmp short loc_4a6600
loc_4a65f4:
fld dword ptr [esp + 044h]
fdiv dword ptr [esp + 050h]
fstp dword ptr [esp + 048h]
loc_4a6600:
mov edx, dword ptr [esp + 048h]
push esi
push edx
lea eax, [esp + 8]
push eax
add ecx, 8
call near ptr _ZN16FxInterpInfo32_c6GetValEPff
fld dword ptr [esp + 4]
mov esi, dword ptr [esp + 05Ch]
mov byte ptr [esi + 034h], 1
call near ptr __ftol2
mov byte ptr [esi + 035h], al
pop esi
add esp, 040h
ret 018h
db 090h,090h
.text ends
end
