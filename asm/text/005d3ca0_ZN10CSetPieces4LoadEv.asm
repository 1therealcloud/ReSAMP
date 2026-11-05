.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CSetPieces10aSetPiecesE:byte
extern _ZN10CSetPieces12NumSetPiecesE:byte
extern _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi:near
public _ZN10CSetPieces4LoadEv
.text segment byte public use32 'CODE'
_ZN10CSetPieces4LoadEv:
push 4
push offset _ZN10CSetPieces12NumSetPiecesE
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
push 01A40h
push offset _ZN10CSetPieces10aSetPiecesE
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
add esp, 010h
mov al, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
