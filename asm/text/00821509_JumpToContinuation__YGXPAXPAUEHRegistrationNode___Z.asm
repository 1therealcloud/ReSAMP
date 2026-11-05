.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?_JumpToContinuation@@YGXPAXPAUEHRegistrationNode@@@Z
.text segment byte public use32 'CODE'
?_JumpToContinuation@@YGXPAXPAUEHRegistrationNode@@@Z:
push ebp
mov ebp, esp
push ecx
push ebx
mov eax, dword ptr [ebp + 0Ch]
add eax, 0Ch
mov dword ptr [ebp - 4], eax
mov ebx, dword ptr fs:[0]
mov eax, dword ptr [ebx]
mov dword ptr fs:[0], eax
mov eax, dword ptr [ebp + 8]
mov ebx, dword ptr [ebp + 0Ch]
mov esp, dword ptr [ebx - 4]
mov ebp, dword ptr [ebp - 4]
jmp eax
db 05Bh,0C9h,0C2h,08h,00h
.text ends
end
