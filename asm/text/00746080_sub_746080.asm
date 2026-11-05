.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ForegroundApp:byte
extern unk_c920ec:byte
public _sub_746080
public loc_746098
.text segment byte public use32 'CODE'
_sub_746080:
mov eax, dword ptr ds:[_ForegroundApp]
test eax, eax
je short loc_746098
mov eax, dword ptr ds:[unk_c920ec]
test eax, eax
jne short loc_746098
mov eax, 1
ret
loc_746098:
xor eax, eax
ret
db 090h,090h,090h,090h,090h
.text ends
end
