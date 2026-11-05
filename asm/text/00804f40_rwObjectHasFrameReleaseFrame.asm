.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rwObjectHasFrameReleaseFrame
public loc_804f5c
.text segment byte public use32 'CODE'
__rwObjectHasFrameReleaseFrame:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax + 4]
test ecx, ecx
je short loc_804f5c
mov ecx, dword ptr [eax + 0Ch]
mov edx, dword ptr [eax + 8]
mov dword ptr [ecx], edx
mov ecx, dword ptr [eax + 8]
mov edx, dword ptr [eax + 0Ch]
mov dword ptr [ecx + 4], edx
loc_804f5c:
ret
db 090h,090h,090h
.text ends
end
