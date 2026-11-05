.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTaskSimpleCarJumpOut:byte
extern _eh_handler_64be40:near
public CTaskSimpleCarJumpOut__ctor
public loc_64bec7
.text segment byte public use32 'CODE'
CTaskSimpleCarJumpOut__ctor:
push -1
push offset _eh_handler_64be40
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 8], esi
call near ptr _ZN11CTaskSimpleC2Ev
mov edx, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 01Ch]
xor eax, eax
cmp ecx, eax
mov dword ptr [esi + 018h], edx
mov edx, dword ptr [esp + 024h]
lea edi, [esi + 010h]
mov dword ptr [esp + 014h], eax
mov dword ptr [esi], offset __vt__CTaskSimpleCarJumpOut
mov byte ptr [esi + 8], al
mov dword ptr [esi + 0Ch], eax
mov dword ptr [edi], ecx
mov dword ptr [esi + 014h], eax
mov byte ptr [esi + 01Ch], al
mov byte ptr [esi + 01Dh], al
mov dword ptr [esi + 020h], edx
je short loc_64bec7
push edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov eax, dword ptr [edi]
fld dword ptr [eax + 04Ch]
add eax, 044h
fld dword ptr [eax + 4]
fld dword ptr [eax]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fstp dword ptr [esi + 014h]
loc_64bec7:
mov ecx, dword ptr [esp + 0Ch]
pop edi
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 0Ch
db 090h,090h,090h,090h
.text ends
end
