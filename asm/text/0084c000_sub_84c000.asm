.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager14ms_aAnimBlocksE:byte
public sub_84c000
public loc_84c010
.text segment byte public use32 'CODE'
sub_84c000:
mov eax, offset _ZN12CAnimManager14ms_aAnimBlocksE
mov ecx, 0B4h
xor edx, edx
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_84c010:
mov byte ptr [eax], dl
mov word ptr [eax + 012h], dx
add eax, 020h
dec ecx
jne short loc_84c010
ret
db 090h,090h,090h
.text ends
end
