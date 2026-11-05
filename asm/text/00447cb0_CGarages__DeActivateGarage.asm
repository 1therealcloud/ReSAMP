.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CGarages8aGaragesE:byte
public CGarages__DeActivateGarage
.text segment byte public use32 'CODE'
CGarages__DeActivateGarage:
movsx eax, word ptr [esp + 4]
imul eax, eax, 0D8h
add eax, offset _ZN8CGarages8aGaragesE
or byte ptr [eax + 04Eh], 2
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
