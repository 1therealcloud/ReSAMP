.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CSetPieces12NumSetPiecesE:byte
extern unk_a957f8:byte
public _ZN10CSetPieces4InitEv
.text segment byte public use32 'CODE'
_ZN10CSetPieces4InitEv:
xor eax, eax
mov dword ptr ds:[_ZN10CSetPieces12NumSetPiecesE], eax
mov byte ptr ds:[unk_a957f8], al
ret
db 090h,090h,090h
.text ends
end
