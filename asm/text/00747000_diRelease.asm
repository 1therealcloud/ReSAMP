.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c17054:byte
public _diRelease
public loc_74701f
.text segment byte public use32 'CODE'
_diRelease:
mov eax, dword ptr ds:[unk_c17054]
mov eax, dword ptr [eax + 018h]
test eax, eax
je short loc_74701f
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
mov edx, dword ptr ds:[unk_c17054]
mov dword ptr [edx + 018h], 0
loc_74701f:
ret
.text ends
end
