.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9ab8c:byte
extern unk_c9ab90:byte
public _RpMatFXGetD3D9Pipeline
public loc_8162fd
public loc_816303
.text segment byte public use32 'CODE'
_RpMatFXGetD3D9Pipeline:
mov eax, dword ptr [esp + 4]
dec eax
je short loc_816303
dec eax
je short loc_8162fd
xor eax, eax
ret
loc_8162fd:
mov eax, dword ptr ds:[unk_c9ab90]
ret
loc_816303:
mov eax, dword ptr ds:[unk_c9ab8c]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
