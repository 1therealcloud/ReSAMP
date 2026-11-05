.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CSetPieces10aSetPiecesE:byte
public sub_84b1c0
public loc_84b1d0
.text segment byte public use32 'CODE'
sub_84b1c0:
mov eax, offset _ZN10CSetPieces10aSetPiecesE
mov ecx, 0D2h
xor edx, edx
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_84b1d0:
mov byte ptr [eax + 01Ch], dl
mov dword ptr [eax], edx
add eax, 020h
dec ecx
jne short loc_84b1d0
ret
db 090h,090h,090h,090h
.text ends
end
