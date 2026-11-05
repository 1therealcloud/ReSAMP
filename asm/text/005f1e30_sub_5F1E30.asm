.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld18ProcessLineOfSightERK7CVectorS2_R9CColPointRP7CEntitybbbbbbbb:near
extern unk_b7cd60:byte
public _sub_5F1E30
.text segment byte public use32 'CODE'
_sub_5F1E30:
mov edx, dword ptr [esp + 8]
sub esp, 030h
push 0
push 0
push 0
push 1
push 0
push 0
push 0
push 1
lea eax, [esp + 020h]
push eax
mov eax, dword ptr [esp + 058h]
lea ecx, [esp + 028h]
push ecx
push edx
push eax
call near ptr _ZN6CWorld18ProcessLineOfSightERK7CVectorS2_R9CColPointRP7CEntitybbbbbbbb
mov eax, dword ptr ds:[unk_b7cd60]
add esp, 060h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
