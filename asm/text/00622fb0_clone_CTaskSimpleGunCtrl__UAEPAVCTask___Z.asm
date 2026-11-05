.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskSimpleGunCtrl@@QAE@PAVCEntity@@PAURwV3D@@PAU3@EGH@Z:near
extern _ZN5CTasknwEj:near
extern _eh_handler_622fb0:near
public ?clone@CTaskSimpleGunCtrl@@UAEPAVCTask@@@Z
public loc_623009
public loc_62300b
.text segment byte public use32 'CODE'
?clone@CTaskSimpleGunCtrl@@UAEPAVCTask@@@Z:
push -1
push offset _eh_handler_622fb0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 03Ch
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_623009
mov ecx, dword ptr [esi + 028h]
push ecx
xor edx, edx
mov dx, word ptr [esi + 02Ch]
xor ecx, ecx
mov cl, byte ptr [esi + 02Eh]
push edx
lea edx, [esi + 01Ch]
push ecx
push edx
mov edx, dword ptr [esi + 0Ch]
lea ecx, [esi + 010h]
push ecx
push edx
mov ecx, eax
call near ptr ??0CTaskSimpleGunCtrl@@QAE@PAVCEntity@@PAURwV3D@@PAU3@EGH@Z
jmp short loc_62300b
loc_623009:
xor eax, eax
loc_62300b:
mov cl, byte ptr [esi + 03Ah]
mov byte ptr [eax + 03Ah], cl
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
