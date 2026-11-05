.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwFrameGetLTMP7RwFrame:near
public _ZN11CAutomobile25GetComponentWorldPositionEiR7CVector
public loc_6a223f
.text segment byte public use32 'CODE'
_ZN11CAutomobile25GetComponentWorldPositionEiR7CVector:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [ecx + eax*4 + 0648h]
test eax, eax
je short loc_6a223f
push eax
call near ptr _Z13RwFrameGetLTMP7RwFrame
mov ecx, dword ptr [esp + 0Ch]
add esp, 4
add eax, 030h
mov edx, dword ptr [eax]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 8], eax
loc_6a223f:
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
