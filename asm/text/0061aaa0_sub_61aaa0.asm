.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CTaskSimpleAnim15FinishRunAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_:near
extern sub_4ceb60:near
extern sub_4cfc50:near
public sub_61aaa0
public loc_61aae9
.text segment byte public use32 'CODE'
sub_61aaa0:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
push 0
mov ecx, edi
call near ptr sub_4ceb60
mov esi, dword ptr [esp + 010h]
push 0
lea ecx, [esi + 050h]
push ecx
mov ecx, eax
call near ptr sub_4cfc50
or byte ptr [esi + 0Ch], 040h
or byte ptr [edi + 02Fh], 020h
mov ax, word ptr [edi + 02Eh]
shr al, 3
test al, 1
jne short loc_61aae9
cmp dword ptr [edi + 030h], 2
je short loc_61aae9
push esi
push offset _ZN15CTaskSimpleAnim15FinishRunAnimCBEP21CAnimBlendAssociationPv
mov ecx, edi
call near ptr _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_
pop edi
pop esi
ret
loc_61aae9:
mov al, byte ptr [esi + 0Ch]
or al, 1
pop edi
mov byte ptr [esi + 0Ch], al
mov dword ptr [esi + 8], 0
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
