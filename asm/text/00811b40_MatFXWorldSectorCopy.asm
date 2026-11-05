.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9ab88:byte
public _MatFXWorldSectorCopy
public loc_811b5c
.text segment byte public use32 'CODE'
_MatFXWorldSectorCopy:
mov ecx, dword ptr ds:[unk_c9ab88]
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [ecx + eax*1]
mov eax, dword ptr [esp + 4]
test edx, edx
je short loc_811b5c
mov dword ptr [ecx + eax*1], 1
loc_811b5c:
ret
db 090h,090h,090h
.text ends
end
