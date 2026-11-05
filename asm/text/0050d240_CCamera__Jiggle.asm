.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern unk_858c54:byte
public CCamera__Jiggle
public loc_50d269
.text segment byte public use32 'CODE'
CCamera__Jiggle:
mov eax, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 8]
mov dword ptr [ecx + 0C90h], eax
mov dword ptr [ecx + 0CA0h], edx
fild dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
test eax, eax
jge short loc_50d269
fadd dword ptr ds:[unk_858c54]
loc_50d269:
fst dword ptr [ecx + 0C94h]
fadd dword ptr [esp + 4]
fstp dword ptr [ecx + 0C98h]
ret 0Ch
db 090h,090h,090h,090h
.text ends
end
