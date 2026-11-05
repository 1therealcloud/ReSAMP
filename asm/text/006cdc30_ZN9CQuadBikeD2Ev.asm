.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CAutomobileD2Ev:near
extern _ZN13CRideAnimDataD2Ev:near
extern _ZTV9CQuadBike:byte
extern _eh_handler_6cdc30:near
public _ZN9CQuadBikeD2Ev
.text segment byte public use32 'CODE'
_ZN9CQuadBikeD2Ev:
push -1
push offset _eh_handler_6cdc30
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset _ZTV9CQuadBike
lea ecx, [esi + 098Ch]
mov dword ptr [esp + 010h], 0
call near ptr _ZN13CRideAnimDataD2Ev
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN11CAutomobileD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
