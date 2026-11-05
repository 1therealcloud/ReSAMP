.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern IID_IUnknown:byte
extern unk_86be70:byte
public sub_780e2d
public loc_780e5a
public loc_780e69
public loc_780e6e
.text segment byte public use32 'CODE'
sub_780e2d:
push ebp
mov ebp, esp
mov eax, dword ptr [ebp + 010h]
and dword ptr [eax], 0
push esi
mov esi, dword ptr [ebp + 0Ch]
push edi
push 4
pop ecx
mov edi, offset IID_IUnknown
xor edx, edx
repe cmpsd
je short loc_780e5a
mov esi, dword ptr [ebp + 0Ch]
push 4
pop ecx
mov edi, offset unk_86be70
xor edx, edx
repe cmpsd
jne short loc_780e69
loc_780e5a:
mov ecx, dword ptr [ebp + 8]
mov dword ptr [eax], ecx
mov eax, dword ptr [ecx]
push ecx
call dword ptr [eax + 4]
xor eax, eax
jmp short loc_780e6e
loc_780e69:
mov eax, 080004002h
loc_780e6e:
pop edi
pop esi
pop ebp
ret 0Ch
.text ends
end
