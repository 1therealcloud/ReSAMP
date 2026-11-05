.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public _sub_5FEAC0
public loc_5fead9
.text segment byte public use32 'CODE'
_sub_5FEAC0:
mov al, byte ptr [ecx + 8]
test al, al
je short loc_5fead9
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [ecx], eax
mov dword ptr [ecx + 4], 0FFFFFFFFh
mov byte ptr [ecx + 8], 1
loc_5fead9:
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
