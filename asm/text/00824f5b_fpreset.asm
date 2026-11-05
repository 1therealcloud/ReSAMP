.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __setdefaultprecision:near
extern unknown_libname_81:near
public __fpreset
public loc_824f84
.text segment byte public use32 'CODE'
__fpreset:
push esi
call near ptr unknown_libname_81
mov esi, dword ptr [eax]
fninit
call near ptr __setdefaultprecision
test esi, esi
je short loc_824f84
mov eax, dword ptr [esi + 4]
test dword ptr [eax], 010008h
je short loc_824f84
and dword ptr [eax + 020h], 0
mov dword ptr [eax + 024h], 0FFFFh
loc_824f84:
pop esi
ret
.text ends
end
