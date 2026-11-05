.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskSimplePause@@QAE@H@Z:near
extern _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfiPKcb:near
extern _ZN5CTasknwEj:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _eh_handler_634a60:near
extern aPhonechat:byte
extern aPhoneout:byte
public CTaskComplexUseMobilePhone__m20
public loc_634ae0
public loc_634ae9
public loc_634b0f
public loc_634b26
public loc_634b66
public loc_634bb8
public loc_634bcd
public loc_634bd1
public loc_634bf4
.text segment byte public use32 'CODE'
CTaskComplexUseMobilePhone__m20:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_634a60
push eax
mov dword ptr fs:[0], esp
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
xor edi, edi
call dword ptr [eax + 010h]
cmp eax, 0642h
jg near ptr loc_634b66
je short loc_634b0f
cmp eax, 0CAh
je short loc_634ae9
cmp eax, 0641h
jne near ptr loc_634bf4
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 1
je short loc_634ae0
push edi
push offset aPhoneout
push 0643h
push 040800000h
push 092h
push edi
mov ecx, eax
call near ptr _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfiPKcb
mov edi, eax
jmp near ptr loc_634bf4
loc_634ae0:
xor eax, eax
mov edi, eax
jmp near ptr loc_634bf4
loc_634ae9:
mov al, byte ptr [esi + 01Dh]
test al, al
mov eax, dword ptr [esp + 018h]
mov byte ptr [esi + 01Ch], 0
mov byte ptr [esi + 018h], 0
jne near ptr loc_634bd1
mov edx, dword ptr [esi]
push eax
mov ecx, esi
call dword ptr [edx + 024h]
mov edi, eax
jmp near ptr loc_634bf4
loc_634b0f:
mov eax, dword ptr [esi + 0Ch]
test eax, eax
jl short loc_634b26
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 010h], ecx
mov dword ptr [esi + 014h], eax
mov byte ptr [esi + 018h], 1
loc_634b26:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_634ae0
push 0
push offset aPhonechat
push 0641h
push 040800000h
push 093h
push 0
mov ecx, eax
call near ptr _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfiPKcb
mov edi, eax
jmp near ptr loc_634bf4
loc_634b66:
cmp eax, 0643h
jne near ptr loc_634bf4
mov al, byte ptr [esi + 01Dh]
test al, al
jne short loc_634bcd
mov al, byte ptr [esi + 01Ch]
test al, al
je short loc_634bcd
push 018h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 2
je short loc_634bb8
push 03E8h
mov ecx, eax
call near ptr ??0CTaskSimplePause@@QAE@H@Z
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 4
loc_634bb8:
xor eax, eax
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 4
loc_634bcd:
mov eax, dword ptr [esp + 018h]
loc_634bd1:
mov edx, dword ptr [eax + 0478h]
mov ecx, dword ptr [eax + 0474h]
and edx, 0FFFFFFFDh
and ecx, 0FFBFFFFFh
mov dword ptr [eax + 0478h], edx
mov dword ptr [eax + 0474h], ecx
xor edi, edi
loc_634bf4:
mov ecx, dword ptr [esp + 8]
mov eax, edi
pop edi
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
