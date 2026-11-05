.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi:near
extern _ZN21CVehicleSaveStructure9ConstructEP8CVehicle:near
extern _ZN7CMatrixD2Ev:near
extern _eh_handler_5d4760:near
public _ZN8CVehicle4SaveEv
.text segment byte public use32 'CODE'
_ZN8CVehicle4SaveEv:
push -1
push offset _eh_handler_5d4760
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 06Ch
xor eax, eax
db 0C7h,044h,024h,00h,068h,00h,00h,00h ; mov dword ptr [esp], 0x68
mov dword ptr [esp + 044h], eax
mov dword ptr [esp + 048h], eax
push ecx
lea ecx, [esp + 8]
mov dword ptr [esp + 078h], eax
call near ptr _ZN21CVehicleSaveStructure9ConstructEP8CVehicle
db 08Dh,044h,024h,00h ; lea eax, [esp]
push 4
push eax
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
lea ecx, [esp + 0Ch]
push 068h
push ecx
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
add esp, 010h
lea ecx, [esp + 4]
mov dword ptr [esp + 074h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
mov ecx, dword ptr [esp + 06Ch]
mov al, 1
mov dword ptr fs:[0], ecx
add esp, 078h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
