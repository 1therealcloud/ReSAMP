.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c925a4:byte
public _Z19RpWorldRemoveCameraP7RpWorldP8RwCamera
public loc_750f6e
.text segment byte public use32 'CODE'
_Z19RpWorldRemoveCameraP7RpWorldP8RwCamera:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr ds:[unk_c925a4]
add eax, ecx
xor ecx, ecx
cmp dword ptr [eax + 0Ch], ecx
je short loc_750f6e
mov dword ptr [eax + 0Ch], ecx
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [esp + 4]
ret
loc_750f6e:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
