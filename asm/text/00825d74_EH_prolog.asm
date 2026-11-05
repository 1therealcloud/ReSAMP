.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e37ea:byte
extern unk_8e380a:byte
extern unk_8e382a:byte
extern unknown_libname_102:near
public __EH_prolog
public loc_825da5
.text segment byte public use32 'CODE'
__EH_prolog:
push -1
push eax
mov eax, dword ptr fs:[0]
push eax
mov eax, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], esp
mov dword ptr [esp + 0Ch], ebp
lea ebp, [esp + 0Ch]
push eax
ret
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
mov edx, offset unk_8e37ea
loc_825da5:
jmp near ptr unknown_libname_102
mov edx, offset unk_8e380a
jmp short loc_825da5
mov edx, offset unk_8e382a
jmp short loc_825da5
.text ends
end
