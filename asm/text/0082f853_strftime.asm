.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __Strftime:near
extern unk_8e3780:byte
extern unk_8e3784:byte
extern unk_8e37bc:byte
public _strftime
.text segment byte public use32 'CODE'
_strftime:
push 0
push dword ptr [esp + 014h]
push dword ptr [esp + 014h]
push dword ptr [esp + 014h]
push dword ptr [esp + 014h]
call near ptr __Strftime
add esp, 014h
ret
mov eax, dword ptr ds:[unk_8e3784]
ret
mov eax, dword ptr ds:[unk_8e3780]
ret
mov eax, dword ptr ds:[unk_8e37bc]
ret
.text ends
end
