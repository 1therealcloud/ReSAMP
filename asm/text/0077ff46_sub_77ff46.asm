.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern IID_IUnknown:byte
extern unk_86bbd0:byte
extern unk_86be70:byte
public sub_77ff46
public loc_77ff84
public loc_77ff93
public loc_77ff98
.text segment byte public use32 'CODE'
sub_77ff46:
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
je short loc_77ff84
mov esi, dword ptr [ebp + 0Ch]
push 4
pop ecx
mov edi, offset unk_86be70
xor edx, edx
repe cmpsd
je short loc_77ff84
mov esi, dword ptr [ebp + 0Ch]
push 4
pop ecx
mov edi, offset unk_86bbd0
xor edx, edx
repe cmpsd
jne short loc_77ff93
loc_77ff84:
mov ecx, dword ptr [ebp + 8]
mov dword ptr [eax], ecx
mov eax, dword ptr [ecx]
push ecx
call dword ptr [eax + 4]
xor eax, eax
jmp short loc_77ff98
loc_77ff93:
mov eax, 080004002h
loc_77ff98:
pop edi
pop esi
pop ebp
ret 0Ch
.text ends
end
