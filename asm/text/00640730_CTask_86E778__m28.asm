.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CPedGroups12GetPedsGroupEPK4CPed:near
extern _ZN4CPed3SayEtjfhhh:near
extern _ZNK12CTaskManager20FindActiveTaskByTypeEi:near
extern _ZNK19CPedGroupMembership9GetLeaderEv:near
extern _ZNK4CPed8IsPlayerEv:near
extern sub_46fe60:near
extern sub_5f3b70:near
extern unk_858ce8:byte
extern unk_859038:byte
extern unk_86fc88:byte
public CTask_86E778__m28
public loc_64077e
public loc_6407d6
public loc_6407e1
public loc_640872
public loc_6408a1
public loc_6408a4
public loc_6408b8
.text segment byte public use32 'CODE'
CTask_86E778__m28:
sub esp, 0Ch
push esi
mov esi, ecx
mov al, byte ptr [esi + 020h]
test al, al
push edi
mov edi, dword ptr [esp + 018h]
jne near ptr loc_6407e1
mov ecx, dword ptr [esi + 010h]
test ecx, ecx
je short loc_64077e
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_64077e
mov eax, dword ptr [edi + 047Ch]
push 0327h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
je short loc_6407e1
push 0
push 0
push 0
push 03F800000h
push 0
push 023h
jmp short loc_6407d6
loc_64077e:
mov al, byte ptr [esi + 020h]
test al, al
jne short loc_6407e1
mov eax, dword ptr [esi + 010h]
test eax, eax
jne short loc_6407e1
push edi
call near ptr _ZN10CPedGroups12GetPedsGroupEPK4CPed
add esp, 4
test eax, eax
je short loc_6407e1
lea ecx, [eax + 8]
call near ptr _ZNK19CPedGroupMembership9GetLeaderEv
test eax, eax
je short loc_6407e1
mov ecx, eax
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_6407e1
mov eax, dword ptr [edi + 047Ch]
push 0327h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
je short loc_6407e1
push 0
push 0
push 0
push 03F800000h
push 0
push 028h
loc_6407d6:
mov ecx, edi
mov byte ptr [esi + 020h], 1
call near ptr _ZN4CPed3SayEtjfhhh
loc_6407e1:
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je near ptr loc_6408b8
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 0387h
jne near ptr loc_6408b8
mov edx, dword ptr [esi + 0Ch]
lea ecx, [esp + 8]
push ecx
push edx
push edi
call near ptr sub_5f3b70
fld dword ptr [esp + 014h]
mov ecx, dword ptr [esi + 8]
fsub dword ptr [ecx + 010h]
add esp, 0Ch
fld dword ptr [esp + 0Ch]
test al, al
fsub dword ptr [ecx + 014h]
fld dword ptr [esp + 010h]
fsub dword ptr [ecx + 018h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_859038]
fstp st(0)
fstp st(0)
fstp st(0)
fnstsw ax
je short loc_640872
test ah, 041h
jne short loc_6408b8
mov eax, dword ptr ds:[unk_86fc88]
push 0
push eax
push 03FC00000h
lea edx, [esp + 014h]
push edx
call near ptr sub_46fe60
mov eax, dword ptr [esi + 8]
pop edi
pop esi
add esp, 0Ch
ret 4
loc_640872:
test ah, 041h
jne short loc_6408b8
mov eax, dword ptr [esi + 0Ch]
movsx edx, word ptr [eax + 022h]
mov edx, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [edx + 014h]
fld dword ptr [edx + 024h]
mov edx, dword ptr [eax + 014h]
test edx, edx
fadd dword ptr ds:[unk_858ce8]
fstp dword ptr [esp + 018h]
je short loc_6408a1
lea eax, [edx + 030h]
jmp short loc_6408a4
loc_6408a1:
add eax, 4
loc_6408a4:
mov edx, dword ptr ds:[unk_86fc88]
push 0
push edx
mov edx, dword ptr [esp + 020h]
push edx
push eax
call near ptr sub_46fe60
loc_6408b8:
mov eax, dword ptr [esi + 8]
pop edi
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
