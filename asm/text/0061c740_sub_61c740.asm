.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStats23GetFatAndMuscleModifierE17eStatModAbilities:near
extern _ZNK4CPed8IsPlayerEv:near
extern unk_858b40:byte
extern unk_858ce8:byte
extern unk_c17125:byte
public sub_61c740
public loc_61c78d
public loc_61c7a0
public loc_61c7c5
public loc_61c7db
.text segment byte public use32 'CODE'
sub_61c740:
push ecx
movsx eax, byte ptr [ecx + 024h]
movsx ecx, byte ptr [ecx + 025h]
sub eax, 4
imul eax, eax, 088h
movzx edx, byte ptr [eax + ecx*1 + unk_c17125]
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
push esi
mov esi, dword ptr [esp + 0Ch]
fild dword ptr [esp + 4]
mov ecx, esi
fstp dword ptr [esp + 4]
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_61c7a0
mov eax, dword ptr [esi + 0480h]
test byte ptr [eax + 034h], 2
je short loc_61c78d
fld dword ptr ds:[unk_858b40]
pop esi
pop ecx
ret 4
loc_61c78d:
push 4
call near ptr _ZN6CStats23GetFatAndMuscleModifierE17eStatModAbilities
fmul dword ptr [esp + 8]
add esp, 4
pop esi
pop ecx
ret 4
loc_61c7a0:
movsx ecx, byte ptr [esi + 0718h]
imul ecx, ecx, 01Ch
mov eax, dword ptr [ecx + esi*1 + 05A0h]
cmp eax, 1
jne short loc_61c7c5
fld dword ptr [esp + 4]
pop esi
fmul dword ptr ds:[unk_858ce8]
pop ecx
ret 4
loc_61c7c5:
test eax, eax
jne short loc_61c7db
mov edx, dword ptr [esi + 059Ch]
fld dword ptr [esp + 4]
fmul dword ptr [edx + 028h]
pop esi
pop ecx
ret 4
loc_61c7db:
fld dword ptr [esp + 4]
pop esi
pop ecx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
