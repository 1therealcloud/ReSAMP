.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb:near
extern _ZN5CTasknwEj:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _eh_handler_664ba0:near
extern dummy_6D3B30:near
extern random:near
extern sub_5e0360:near
extern sub_6641a0:near
extern sub_6d3ae0:near
extern unk_858b90:byte
extern unk_859000:byte
public CTask_86F9D4__m24
public loc_664bd6
public loc_664beb
public loc_664d0c
public loc_664d27
.text segment byte public use32 'CODE'
CTask_86F9D4__m24:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_664ba0
push eax
mov dword ptr fs:[0], esp
sub esp, 018h
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 010h]
test ecx, ecx
jne short loc_664bd6
xor eax, eax
pop esi
mov ecx, dword ptr [esp + 018h]
mov dword ptr fs:[0], ecx
add esp, 024h
ret 4
loc_664bd6:
mov ecx, dword ptr [ecx + 0460h]
test ecx, ecx
lea eax, [esi + 034h]
mov dword ptr [eax], ecx
je short loc_664beb
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_664beb:
mov ecx, dword ptr [esi + 010h]
movsx eax, word ptr [ecx + 022h]
mov eax, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [eax + 014h]
mov edx, eax
push edi
mov edi, dword ptr [edx]
mov dword ptr [esp + 014h], edi
mov edi, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
add eax, 0Ch
mov dword ptr [esp + 01Ch], edx
mov edx, dword ptr [eax]
mov dword ptr [esp + 8], edx
mov edx, dword ptr [eax + 4]
fld dword ptr [esp + 8]
mov eax, dword ptr [eax + 8]
fsub dword ptr [esp + 014h]
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 018h], edi
mov dword ptr [esp + 0Ch], edx
fcomp dword ptr ds:[unk_858b90]
fnstsw ax
test ah, 041h
je near ptr loc_664d27
fld dword ptr [esp + 0Ch]
fsub dword ptr [esp + 018h]
fcomp dword ptr ds:[unk_859000]
fnstsw ax
test ah, 041h
je near ptr loc_664d27
call near ptr sub_6d3ae0
cmp eax, -1
mov dword ptr [esi + 014h], eax
je near ptr loc_664d27
mov ecx, dword ptr [esi + 010h]
push ebp
push 1
push eax
call near ptr dummy_6D3B30
mov ecx, esi
call near ptr sub_6641a0
mov edi, dword ptr [esp + 034h]
push 1
mov ecx, edi
mov byte ptr [esi + 031h], 0
call near ptr sub_5e0360
mov ebp, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
push 03D090h
push 0249F0h
call near ptr random
mov dword ptr [esi + 038h], ebp
mov dword ptr [esi + 03Ch], eax
mov byte ptr [esi + 040h], 1
mov eax, dword ptr [edi + 046Ch]
add esp, 8
test ah, 1
pop ebp
je short loc_664d0c
mov eax, dword ptr [edi + 058Ch]
test eax, eax
je short loc_664d0c
push 034h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 030h], eax
test eax, eax
mov dword ptr [esp + 028h], 0
je short loc_664d27
mov ecx, dword ptr [edi + 058Ch]
push 0
push 1
push 0
push 0
push ecx
mov ecx, eax
call near ptr _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb
pop edi
pop esi
mov ecx, dword ptr [esp + 018h]
mov dword ptr fs:[0], ecx
add esp, 024h
ret 4
loc_664d0c:
mov edx, dword ptr [esi]
push edi
mov ecx, esi
call dword ptr [edx + 020h]
pop edi
pop esi
mov ecx, dword ptr [esp + 018h]
mov dword ptr fs:[0], ecx
add esp, 024h
ret 4
loc_664d27:
mov ecx, dword ptr [esp + 020h]
pop edi
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 024h
ret 4
db 090h,090h,090h,090h
.text ends
end
