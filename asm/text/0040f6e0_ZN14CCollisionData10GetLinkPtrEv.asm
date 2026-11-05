.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN14CCollisionData10GetLinkPtrEv
.text segment byte public use32 'CODE'
_ZN14CCollisionData10GetLinkPtrEv:
movsx eax, word ptr [ecx + 4]
mov ecx, dword ptr [ecx + 01Ch]
lea eax, [eax + eax*4]
lea edx, [ecx + eax*2 + 3]
and edx, 0FFFFFFFCh
mov eax, dword ptr [edx]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
