.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9b8c8:byte
public _RpHAnimFrameSetHierarchy
public loc_7c514c
public loc_7c515e
.text segment byte public use32 'CODE'
_RpHAnimFrameSetHierarchy:
mov edx, dword ptr [esp + 4]
mov eax, dword ptr ds:[unk_c9b8c8]
mov ecx, dword ptr [eax + edx*1 + 4]
lea eax, [eax + edx*1 + 4]
test ecx, ecx
je short loc_7c514c
mov dword ptr [ecx + 014h], 0
loc_7c514c:
mov ecx, dword ptr [esp + 8]
mov dword ptr [eax], ecx
mov eax, 1
test ecx, ecx
je short loc_7c515e
mov dword ptr [ecx + 014h], edx
loc_7c515e:
ret
db 090h
.text ends
end
