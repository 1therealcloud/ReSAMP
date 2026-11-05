.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern unk_858c54:byte
public _sub_516400
public loc_51642a
.text segment byte public use32 'CODE'
_sub_516400:
push ecx
mov dword ptr [ecx + 0C90h], 03F800000h
mov dword ptr [ecx + 0CA0h], 1
fild dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
test eax, eax
jge short loc_51642a
fadd dword ptr ds:[unk_858c54]
loc_51642a:
fst dword ptr [ecx + 0C94h]
fadd dword ptr [esp + 8]
fstp dword ptr [ecx + 0C98h]
pop ecx
ret 014h
db 090h,090h
.text ends
end
