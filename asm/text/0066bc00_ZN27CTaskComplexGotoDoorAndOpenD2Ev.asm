.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexD2Ev:near
extern _ZN4CPad6GetPadEi:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZTV27CTaskComplexGotoDoorAndOpen:byte
extern _eh_handler_66bc00:near
public _ZN27CTaskComplexGotoDoorAndOpenD2Ev
public loc_66bc3b
public loc_66bc52
.text segment byte public use32 'CODE'
_ZN27CTaskComplexGotoDoorAndOpenD2Ev:
push -1
push offset _eh_handler_66bc00
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset _ZTV27CTaskComplexGotoDoorAndOpen
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
lea eax, [esi + 0Ch]
mov dword ptr [esp + 010h], 0
je short loc_66bc3b
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_66bc3b:
test byte ptr [esi + 034h], 8
je short loc_66bc52
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
and byte ptr [eax + 010Eh], 0F7h
loc_66bc52:
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN12CTaskComplexD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
