.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __ftol2:near
extern __vt__CTask_86D820:byte
extern _eh_handler_6202c0:near
extern _rand:near
extern unk_858b14:byte
extern unk_859948:byte
public CTask_Choke_86D820__constructor
public loc_62030f
.text segment byte public use32 'CODE'
CTask_Choke_86D820__constructor:
push -1
push offset _eh_handler_6202c0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
mov esi, ecx
mov dword ptr [esp + 8], esi
call near ptr _ZN11CTaskSimpleC2Ev
mov ecx, dword ptr [esp + 01Ch]
mov bl, byte ptr [esp + 020h]
xor edx, edx
cmp ecx, edx
lea eax, [esi + 8]
mov dword ptr [esp + 014h], edx
mov dword ptr [esi], offset __vt__CTask_86D820
mov dword ptr [eax], ecx
mov dword ptr [esi + 0Ch], edx
mov byte ptr [esi + 018h], bl
mov byte ptr [esi + 019h], dl
je short loc_62030f
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_62030f:
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 020h], eax
fild dword ptr [esp + 020h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_859948]
call near ptr __ftol2
mov ecx, 03E8h
sub ecx, eax
mov dword ptr [esi + 010h], ecx
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [esi + 014h], edx
mov eax, esi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 8
db 090h,090h,090h,090h,090h,090h
.text ends
end
