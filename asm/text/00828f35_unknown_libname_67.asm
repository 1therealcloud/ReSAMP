.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public unknown_libname_67
public loc_828f47
.text segment byte public use32 'CODE'
unknown_libname_67:
mov eax, dword ptr [edx + 4]
and eax, 07FF00000h
cmp eax, 07FF00000h
je short loc_828f47
fld qword ptr [edx]
ret
loc_828f47:
mov eax, dword ptr [edx + 4]
sub esp, 0Ah
or eax, 07FFF0000h
mov dword ptr [esp + 6], eax
mov eax, dword ptr [edx + 4]
mov ecx, dword ptr [edx]
shld eax, ecx, 0Bh
shl ecx, 0Bh
mov dword ptr [esp + 4], eax
mov dword ptr [esp], ecx
fld tbyte ptr [esp]
add esp, 0Ah
test eax, 0
mov eax, dword ptr [edx + 4]
ret
.text ends
end
