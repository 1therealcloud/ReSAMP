.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _asctime:near
extern _localtime:near
public unknown_libname_40
public loc_82669e
.text segment byte public use32 'CODE'
unknown_libname_40:
push dword ptr [esp + 4]
call near ptr _localtime
test eax, eax
pop ecx
je short loc_82669e
push eax
call near ptr _asctime
pop ecx
ret
loc_82669e:
xor eax, eax
ret
.text ends
end
