.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi:near
extern _ZN21CVehicleSaveStructure7ExtractEP8CVehicle:near
extern _ZN7CMatrixD2Ev:near
extern _eh_handler_5d2900:near
public _ZN8CVehicle4LoadEv
.text segment byte public use32 'CODE'
_ZN8CVehicle4LoadEv:
push -1
push offset _eh_handler_5d2900
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 06Ch
xor eax, eax
push esi
mov esi, ecx
mov dword ptr [esp + 048h], eax
mov dword ptr [esp + 04Ch], eax
mov dword ptr [esp + 078h], eax
lea eax, [esp + 4]
push 4
push eax
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
lea ecx, [esp + 010h]
push 068h
push ecx
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
add esp, 010h
push esi
lea ecx, [esp + 0Ch]
call near ptr _ZN21CVehicleSaveStructure7ExtractEP8CVehicle
lea ecx, [esp + 8]
mov dword ptr [esp + 078h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
mov ecx, dword ptr [esp + 070h]
mov al, 1
pop esi
mov dword ptr fs:[0], ecx
add esp, 078h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
