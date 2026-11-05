.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CPointRoutedlEPv:near
public _sub_63CF70
public loc_63cf83
.text segment byte public use32 'CODE'
_sub_63CF70:
test byte ptr [esp + 4], 1
push esi
mov esi, ecx
je short loc_63cf83
push esi
call near ptr _ZN11CPointRoutedlEPv
add esp, 4
loc_63cf83:
mov eax, esi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
