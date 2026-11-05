.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16FxInterpInfo32_c6GetValEPff:near
extern unk_a9aeac:byte
extern unk_a9aeb0:byte
public _85A890__m8
public loc_4a5ab4
public loc_4a5ac0
.text segment byte public use32 'CODE'
_85A890__m8:
mov al, byte ptr [ecx + 6]
sub esp, 040h
test al, al
je short loc_4a5ab4
mov eax, dword ptr [esp + 048h]
mov dword ptr [esp + 048h], eax
jmp short loc_4a5ac0
loc_4a5ab4:
fld dword ptr [esp + 044h]
fdiv dword ptr [esp + 050h]
fstp dword ptr [esp + 048h]
loc_4a5ac0:
mov edx, dword ptr [esp + 048h]
push edx
lea eax, [esp + 4]
push eax
add ecx, 8
call near ptr _ZN16FxInterpInfo32_c6GetValEPff
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
mov ecx, dword ptr ds:[unk_a9aeb0]
fmul dword ptr [ecx]
mov edx, dword ptr ds:[unk_a9aeac]
mov eax, dword ptr [esp + 058h]
fmul dword ptr [esp + 04Ch]
fld st(0)
fmul dword ptr [edx]
fadd dword ptr [eax + 0Ch]
fstp dword ptr [eax + 0Ch]
mov ecx, dword ptr ds:[unk_a9aeac]
fld st(0)
fmul dword ptr [ecx + 4]
fadd dword ptr [eax + 010h]
fstp dword ptr [eax + 010h]
mov edx, dword ptr ds:[unk_a9aeac]
fmul dword ptr [edx + 8]
fadd dword ptr [eax + 014h]
fstp dword ptr [eax + 014h]
add esp, 040h
ret 018h
db 090h,090h,090h,090h
.text ends
end
