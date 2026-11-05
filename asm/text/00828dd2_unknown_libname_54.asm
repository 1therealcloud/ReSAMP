.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e3144:byte
public unknown_libname_54
public loc_828def
.text segment byte public use32 'CODE'
unknown_libname_54:
fstp tbyte ptr [ebp - 09Eh]
fld tbyte ptr [ebp - 09Eh]
test byte ptr [ebp - 097h], 040h
je short loc_828def
mov byte ptr [ebp - 090h], 7
ret
loc_828def:
mov byte ptr [ebp - 090h], 1
fadd qword ptr ds:[unk_8e3144]
ret
.text ends
end
