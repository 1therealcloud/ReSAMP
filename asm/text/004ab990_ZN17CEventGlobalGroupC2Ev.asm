.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV17CEventGlobalGroup:byte
public _ZN17CEventGlobalGroupC2Ev
.text segment byte public use32 'CODE'
_ZN17CEventGlobalGroupC2Ev:
mov edx, ecx
xor eax, eax
push edi
mov dword ptr [edx + 4], eax
mov dword ptr [edx + 8], eax
lea edi, [edx + 0Ch]
mov ecx, 010h
rep stosd
mov dword ptr [edx], offset _ZTV17CEventGlobalGroup
mov eax, edx
pop edi
ret
db 090h
.text ends
end
