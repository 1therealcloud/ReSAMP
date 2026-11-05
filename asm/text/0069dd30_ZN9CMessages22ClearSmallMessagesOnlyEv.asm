.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CMessages13BriefMessagesE:byte
public _ZN9CMessages22ClearSmallMessagesOnlyEv
public loc_69dd40
.text segment byte public use32 'CODE'
_ZN9CMessages22ClearSmallMessagesOnlyEv:
mov eax, offset _ZN9CMessages13BriefMessagesE
mov ecx, 8
xor edx, edx
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_69dd40:
mov dword ptr [eax - 028h], edx
mov dword ptr [eax], edx
add eax, 030h
dec ecx
jne short loc_69dd40
ret
db 090h,090h,090h,090h
.text ends
end
