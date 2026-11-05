.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheText:byte
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN4CHud14SetVehicleNameEPc:near
extern _ZN5CText3GetEPKc:near
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN6CWorld7PlayersE:byte
public _ZN15CCurrentVehicle7ProcessEv
public loc_57208e
public loc_572094
.text segment byte public use32 'CODE'
_ZN15CCurrentVehicle7ProcessEv:
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul eax, eax, 0190h
add eax, offset _ZN6CWorld7PlayersE
mov eax, dword ptr [eax]
mov edx, dword ptr [eax + 046Ch]
test dh, 1
je short loc_57208e
mov eax, dword ptr [eax + 058Ch]
test eax, eax
mov dword ptr [ecx], eax
je short loc_572094
movsx eax, word ptr [eax + 022h]
mov eax, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
add eax, 032h
push eax
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push eax
call near ptr _ZN4CHud14SetVehicleNameEPc
add esp, 4
ret
loc_57208e:
mov dword ptr [ecx], 0
loc_572094:
push 0
call near ptr _ZN4CHud14SetVehicleNameEPc
pop ecx
ret
db 090h,090h,090h
.text ends
end
