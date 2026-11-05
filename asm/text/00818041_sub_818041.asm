.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern DDRAW_dll_import_table:byte
extern __imp_DirectDrawCreateEx:byte
extern sub_820dbd:near
public sub_818041
public loc_81804b
.text segment byte public use32 'CODE'
sub_818041:
mov eax, offset __imp_DirectDrawCreateEx
jmp near ptr loc_81804b
loc_81804b:
push ecx
push edx
push eax
push offset DDRAW_dll_import_table
call near ptr sub_820dbd
pop edx
pop ecx
jmp eax
.text ends
end
