.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexMoveGoToPointAndStandStill__ctor:near
extern CTask_86F964__constructor:near
extern _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb:near
extern _ZN20CTaskSimpleGoToPointC2EiRK7CVectorfbb:near
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN5CTasknwEj:near
extern _eh_handler_669690:near
extern dummy_65EF30:near
extern unk_86fc78:byte
public sub_669690
public loc_669738
public loc_669784
public loc_6697b4
public loc_6697b6
public loc_6697f7
public loc_66984a
public loc_66985a
public loc_66985c
public loc_669870
.text segment byte public use32 'CODE'
sub_669690:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_669690
push eax
mov dword ptr fs:[0], esp
push ebx
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 018h]
xor eax, eax
cmp ecx, 0387h
push edi
jg near ptr loc_66984a
je near ptr loc_6697f7
cmp ecx, 0CBh
je near ptr loc_669784
cmp ecx, 02C0h
je short loc_669738
cmp ecx, 0384h
jne near ptr loc_66985c
push 030h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 014h], 0
je near ptr loc_66985a
mov ecx, dword ptr ds:[unk_86fc78]
mov edx, dword ptr [esi + 038h]
push 0
push 0
push ecx
mov ecx, dword ptr [esi + 030h]
lea edx, [edx + edx*2]
lea edx, [ecx + edx*4 + 4]
mov ecx, dword ptr [esi + 018h]
push edx
push ecx
mov ecx, eax
call near ptr _ZN20CTaskSimpleGoToPointC2EiRK7CVectorfbb
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 0Ch
ret 8
loc_669738:
push 034h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 014h], 3
je near ptr loc_66985a
mov edx, dword ptr [esp + 020h]
mov ecx, dword ptr [edx + 058Ch]
push 0
push 1
push 0
push 0
push ecx
mov ecx, eax
call near ptr _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 0Ch
ret 8
loc_669784:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 014h], 4
je short loc_6697b4
push 041000000h
push 0
push 0
push 0
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
mov edi, eax
jmp short loc_6697b6
loc_6697b4:
xor edi, edi
loc_6697b6:
mov ecx, dword ptr [esp + 020h]
mov edx, dword ptr [ecx]
push 0
add esi, 0Ch
mov ebx, dword ptr [esi]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ebx
mov ebx, dword ptr [esi + 4]
mov esi, dword ptr [esi + 8]
mov dword ptr [eax + 4], ebx
mov dword ptr [esp + 024h], 0FFFFFFFFh
mov dword ptr [eax + 8], esi
call dword ptr [edx + 038h]
mov eax, edi
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 0Ch
ret 8
loc_6697f7:
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 014h], 2
je short loc_66985a
mov ecx, dword ptr [esi + 020h]
mov edx, dword ptr [esi + 01Ch]
push 0
push 0
push ecx
push edx
mov edx, dword ptr [esi + 038h]
lea ecx, [edx + edx*2]
mov edx, dword ptr [esi + 030h]
lea ecx, [edx + ecx*4 + 4]
mov edx, dword ptr [esi + 018h]
push ecx
push edx
mov ecx, eax
call near ptr CTaskComplexMoveGoToPointAndStandStill__ctor
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 0Ch
ret 8
loc_66984a:
cmp ecx, 039Eh
je short loc_669870
cmp ecx, 0516h
jne short loc_66985c
loc_66985a:
xor eax, eax
loc_66985c:
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 0Ch
ret 8
loc_669870:
push 024h
call near ptr _ZN5CTasknwEj
mov edi, eax
add esp, 4
mov dword ptr [esp + 020h], edi
test edi, edi
mov dword ptr [esp + 014h], 1
je short loc_66985a
mov eax, dword ptr ds:[unk_86fc78]
mov edx, dword ptr [esi + 030h]
push 0
push eax
mov eax, dword ptr [esi + 038h]
lea ecx, [eax + eax*2]
lea eax, [edx + ecx*4 + 4]
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
mov ecx, dword ptr [esi + 018h]
push ecx
call near ptr dummy_65EF30
fstp dword ptr [esp]
mov ecx, edi
call near ptr CTask_86F964__constructor
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0Ch
ret 8
db 090h,090h,090h
.text ends
end
