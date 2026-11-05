.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN12CAnimManager22GetAnimationBlockIndexEPKc:near
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZTV23CTaskSimplePlayerOnFoot:byte
extern _eh_handler_685750:near
extern aPlayidles:byte
public _ZN23CTaskSimplePlayerOnFootC2Ev
.text segment byte public use32 'CODE'
_ZN23CTaskSimplePlayerOnFootC2Ev:
push -1
push offset _eh_handler_685750
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 8], esi
call near ptr _ZN11CTaskSimpleC2Ev
xor edi, edi
push offset aPlayidles
mov dword ptr [esp + 018h], edi
mov dword ptr [esi], offset _ZTV23CTaskSimplePlayerOnFoot
call near ptr _ZN12CAnimManager22GetAnimationBlockIndexEPKc
mov ecx, dword ptr [esp + 010h]
mov dword ptr [esi + 8], eax
mov dword ptr [esi + 014h], edi
mov eax, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
add esp, 4
mov dword ptr [esi + 010h], edi
mov dword ptr [esi + 018h], edi
mov dword ptr [esi + 0Ch], eax
pop edi
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
