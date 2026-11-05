.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CGenericGameStorage15ms_SlotSaveDateE:byte
public _Z23GetSavedGameDateAndTimei_0
.text segment byte public use32 'CODE'
_Z23GetSavedGameDateAndTimei_0:
mov eax, dword ptr [esp + 4]
imul eax, eax, 046h
add eax, offset _ZN19CGenericGameStorage15ms_SlotSaveDateE
ret
db 090h,090h,090h
.text ends
end
