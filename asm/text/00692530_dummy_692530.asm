.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public dummy_692530
public loc_692547
.text segment byte public use32 'CODE'
dummy_692530:
cmp byte ptr [ecx + 024h], 4
je short loc_692547
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dx, word ptr [esp + 4]
mov dword ptr [ecx + 8], eax
mov word ptr [ecx + 0Ch], dx
loc_692547:
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
