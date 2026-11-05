.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
extern __ftol2:near
extern _rand:near
extern sub_676190:near
extern unk_858628:byte
extern unk_858b14:byte
public sub_677880
public loc_677897
public loc_6778c6
public loc_6778d2
public loc_6778e6
.text segment byte public use32 'CODE'
sub_677880:
push ecx
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
je short loc_677897
push 0
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_
loc_677897:
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858628]
call near ptr __ftol2
cmp eax, 03Ch
jle short loc_6778c6
mov eax, 014Fh
jmp short loc_6778e6
loc_6778c6:
cmp eax, 023h
jle short loc_6778d2
mov eax, 014Eh
jmp short loc_6778e6
loc_6778d2:
xor ecx, ecx
cmp eax, 0Ah
setle cl
dec ecx
and ecx, 3
add ecx, 014Dh
mov eax, ecx
loc_6778e6:
mov edx, dword ptr [esp + 0Ch]
push 040800000h
push eax
mov eax, dword ptr [edx + 018h]
push 055h
push eax
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
push esi
push offset sub_676190
mov ecx, eax
mov dword ptr [esi + 014h], eax
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
pop esi
pop ecx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
