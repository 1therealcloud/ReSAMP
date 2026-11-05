.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _vmt_CEvent_85B488:byte
public CEvent_85B488__ctor
.text segment byte public use32 'CODE'
CEvent_85B488__ctor:
mov edx, dword ptr [esp + 4]
mov eax, ecx
xor ecx, ecx
mov dword ptr [eax + 4], ecx
mov byte ptr [eax + 8], cl
mov dword ptr [eax], offset _vmt_CEvent_85B488
push esi
mov esi, dword ptr [edx]
lea ecx, [eax + 0Ch]
mov dword ptr [ecx], esi
mov esi, dword ptr [edx + 4]
mov dword ptr [ecx + 4], esi
mov edx, dword ptr [edx + 8]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 0Ch]
mov esi, dword ptr [edx]
lea ecx, [eax + 018h]
mov dword ptr [ecx], esi
mov esi, dword ptr [edx + 4]
mov dword ptr [ecx + 4], esi
mov edx, dword ptr [edx + 8]
mov dword ptr [ecx + 8], edx
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
