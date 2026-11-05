.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN7CCamera30InitialiseScriptableComponentsEv
.text segment byte public use32 'CODE'
_ZN7CCamera30InitialiseScriptableComponentsEv:
mov edx, 0BF800000h
xor eax, eax
mov dword ptr [ecx + 0C5Ch], edx
mov dword ptr [ecx + 0C60h], edx
mov dword ptr [ecx + 0C94h], edx
mov dword ptr [ecx + 0C98h], edx
mov dword ptr [ecx + 0CA8h], edx
mov dword ptr [ecx + 0CA4h], edx
mov dword ptr [ecx + 0CACh], eax
mov dword ptr [ecx + 0CB0h], eax
mov byte ptr [ecx + 0C7Ch], 1
mov byte ptr [ecx + 0CB4h], 1
mov byte ptr [ecx + 0CDCh], 1
mov dword ptr [ecx + 0CBCh], edx
mov dword ptr [ecx + 0CC0h], edx
mov byte ptr [ecx + 0CEDh], al
mov byte ptr [ecx + 0CEEh], al
mov byte ptr [ecx + 0CEFh], al
mov byte ptr [ecx + 0C8Ch], al
mov byte ptr [ecx + 0CECh], al
mov byte ptr [ecx + 0CB5h], al
ret
db 090h,090h,090h
.text ends
end
