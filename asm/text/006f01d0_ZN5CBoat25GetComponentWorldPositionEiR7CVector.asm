.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwFrameGetLTMP7RwFrame:near
public _ZN5CBoat25GetComponentWorldPositionEiR7CVector
.text segment byte public use32 'CODE'
_ZN5CBoat25GetComponentWorldPositionEiR7CVector:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [ecx + eax*4 + 05B0h]
push ecx
call near ptr _Z13RwFrameGetLTMP7RwFrame
mov edx, dword ptr [esp + 0Ch]
add eax, 030h
mov ecx, dword ptr [eax]
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov dword ptr [edx + 4], ecx
mov eax, dword ptr [eax + 8]
add esp, 4
mov dword ptr [edx + 8], eax
ret 8
db 090h,090h
.text ends
end
