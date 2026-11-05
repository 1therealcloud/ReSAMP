.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CHandObjectC2EiP4CPedb:near
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN15CTaskSimpleAnim15FinishRunAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN16IKChainManager_c13IsArmPointingEiP4CPed:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
extern _ZN4CPed29GetEntityThatThisPedIsHoldingEv:near
extern _ZN6CWorld3AddEP7CEntity:near
extern _ZN7CObject14nNoTempObjectsE:byte
extern _ZN7CObjectnwEj:near
extern __ftol2:near
extern _eh_handler_61af60:near
extern _rand:near
extern g_ikChainMan:byte
extern sub_4d3a60:near
extern sub_4d4330:near
extern unk_858b14:byte
extern unk_858fc8:byte
public _ZN29CTaskSimplePlayHandSignalAnim9StartAnimEP4CPed
public loc_61b04b
public loc_61b04d
public loc_61b064
public loc_61b08d
public loc_61b08f
public loc_61b0a4
public loc_61b0c7
public loc_61b105
public loc_61b107
public loc_61b139
public loc_61b162
public loc_61b164
public loc_61b196
public loc_61b1fc
public loc_61b1fe
public loc_61b22d
public loc_61b256
public loc_61b258
public loc_61b281
public loc_61b290
.text segment byte public use32 'CODE'
_ZN29CTaskSimplePlayHandSignalAnim9StartAnimEP4CPed:
push -1
push offset _eh_handler_61af60
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
push edi
mov esi, ecx
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 0Ch], eax
fild dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858fc8]
call near ptr __ftol2
mov ebx, dword ptr [esp + 020h]
mov edi, 0140h
mov ecx, ebx
sub edi, eax
call near ptr _ZN4CPed29GetEntityThatThisPedIsHoldingEv
test eax, eax
jne near ptr loc_61b196
push ebx
push eax
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c13IsArmPointingEiP4CPed
test al, al
jne near ptr loc_61b196
movsx eax, byte ptr [ebx + 0718h]
imul eax, eax, 01Ch
mov ecx, dword ptr [eax + ebx*1 + 05A0h]
test ecx, ecx
jne near ptr loc_61b196
mov ecx, dword ptr [esi + 014h]
mov edx, dword ptr [ebx + 018h]
push ecx
push edi
push 04Dh
push edx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
push esi
push offset _ZN15CTaskSimpleAnim15FinishRunAnimCBEP21CAnimBlendAssociationPv
mov ecx, eax
mov dword ptr [esi + 8], eax
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
mov eax, dword ptr [esi + 010h]
or edi, 0FFFFFFFFh
cmp eax, edi
je near ptr loc_61b290
mov al, byte ptr [esi + 018h]
test al, al
push 018Ch
je short loc_61b064
call near ptr _ZN7CObjectnwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 018h], 2
je short loc_61b04b
push 1
push ebx
push 018Ch
mov ecx, eax
call near ptr _ZN11CHandObjectC2EiP4CPedb
jmp short loc_61b04d
loc_61b04b:
xor eax, eax
loc_61b04d:
test eax, eax
mov dword ptr [esp + 018h], edi
mov dword ptr [esi + 01Ch], eax
je short loc_61b0c7
push eax
call near ptr _ZN6CWorld3AddEP7CEntity
mov eax, dword ptr [esi + 010h]
push eax
jmp short loc_61b0a4
loc_61b064:
call near ptr _ZN7CObjectnwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 018h], 3
je short loc_61b08d
push 1
push ebx
push 018Ah
mov ecx, eax
call near ptr _ZN11CHandObjectC2EiP4CPedb
jmp short loc_61b08f
loc_61b08d:
xor eax, eax
loc_61b08f:
test eax, eax
mov dword ptr [esp + 018h], edi
mov dword ptr [esi + 01Ch], eax
je short loc_61b0c7
push eax
call near ptr _ZN6CWorld3AddEP7CEntity
mov edx, dword ptr [esi + 010h]
push edx
loc_61b0a4:
push 04Fh
call near ptr sub_4d3a60
mov ecx, dword ptr [esi + 01Ch]
mov eax, dword ptr [eax + 010h]
mov ecx, dword ptr [ecx + 018h]
push 0
push eax
push ecx
call near ptr sub_4d4330
add esp, 018h
inc word ptr ds:[_ZN7CObject14nNoTempObjectsE]
loc_61b0c7:
cmp dword ptr [esi + 010h], edi
je near ptr loc_61b290
mov al, byte ptr [esi + 018h]
test al, al
push 018Ch
je short loc_61b139
call near ptr _ZN7CObjectnwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 018h], 4
je short loc_61b105
push 0
push ebx
push 018Dh
mov ecx, eax
call near ptr _ZN11CHandObjectC2EiP4CPedb
jmp short loc_61b107
loc_61b105:
xor eax, eax
loc_61b107:
test eax, eax
mov dword ptr [esp + 018h], edi
mov dword ptr [esi + 020h], eax
je near ptr loc_61b290
push eax
call near ptr _ZN6CWorld3AddEP7CEntity
mov edx, dword ptr [esi + 010h]
push edx
push 050h
call near ptr sub_4d3a60
mov eax, dword ptr [eax + 010h]
mov ecx, dword ptr [esi + 020h]
mov edx, dword ptr [ecx + 018h]
push 0
push eax
push edx
jmp near ptr loc_61b281
loc_61b139:
call near ptr _ZN7CObjectnwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 018h], 5
je short loc_61b162
push 0
push ebx
push 018Bh
mov ecx, eax
call near ptr _ZN11CHandObjectC2EiP4CPedb
jmp short loc_61b164
loc_61b162:
xor eax, eax
loc_61b164:
test eax, eax
mov dword ptr [esp + 018h], edi
mov dword ptr [esi + 020h], eax
je near ptr loc_61b290
push eax
call near ptr _ZN6CWorld3AddEP7CEntity
mov eax, dword ptr [esi + 010h]
push eax
push 050h
call near ptr sub_4d3a60
mov ecx, dword ptr [eax + 010h]
mov edx, dword ptr [esi + 020h]
mov eax, dword ptr [edx + 018h]
push 0
push ecx
push eax
jmp near ptr loc_61b281
loc_61b196:
mov ecx, dword ptr [esi + 014h]
mov edx, dword ptr [ebx + 018h]
push ecx
push edi
push 04Eh
push edx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
push esi
push offset _ZN15CTaskSimpleAnim15FinishRunAnimCBEP21CAnimBlendAssociationPv
mov ecx, eax
mov dword ptr [esi + 8], eax
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
mov eax, dword ptr [esi + 010h]
or edi, 0FFFFFFFFh
cmp eax, edi
je near ptr loc_61b290
mov al, byte ptr [esi + 018h]
test al, al
push 018Ch
je short loc_61b22d
call near ptr _ZN7CObjectnwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 018h], 0
je short loc_61b1fc
push 1
push ebx
push 018Ch
mov ecx, eax
call near ptr _ZN11CHandObjectC2EiP4CPedb
jmp short loc_61b1fe
loc_61b1fc:
xor eax, eax
loc_61b1fe:
test eax, eax
mov dword ptr [esp + 018h], edi
mov dword ptr [esi + 01Ch], eax
je near ptr loc_61b290
push eax
call near ptr _ZN6CWorld3AddEP7CEntity
mov eax, dword ptr [esi + 010h]
push eax
push 04Fh
call near ptr sub_4d3a60
mov ecx, dword ptr [eax + 010h]
mov edx, dword ptr [esi + 01Ch]
mov eax, dword ptr [edx + 018h]
push 0
push ecx
push eax
jmp short loc_61b281
loc_61b22d:
call near ptr _ZN7CObjectnwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 018h], 1
je short loc_61b256
push 1
push ebx
push 018Ah
mov ecx, eax
call near ptr _ZN11CHandObjectC2EiP4CPedb
jmp short loc_61b258
loc_61b256:
xor eax, eax
loc_61b258:
test eax, eax
mov dword ptr [esp + 018h], edi
mov dword ptr [esi + 01Ch], eax
je short loc_61b290
push eax
call near ptr _ZN6CWorld3AddEP7CEntity
mov ecx, dword ptr [esi + 010h]
push ecx
push 04Fh
call near ptr sub_4d3a60
mov edx, dword ptr [eax + 010h]
mov eax, dword ptr [esi + 01Ch]
mov ecx, dword ptr [eax + 018h]
push 0
push edx
push ecx
loc_61b281:
call near ptr sub_4d4330
add esp, 018h
inc word ptr ds:[_ZN7CObject14nNoTempObjectsE]
loc_61b290:
mov ecx, dword ptr [esp + 010h]
pop edi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
