.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CGarages8aGaragesE:byte
public CGarages__ActivateGarage
public loc_447cf5
.text segment byte public use32 'CODE'
CGarages__ActivateGarage:
movsx eax, word ptr [esp + 4]
imul eax, eax, 0D8h
add eax, offset _ZN8CGarages8aGaragesE
and byte ptr [eax + 04Eh], 0FDh
cmp byte ptr [eax + 04Ch], 0Bh
jne short loc_447cf5
mov cl, byte ptr [eax + 04Dh]
test cl, cl
jne short loc_447cf5
mov byte ptr [eax + 04Dh], 3
loc_447cf5:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
