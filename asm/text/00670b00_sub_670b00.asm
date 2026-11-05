.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexMoveGoToPointAndStandStill__ctor:near
extern CTaskSimpleRunNamedAnim__ctor:near
extern CTask_8700A8__constructor:near
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN20CTaskSimpleGoToPointC2EiRK7CVectorfbb:near
extern _ZN5CTasknwEj:near
extern _ZTV15CTaskSimpleNone:byte
extern _eh_handler_670b00:near
extern unk_86fca0:byte
extern unk_86fca4:byte
extern unk_86fca8:byte
public sub_670b00
public loc_670ba8
public loc_670c03
public loc_670c44
public loc_670c58
public loc_670c5d
public loc_670c5f
public loc_670c67
public loc_670cbd
public loc_670ccd
public loc_670ccf
public loc_670ce1
public loc_670cfe
.text segment byte public use32 'CODE'
sub_670b00:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_670b00
push eax
mov dword ptr fs:[0], esp
sub esp, 010h
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 024h]
xor eax, eax
cmp ecx, 0387h
jg near ptr loc_670cbd
je near ptr loc_670c44
cmp ecx, 0C8h
je near ptr loc_670c03
cmp ecx, 0191h
je short loc_670ba8
cmp ecx, 0384h
jne near ptr loc_670ccf
push 030h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 1
je near ptr loc_670ccd
movsx edx, word ptr [esi + 012h]
mov ecx, dword ptr [esi + 014h]
push 0
push 0
push ecx
mov ecx, dword ptr [esi + 01Ch]
add edx, 01Bh
lea edx, [edx + edx*2]
lea edx, [ecx + edx*4]
movsx ecx, word ptr [esi + 010h]
push edx
push ecx
mov ecx, eax
call near ptr _ZN20CTaskSimpleGoToPointC2EiRK7CVectorfbb
pop esi
mov ecx, dword ptr [esp + 010h]
mov dword ptr fs:[0], ecx
add esp, 01Ch
ret 4
loc_670ba8:
movsx eax, word ptr [esi + 012h]
lea edx, [eax + eax*4]
mov eax, dword ptr [esi + 01Ch]
push 064h
lea esi, [eax + edx*8 + 4]
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 0
je near ptr loc_670ccd
push 0
push 0
push 0
push 0
push -1
push 040800000h
push 058h
lea ecx, [esi + 018h]
push ecx
push esi
mov ecx, eax
call near ptr CTaskSimpleRunNamedAnim__ctor
pop esi
mov ecx, dword ptr [esp + 010h]
mov dword ptr fs:[0], ecx
add esp, 01Ch
ret 4
loc_670c03:
push 8
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 024h], esi
test esi, esi
mov dword ptr [esp + 01Ch], 4
je near ptr loc_670ccd
mov ecx, esi
call near ptr _ZN11CTaskSimpleC2Ev
mov dword ptr [esi], offset _ZTV15CTaskSimpleNone
mov eax, esi
pop esi
mov ecx, dword ptr [esp + 010h]
mov dword ptr fs:[0], ecx
add esp, 01Ch
ret 4
loc_670c44:
movsx eax, word ptr [esi + 0Ch]
dec eax
mov edx, dword ptr [esi + 018h]
mov dword ptr [esp + 024h], edx
je short loc_670c58
dec eax
je short loc_670c5f
dec eax
jmp short loc_670c5d
loc_670c58:
cmp word ptr [esi + 0Eh], 0
loc_670c5d:
jne short loc_670c67
loc_670c5f:
mov dword ptr [esp + 024h], 0
loc_670c67:
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 01Ch], 2
je short loc_670ccd
mov ecx, dword ptr [esp + 024h]
mov edx, dword ptr [esi + 014h]
push 0
push 0
push ecx
push edx
movsx edx, word ptr [esi + 012h]
add edx, 01Bh
lea ecx, [edx + edx*2]
mov edx, dword ptr [esi + 01Ch]
lea ecx, [edx + ecx*4]
movsx edx, word ptr [esi + 010h]
push ecx
push edx
mov ecx, eax
call near ptr CTaskComplexMoveGoToPointAndStandStill__ctor
pop esi
mov ecx, dword ptr [esp + 010h]
mov dword ptr fs:[0], ecx
add esp, 01Ch
ret 4
loc_670cbd:
cmp ecx, 038Ah
je short loc_670ce1
cmp ecx, 0516h
jne short loc_670ccf
loc_670ccd:
xor eax, eax
loc_670ccf:
pop esi
mov ecx, dword ptr [esp + 010h]
mov dword ptr fs:[0], ecx
add esp, 01Ch
ret 4
loc_670ce1:
mov ecx, dword ptr [esi + 01Ch]
mov eax, dword ptr [ecx]
test eax, eax
je short loc_670ccd
xor edx, edx
mov dx, word ptr [esi + 012h]
push edi
movsx edi, dx
cmp edi, eax
pop edi
jne short loc_670cfe
dec edx
mov word ptr [esi + 012h], dx
loc_670cfe:
movsx eax, word ptr [esi + 012h]
add eax, 01Bh
lea eax, [eax + eax*2]
lea ecx, [ecx + eax*4]
mov edx, dword ptr [ecx]
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
push 060h
mov dword ptr [esp + 0Ch], edx
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 014h], ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 3
je short loc_670ccd
mov edx, dword ptr ds:[unk_86fca8]
mov ecx, dword ptr ds:[unk_86fca4]
push 1
push -1
push 0
push edx
mov edx, dword ptr ds:[unk_86fca0]
push ecx
push edx
movsx edx, word ptr [esi + 010h]
lea ecx, [esp + 020h]
push ecx
push edx
mov ecx, eax
call near ptr CTask_8700A8__constructor
mov ecx, dword ptr [esp + 014h]
pop esi
mov dword ptr fs:[0], ecx
add esp, 01Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
