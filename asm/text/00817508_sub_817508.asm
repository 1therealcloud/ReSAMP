.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern DINPUT8_dll_import_table:byte
extern __imp_DirectInput8Create:byte
extern sub_820dbd:near
public sub_817508
public loc_817512
.text segment byte public use32 'CODE'
sub_817508:
mov eax, offset __imp_DirectInput8Create
jmp near ptr loc_817512
loc_817512:
push ecx
push edx
push eax
push offset DINPUT8_dll_import_table
call near ptr sub_820dbd
pop edx
pop ecx
jmp eax
.text ends
end
