.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern __ftol2:near
extern _rand:near
extern sub_676190:near
extern unk_858628:byte
extern unk_858b14:byte
extern unk_859a90:byte
extern unk_86e630:byte
public sub_677780
public loc_677799
public loc_6777f0
public loc_67780e
public loc_677825
public loc_67783b
.text segment byte public use32 'CODE'
sub_677780:
push ecx
push ebx
push esi
push edi
mov edi, ecx
mov ecx, dword ptr [edi + 014h]
test ecx, ecx
je short loc_677799
push 0
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_
loc_677799:
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 0Ch], eax
fild dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858628]
call near ptr __ftol2
cmp eax, 028h
jle short loc_6777f0
mov ebx, 014Bh
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 0Ch], eax
fild dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_86e630]
call near ptr __ftol2
mov esi, 01B58h
jmp short loc_67783b
loc_6777f0:
cmp eax, 0Ah
jle short loc_67780e
mov ebx, 014Ah
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 0Ch], eax
fild dword ptr [esp + 0Ch]
jmp short loc_677825
loc_67780e:
mov ebx, 014Ch
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 0Ch], eax
fild dword ptr [esp + 0Ch]
loc_677825:
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_859a90]
call near ptr __ftol2
mov esi, 07D0h
loc_67783b:
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [ecx + 018h]
sub esi, eax
mov eax, dword ptr [esp + 018h]
push eax
push ebx
push 055h
push edx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
push edi
push offset sub_676190
mov ecx, eax
mov dword ptr [edi + 014h], eax
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [edi + 02Ch], esi
mov dword ptr [edi + 028h], eax
mov byte ptr [edi + 030h], 1
pop edi
pop esi
pop ebx
pop ecx
ret 8
db 090h,090h,090h,090h,090h
.text ends
end
