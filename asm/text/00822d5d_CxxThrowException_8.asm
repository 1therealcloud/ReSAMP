.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__RaiseException@16:byte
extern unk_887e5c:byte
public __CxxThrowException@8
.text segment byte public use32 'CODE'
__CxxThrowException@8:
push ebp
mov ebp, esp
sub esp, 020h
mov eax, dword ptr [ebp + 8]
push esi
push edi
push 8
pop ecx
mov esi, offset unk_887e5c
lea edi, [ebp - 020h]
rep movsd
mov dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp + 0Ch]
mov dword ptr [ebp - 4], eax
lea eax, [ebp - 0Ch]
push eax
push dword ptr [ebp - 010h]
push dword ptr [ebp - 01Ch]
push dword ptr [ebp - 020h]
call dword ptr ds:[__imp__RaiseException@16]
pop edi
pop esi
leave
ret 8
.text ends
end
