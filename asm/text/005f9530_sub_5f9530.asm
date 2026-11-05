.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN11CTaskSimpleD2Ev:near
extern _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb:near
extern _ZN20CTaskComplexLeaveCarD2Ev:near
extern _ZNK16CPedIntelligence14FindTaskByTypeEi:near
extern _ZTV15CTaskSimpleNone:byte
extern __ftol2:near
extern _eh_handler_5f9530:near
extern _rand:near
extern sub_5f7540:near
extern unk_858b14:byte
extern unk_85ab78:byte
public sub_5f9530
public loc_5f9562
public loc_5f95ea
public loc_5f9605
public loc_5f9628
public loc_5f96ba
public loc_5f96ca
.text segment byte public use32 'CODE'
sub_5f9530:
push -1
push offset _eh_handler_5f9530
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 080h
mov eax, dword ptr [esp + 094h]
push ebx
push ebp
push esi
push edi
lea edi, [eax + 030h]
xor ebx, ebx
add eax, 0Ch
mov dword ptr [esp + 010h], eax
loc_5f9562:
mov esi, dword ptr [eax]
test esi, esi
je near ptr loc_5f96ca
mov eax, dword ptr [esi + 046Ch]
test ah, 1
je short loc_5f95ea
mov eax, dword ptr [esi + 058Ch]
test eax, eax
je short loc_5f95ea
push 0
push 1
push ebx
push 0
push eax
lea ecx, [esp + 03Ch]
call near ptr _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb
lea ecx, [esp + 018h]
mov dword ptr [esp + 098h], 0
call near ptr _ZN11CTaskSimpleC2Ev
mov ebp, offset _ZTV15CTaskSimpleNone
mov dword ptr [esp + 018h], ebp
push 0
push -1
lea eax, [edi + 0Ch]
push eax
lea ecx, [esp + 034h]
push ecx
push esi
mov ecx, edi
mov byte ptr [esp + 0ACh], 1
call near ptr sub_5f7540
lea ecx, [esp + 018h]
mov byte ptr [esp + 098h], 0
mov dword ptr [esp + 018h], ebp
call near ptr _ZN11CTaskSimpleD2Ev
lea ecx, [esp + 028h]
jmp near ptr loc_5f96ba
loc_5f95ea:
mov ecx, dword ptr [esi + 047Ch]
push 02CEh
call near ptr _ZNK16CPedIntelligence14FindTaskByTypeEi
test eax, eax
je short loc_5f9605
mov ebp, dword ptr [eax + 0Ch]
test ebp, ebp
jne short loc_5f9628
loc_5f9605:
mov ecx, dword ptr [esi + 047Ch]
push 02BCh
call near ptr _ZNK16CPedIntelligence14FindTaskByTypeEi
test eax, eax
je near ptr loc_5f96ca
mov ebp, dword ptr [eax + 0Ch]
test ebp, ebp
je near ptr loc_5f96ca
loc_5f9628:
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_85ab78]
call near ptr __ftol2
mov edx, eax
push 0
mov eax, ebx
sub eax, edx
push 0
add eax, 0FAh
push eax
push 0
push ebp
lea ecx, [esp + 070h]
call near ptr _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb
lea ecx, [esp + 020h]
mov dword ptr [esp + 098h], 2
call near ptr _ZN11CTaskSimpleC2Ev
mov ebp, offset _ZTV15CTaskSimpleNone
mov dword ptr [esp + 020h], ebp
push 0
push -1
lea eax, [edi + 0Ch]
push eax
lea ecx, [esp + 068h]
push ecx
push esi
mov ecx, edi
mov byte ptr [esp + 0ACh], 3
call near ptr sub_5f7540
lea ecx, [esp + 020h]
mov byte ptr [esp + 098h], 2
mov dword ptr [esp + 020h], ebp
call near ptr _ZN11CTaskSimpleD2Ev
lea ecx, [esp + 05Ch]
loc_5f96ba:
mov dword ptr [esp + 098h], 0FFFFFFFFh
call near ptr _ZN20CTaskComplexLeaveCarD2Ev
loc_5f96ca:
mov eax, dword ptr [esp + 010h]
add eax, 4
add ebx, 01F4h
cmp ebx, 0DACh
mov dword ptr [esp + 010h], eax
jl near ptr loc_5f9562
mov ecx, dword ptr [esp + 090h]
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
mov dword ptr fs:[0], ecx
add esp, 08Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
