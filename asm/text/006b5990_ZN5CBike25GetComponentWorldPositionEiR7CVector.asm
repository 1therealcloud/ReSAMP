.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwFrameGetLTMP7RwFrame:near
extern _printf:near
extern aBikenodeMissing:byte
public _ZN5CBike25GetComponentWorldPositionEiR7CVector
public loc_6b59c2
.text segment byte public use32 'CODE'
_ZN5CBike25GetComponentWorldPositionEiR7CVector:
mov edx, dword ptr [esp + 4]
mov eax, dword ptr [ecx + edx*4 + 05A0h]
test eax, eax
je short loc_6b59c2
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
ret 8
loc_6b59c2:
movsx ecx, word ptr [ecx + 022h]
push edx
push ecx
push offset aBikenodeMissing
call near ptr _printf
add esp, 0Ch
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
