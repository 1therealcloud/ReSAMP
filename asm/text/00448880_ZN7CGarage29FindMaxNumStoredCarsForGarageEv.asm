.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN7CGarage29FindMaxNumStoredCarsForGarageEv
.text segment byte public use32 'CODE'
_ZN7CGarage29FindMaxNumStoredCarsForGarageEv:
mov dl, byte ptr [ecx + 04Ch]
xor eax, eax
cmp dl, 010h
setne al
lea eax, [eax + eax*1 + 2]
ret
.text ends
end
