.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CBug10AppendDataEPvj:near
public _ZN4CBug18EndCustomFieldDataEv
.text segment byte public use32 'CODE'
_ZN4CBug18EndCustomFieldDataEv:
push ecx
push 4
lea eax, [esp + 4]
push eax
mov dword ptr [esp + 8], 0
call near ptr _ZN4CBug10AppendDataEPvj
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
