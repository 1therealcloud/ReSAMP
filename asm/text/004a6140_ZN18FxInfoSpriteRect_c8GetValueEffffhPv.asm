.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17FxInterpInfo255_c6GetValEPff:near
public _ZN18FxInfoSpriteRect_c8GetValueEffffhPv
public loc_4a6154
public loc_4a6160
.text segment byte public use32 'CODE'
_ZN18FxInfoSpriteRect_c8GetValueEffffhPv:
mov al, byte ptr [ecx + 6]
sub esp, 040h
test al, al
je short loc_4a6154
mov eax, dword ptr [esp + 048h]
mov dword ptr [esp + 048h], eax
jmp short loc_4a6160
loc_4a6154:
fld dword ptr [esp + 044h]
fdiv dword ptr [esp + 050h]
fstp dword ptr [esp + 048h]
loc_4a6160:
mov edx, dword ptr [esp + 048h]
push edx
lea eax, [esp + 4]
push eax
add ecx, 8
call near ptr _ZN17FxInterpInfo255_c6GetValEPff
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
mov eax, dword ptr [esp + 058h]
mov ecx, dword ptr [esp + 4]
fstp dword ptr [eax + 01Ch]
mov edx, dword ptr [esp + 8]
mov dword ptr [eax + 020h], ecx
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [eax + 024h], edx
mov dword ptr [eax + 028h], ecx
add esp, 040h
ret 018h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
