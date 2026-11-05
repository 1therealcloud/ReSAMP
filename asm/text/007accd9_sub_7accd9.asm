.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8dd0e0:byte
extern unk_8dd0e4:byte
public sub_7accd9
.text segment byte public use32 'CODE'
sub_7accd9:
mov eax, dword ptr [esp + 4]
push ecx
mov ecx, eax
shr ecx, 0Ch
and eax, 0FFFFFFh
and ecx, 0FF8h
or eax, 03F000000h
push eax
fld dword ptr [esp]
fmul dword ptr [ecx + unk_8dd0e0]
mov eax, 0BEFFFFFFh
sub eax, dword ptr [esp + 0Ch]
fadd dword ptr [ecx + unk_8dd0e4]
shr eax, 1
and eax, 0FF800000h
mov dword ptr [esp], eax
fmul dword ptr [esp]
pop ecx
pop ecx
ret 4
.text ends
end
