.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CGarage20PlayerArrestedOrDiedEv:near
extern _ZN8CGarages14MessageEndTimeE:byte
extern _ZN8CGarages16MessageStartTimeE:byte
extern _ZN8CGarages8aGaragesE:byte
extern unk_96ea78:byte
public _ZN8CGarages20PlayerArrestedOrDiedEv
public loc_449e67
public loc_449e71
.text segment byte public use32 'CODE'
_ZN8CGarages20PlayerArrestedOrDiedEv:
mov ecx, offset _ZN8CGarages8aGaragesE
xor edx, edx
loc_449e67:
cmp byte ptr [ecx + 04Ch], dl
je short loc_449e71
call near ptr _ZN7CGarage20PlayerArrestedOrDiedEv
loc_449e71:
add ecx, 0D8h
cmp ecx, offset unk_96ea78
jl short loc_449e67
mov dword ptr ds:[_ZN8CGarages14MessageEndTimeE], edx
mov dword ptr ds:[_ZN8CGarages16MessageStartTimeE], edx
ret
db 090h,090h,090h,090h
.text ends
end
