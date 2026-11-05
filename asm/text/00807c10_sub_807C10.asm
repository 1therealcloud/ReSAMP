.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_Direct3DCreate9:byte
extern d3d9_dll_import_table:byte
extern sub_820dbd:near
public _sub_807C10
public loc_807c1a
.text segment byte public use32 'CODE'
_sub_807C10:
mov eax, offset __imp_Direct3DCreate9
jmp near ptr loc_807c1a
loc_807c1a:
push ecx
push edx
push eax
push offset d3d9_dll_import_table
call near ptr sub_820dbd
pop edx
pop ecx
jmp eax
.text ends
end
