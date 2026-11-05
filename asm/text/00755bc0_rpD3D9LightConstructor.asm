.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c926b0:byte
public __rpD3D9LightConstructor
public loc_755bed
.text segment byte public use32 'CODE'
__rpD3D9LightConstructor:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_755bed
mov ecx, dword ptr ds:[unk_c926b0]
mov dword ptr [ecx + eax*1], 0FFFFFFFFh
add ecx, eax
mov dword ptr [ecx + 4], 03F800000h
mov dword ptr [ecx + 8], 0
mov dword ptr [ecx + 0Ch], 040A00000h
ret
loc_755bed:
xor eax, eax
ret
.text ends
end
