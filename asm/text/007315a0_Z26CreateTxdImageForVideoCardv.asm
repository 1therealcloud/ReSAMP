.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CDirectoryC2Ei:near
extern _Znwj:near
extern _eh_handler_7315a0:near
public _Z26CreateTxdImageForVideoCardv
public loc_7315e6
.text segment byte public use32 'CODE'
_Z26CreateTxdImageForVideoCardv:
push -1
push offset _eh_handler_7315a0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push 0800h
call near ptr _Znwj
push 010h
call near ptr _Znwj
add esp, 8
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
test eax, eax
mov dword ptr [esp + 0Ch], 0
je short loc_7315e6
push 01388h
mov ecx, eax
call near ptr _ZN10CDirectoryC2Ei
loc_7315e6:
mov ecx, dword ptr [esp + 4]
mov al, 1
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
