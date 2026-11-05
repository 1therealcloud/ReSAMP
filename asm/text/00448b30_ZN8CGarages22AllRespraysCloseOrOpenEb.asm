.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CGarages10NumGaragesE:byte
extern unk_96c095:byte
public _ZN8CGarages22AllRespraysCloseOrOpenEb
public loc_448b44
public loc_448b51
public loc_448b5a
.text segment byte public use32 'CODE'
_ZN8CGarages22AllRespraysCloseOrOpenEb:
mov ecx, dword ptr ds:[_ZN8CGarages10NumGaragesE]
test ecx, ecx
jbe short loc_448b5a
mov dl, byte ptr [esp + 4]
mov eax, offset unk_96c095
push ebx
loc_448b44:
cmp byte ptr [eax - 1], 5
jne short loc_448b51
test dl, dl
setne bl
mov byte ptr [eax], bl
loc_448b51:
add eax, 0D8h
dec ecx
jne short loc_448b44
pop ebx
loc_448b5a:
ret
db 090h,090h,090h,090h,090h
.text ends
end
