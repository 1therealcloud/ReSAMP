.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPed3SayEtjfhhh:near
extern _ZNK19CPedGroupMembership27CountMembersExcludingLeaderEv:near
extern sub_5fb190:near
extern unk_c09928:byte
public sub_60a0a0
public loc_60a0dc
public loc_60a0e1
public loc_60a0e6
.text segment byte public use32 'CODE'
sub_60a0a0:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0480h]
mov ecx, dword ptr [eax + 038h]
imul ecx, ecx, 02D4h
add ecx, offset unk_c09928
call near ptr _ZNK19CPedGroupMembership27CountMembersExcludingLeaderEv
test eax, eax
jle short loc_60a0e6
cmp eax, 1
push 0
push 0
push 0
push 03F800000h
mov ecx, esi
push 0
jg short loc_60a0dc
push 096h
jmp short loc_60a0e1
loc_60a0dc:
push 095h
loc_60a0e1:
call near ptr _ZN4CPed3SayEtjfhhh
loc_60a0e6:
mov eax, dword ptr [esi + 0480h]
mov ecx, dword ptr [eax + 038h]
imul ecx, ecx, 02D4h
push 1
add ecx, offset unk_c09928
call near ptr sub_5fb190
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
