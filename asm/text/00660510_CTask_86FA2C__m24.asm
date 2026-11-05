.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN5CTasknwEj:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern __ftol2:near
extern _eh_handler_660510:near
extern _rand:near
extern unk_858b14:byte
extern unk_859948:byte
public CTask_86FA2C__m24
public loc_6605a1
.text segment byte public use32 'CODE'
CTask_86FA2C__m24:
push -1
push offset _eh_handler_660510
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
mov eax, dword ptr [ecx + 014h]
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
push esi
mov dword ptr [ecx + 018h], edx
mov dword ptr [ecx + 01Ch], eax
mov byte ptr [ecx + 020h], 1
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_859948]
call near ptr __ftol2
mov esi, 01F4h
push 020h
sub esi, eax
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_6605a1
push 041000000h
push 0
push 0
push esi
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_6605a1:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
