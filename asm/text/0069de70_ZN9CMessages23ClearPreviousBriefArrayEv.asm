.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c1a58c:byte
public _ZN9CMessages23ClearPreviousBriefArrayEv
public loc_69de80
.text segment byte public use32 'CODE'
_ZN9CMessages23ClearPreviousBriefArrayEv:
mov eax, offset unk_c1a58c
mov ecx, 014h
xor edx, edx
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_69de80:
mov dword ptr [eax - 01Ch], edx
mov dword ptr [eax], edx
add eax, 020h
dec ecx
jne short loc_69de80
ret
db 090h,090h,090h,090h
.text ends
end
