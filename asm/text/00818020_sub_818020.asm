.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern DSOUND_dll_import_table:byte
extern __imp_DSOUND_11:byte
extern sub_820dbd:near
public sub_818020
public loc_81802a
.text segment byte public use32 'CODE'
sub_818020:
mov eax, offset __imp_DSOUND_11
jmp near ptr loc_81802a
loc_81802a:
push ecx
push edx
push eax
push offset DSOUND_dll_import_table
call near ptr sub_820dbd
pop edx
pop ecx
jmp eax
.text ends
end
