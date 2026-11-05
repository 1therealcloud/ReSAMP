.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN10CEscalatorC2Ev
.text segment byte public use32 'CODE'
_ZN10CEscalatorC2Ev:
mov edx, ecx
xor eax, eax
push edi
mov dword ptr [edx + 070h], eax
mov dword ptr [edx + 074h], eax
mov byte ptr [edx + 079h], al
lea edi, [edx + 0A8h]
mov ecx, 02Ah
rep stosd
mov eax, edx
pop edi
ret
db 090h
.text ends
end
