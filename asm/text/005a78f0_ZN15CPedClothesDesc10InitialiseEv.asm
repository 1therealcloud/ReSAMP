.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN15CPedClothesDesc10InitialiseEv
.text segment byte public use32 'CODE'
_ZN15CPedClothesDesc10InitialiseEv:
mov edx, ecx
push edi
xor eax, eax
mov ecx, 0Ah
mov edi, edx
rep stosd
lea edi, [edx + 028h]
mov ecx, 012h
rep stosd
mov dword ptr [edx + 070h], eax
mov dword ptr [edx + 074h], eax
pop edi
ret
.text ends
end
