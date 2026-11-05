.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __errno:near
public unknown_libname_80
public loc_82e556
public loc_82e561
.text segment byte public use32 'CODE'
unknown_libname_80:
mov eax, dword ptr [esp + 4]
cmp eax, 1
je short loc_82e556
jle short loc_82e561
cmp eax, 3
jg short loc_82e561
call near ptr __errno
mov dword ptr [eax], 022h
ret
loc_82e556:
call near ptr __errno
mov dword ptr [eax], 021h
loc_82e561:
ret
.text ends
end
