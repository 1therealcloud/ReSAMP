.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK12CTaskManager16GetTaskSecondaryEi:near
extern _ZNK16CPedIntelligence15GetTaskFightingEv:near
extern unk_c170d4:byte
public sub_621100
public loc_621150
public loc_621159
public loc_62116c
public loc_62116f
public loc_621182
.text segment byte public use32 'CODE'
sub_621100:
push esi
mov esi, ecx
push edi
mov edi, dword ptr [esp + 0Ch]
mov dword ptr [esi + 020h], 041000000h
mov ecx, dword ptr [edi + 047Ch]
call near ptr _ZNK16CPedIntelligence15GetTaskFightingEv
test eax, eax
je short loc_621150
mov eax, dword ptr [edi + 047Ch]
push 0
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
movsx eax, byte ptr [eax + 024h]
add eax, -4
xor ecx, ecx
test eax, eax
setl cl
dec ecx
and eax, ecx
imul eax, eax, 088h
fld dword ptr [eax + unk_c170d4]
fstp dword ptr [esi + 01Ch]
jmp short loc_621159
loc_621150:
mov edx, dword ptr ds:[unk_c170d4]
mov dword ptr [esi + 01Ch], edx
loc_621159:
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je short loc_621182
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_62116c
lea eax, [ecx + 030h]
jmp short loc_62116f
loc_62116c:
add eax, 4
loc_62116f:
mov ecx, dword ptr [eax]
add esi, 010h
mov dword ptr [esi], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esi + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esi + 8], eax
loc_621182:
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
