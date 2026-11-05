.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c924d8:byte
public _RpClumpAddCamera
.text segment byte public use32 'CODE'
_RpClumpAddCamera:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr ds:[unk_c924d8]
push esi
push edi
lea edx, [ecx + eax*1]
mov eax, dword ptr [esp + 0Ch]
mov edi, dword ptr [eax + 018h]
lea ecx, [eax + 018h]
lea esi, [edx + 4]
mov dword ptr [edx + 8], ecx
mov dword ptr [esi], edi
mov edi, dword ptr [ecx]
mov dword ptr [edi + 4], esi
mov dword ptr [ecx], esi
pop edi
mov dword ptr [edx], eax
pop esi
ret
db 090h,090h,090h
.text ends
end
