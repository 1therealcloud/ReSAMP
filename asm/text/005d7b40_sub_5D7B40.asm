.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9ab74:byte
public _sub_5D7B40
public loc_5d7b45
.text segment byte public use32 'CODE'
_sub_5D7B40:
test eax, eax
jne short loc_5d7b45
ret
loc_5d7b45:
mov ecx, dword ptr ds:[unk_c9ab74]
mov edx, dword ptr [ecx + eax*1]
mov eax, dword ptr [edx + 4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
