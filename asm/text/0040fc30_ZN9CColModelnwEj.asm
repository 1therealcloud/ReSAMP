.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPool_CColModel__allocate:near
extern _ZN6CPools16ms_pColModelPoolE:byte
public _ZN9CColModelnwEj
.text segment byte public use32 'CODE'
_ZN9CColModelnwEj:
mov ecx, dword ptr ds:[_ZN6CPools16ms_pColModelPoolE]
jmp near ptr CPool_CColModel__allocate
db 090h,090h,090h,090h,090h
.text ends
end
