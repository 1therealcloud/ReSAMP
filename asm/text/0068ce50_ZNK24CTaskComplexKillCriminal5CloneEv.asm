.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN24CTaskComplexKillCriminalC2EP4CPedb:near
extern _ZN5CTasknwEj:near
extern _eh_handler_68ce50:near
public _ZNK24CTaskComplexKillCriminal5CloneEv
public loc_68cea0
.text segment byte public use32 'CODE'
_ZNK24CTaskComplexKillCriminal5CloneEv:
push -1
push offset _eh_handler_68ce50
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 020h
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_68cea0
mov ecx, dword ptr [esi + 0Ch]
push 0
push ecx
mov ecx, eax
call near ptr _ZN24CTaskComplexKillCriminalC2EP4CPedb
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_68cea0:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
