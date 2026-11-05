.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___InternalCxxFrameHandler:near
public ___CxxFrameHandler
.text segment byte public use32 'CODE'
___CxxFrameHandler:
push ebp
mov ebp, esp
sub esp, 4
push ebx
push esi
push edi
cld
mov dword ptr [ebp - 4], eax
xor eax, eax
push eax
push eax
push eax
push dword ptr [ebp - 4]
push dword ptr [ebp + 014h]
push dword ptr [ebp + 010h]
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
call near ptr ___InternalCxxFrameHandler
add esp, 020h
mov dword ptr [ebp - 4], eax
pop edi
pop esi
pop ebx
mov eax, dword ptr [ebp - 4]
mov esp, ebp
pop ebp
ret
.text ends
end
