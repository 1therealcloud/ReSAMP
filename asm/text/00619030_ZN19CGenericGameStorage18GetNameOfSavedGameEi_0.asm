.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CGenericGameStorage15ms_SlotFileNameE:byte
public _ZN19CGenericGameStorage18GetNameOfSavedGameEi_0
.text segment byte public use32 'CODE'
_ZN19CGenericGameStorage18GetNameOfSavedGameEi_0:
mov eax, dword ptr [esp + 4]
imul eax, eax, 0104h
add eax, offset _ZN19CGenericGameStorage15ms_SlotFileNameE
ret
.text ends
end
