.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __CIexp_pentium4:near
extern unk_8e319a:byte
extern unk_c9c400:byte
extern unknown_libname_102:near
extern unknown_libname_87:near
public __CIexp
public loc_825e7c
public __exp_default
public __CIexp_default
.text segment byte public use32 'CODE'
__CIexp:
cmp dword ptr ds:[unk_c9c400], 0
je short __CIexp_default
sub esp, 8
stmxcsr dword ptr [esp + 4]
mov eax, dword ptr [esp + 4]
and eax, 01F80h
cmp eax, 01F80h
jne short loc_825e7c
fnstcw word ptr [esp]
mov ax, word ptr [esp]
and ax, 07Fh
cmp ax, 07Fh
loc_825e7c:
lea esp, [esp + 8]
jne short __CIexp_default
jmp near ptr __CIexp_pentium4
__exp_default:
mov edx, offset unk_8e319a
jmp near ptr unknown_libname_102
__CIexp_default:
mov edx, offset unk_8e319a
jmp near ptr unknown_libname_87
int 3
push esi
inc ebx
xor dh, byte ptr [eax]
pop eax
inc ebx
xor byte ptr [eax], dh
.text ends
end
