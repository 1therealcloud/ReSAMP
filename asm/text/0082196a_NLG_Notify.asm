.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e2b80:byte
public __NLG_Notify
public loc_821974
public __NLG_Dispatch
.text segment byte public use32 'CODE'
__NLG_Notify:
push ebx
push ecx
mov ebx, offset unk_8e2b80
mov ecx, dword ptr [ebp + 8]
loc_821974:
mov dword ptr [ebx + 8], ecx
mov dword ptr [ebx + 4], eax
mov dword ptr [ebx + 0Ch], ebp
__NLG_Dispatch:
pop ecx
pop ebx
ret 4
.text ends
end
